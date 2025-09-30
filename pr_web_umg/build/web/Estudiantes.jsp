<%-- 
    Document   : empleados
    Created on : 7/09/2025, 11:35:04 a. m.
    Author     : Programador
--%>

<%@page import="modelo.Conexion"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page  import="java.util.HashMap" %>
<%@page import="modelo.Estudiantes" %>
<%@page import="javax.swing.table.DefaultTableModel" %>
<%@page import="java.sql.*"%>
<%@page import="conexion.Conexion"%>
<%
    Connection con = Conexion.getConexion();
    Statement st = con.createStatement();
    ResultSet rs = st.executeQuery("SELECT e.*, t.sangre FROM estudiantes e INNER JOIN tipos_sangre t ON e.id_tipo_sangre=t.id_tipo_sangre");
%>
<!DOCTYPE html>
<html lang="es">
<head>
  <meta charset="UTF-8">
  <title>CRUD Estudiantes</title>
  <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css">
</head>
<body>
<div class="container mt-4">
  <h2>Lista de Estudiantes</h2>
  <button class="btn btn-success mb-3" data-bs-toggle="modal" data-bs-target="#modalEstudiante">Nuevo Estudiante</button>
  <table class="table table-bordered table-hover">
    <thead class="table-dark">
      <tr>
        <th>ID</th><th>Carné</th><th>Nombres</th><th>Apellidos</th><th>Teléfono</th><th>Correo</th><th>Sangre</th><th>Acciones</th>
      </tr>
    </thead>
    <tbody>
    <%
      while(rs.next()){
    %>
      <tr onclick="editarEstudiante('<%=rs.getInt("id_estudiante")%>', '<%=rs.getString("carne")%>', '<%=rs.getString("nombres")%>', '<%=rs.getString("apellidos")%>', '<%=rs.getString("telefono")%>', '<%=rs.getString("correo_electronico")%>', '<%=rs.getString("sangre")%>', '<%=rs.getString("fecha_nacimiento")%>')">
        <td><%=rs.getInt("id_estudiante")%></td>
        <td><%=rs.getString("carne")%></td>
        <td><%=rs.getString("nombres")%></td>
        <td><%=rs.getString("apellidos")%></td>
        <td><%=rs.getString("telefono")%></td>
        <td><%=rs.getString("correo_electronico")%></td>
        <td><%=rs.getString("sangre")%></td>
        <td>
          <button class="btn btn-primary btn-sm" data-bs-toggle="modal" data-bs-target="#modalEstudiante">Editar</button>
          <button class="btn btn-danger btn-sm" onclick="eliminar(<%=rs.getInt("id_estudiante")%>)">Eliminar</button>
        </td>
      </tr>
    <%
      }
    %>
    </tbody>
  </table>
</div>

<!-- Modal -->
<div class="modal fade" id="modalEstudiante" tabindex="-1">
  <div class="modal-dialog">
    <form class="modal-content" action="EstudianteController" method="post">
      <div class="modal-header">
        <h5 class="modal-title">Formulario Estudiante</h5>
        <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
      </div>
      <div class="modal-body">
        <input type="hidden" name="id_estudiante" id="id_estudiante">
        <div class="mb-3">
          <label>Carné</label>
          <input type="text" class="form-control" name="carne" id="carne" pattern="E[0-9]{3}" required>
        </div>
        <div class="mb-3">
          <label>Nombres</label>
          <input type="text" class="form-control" name="nombres" id="nombres" required>
        </div>
        <div class="mb-3">
          <label>Apellidos</label>
          <input type="text" class="form-control" name="apellidos" id="apellidos" required>
        </div>
        <div class="mb-3">
          <label>Teléfono</label>
          <input type="text" class="form-control" name="telefono" id="telefono">
        </div>
        <div class="mb-3">
          <label>Correo</label>
          <input type="email" class="form-control" name="correo_electronico" id="correo">
        </div>
        <div class="mb-3">
          <label>Fecha Nacimiento</label>
          <input type="date" class="form-control" name="fecha_nacimiento" id="fecha_nacimiento">
        </div>
        <div class="mb-3">
          <label>Tipo de Sangre</label>
          <select class="form-select" name="id_tipo_sangre" id="tipo_sangre">
            <option value="1">A+</option>
            <option value="2">O-</option>
            <option value="3">B+</option>
            <!-- llenar desde BD -->
          </select>
        </div>
      </div>
      <div class="modal-footer">
        <button type="submit" name="accion" value="guardar" class="btn btn-success">Guardar</button>
        <button type="submit" name="accion" value="actualizar" class="btn btn-primary">Actualizar</button>
      </div>
    </form>
  </div>
</div>

<script>
function editarEstudiante(id, carne, nombres, apellidos, telefono, correo, sangre, fecha){
  document.getElementById("id_estudiante").value = id;
  document.getElementById("carne").value = carne;
  document.getElementById("nombres").value = nombres;
  document.getElementById("apellidos").value = apellidos;
  document.getElementById("telefono").value = telefono;
  document.getElementById("correo").value = correo;
  document.getElementById("fecha_nacimiento").value = fecha;
}

function eliminar(id){
  if(confirm("¿Seguro que deseas eliminar este registro?")){
    window.location.href = "EstudianteController?accion=eliminar&id=" + id;
  }
}
</script>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>

