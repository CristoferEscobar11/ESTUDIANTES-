/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package controlador;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.*;
import modelo.Conexion;

@WebServlet("/EstudianteController")
public class EstudianteController extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String accion = req.getParameter("accion");
        try (Connection con = Conexion.getConexion()) {
            if ("guardar".equals(accion)) {
                PreparedStatement ps = con.prepareStatement("INSERT INTO estudiantes(carne,nombres,apellidos,direccion,telefono,correo_electronico,id_tipo_sangre,fecha_nacimiento) VALUES(?,?,?,?,?,?,?,?)");
                ps.setString(1, req.getParameter("carne"));
                ps.setString(2, req.getParameter("nombres"));
                ps.setString(3, req.getParameter("apellidos"));
                ps.setString(4, req.getParameter("direccion"));
                ps.setString(5, req.getParameter("telefono"));
                ps.setString(6, req.getParameter("correo_electronico"));
                ps.setInt(7, Integer.parseInt(req.getParameter("id_tipo_sangre")));
                ps.setString(8, req.getParameter("fecha_nacimiento"));
                ps.executeUpdate();
            } else if ("actualizar".equals(accion)) {
                PreparedStatement ps = con.prepareStatement("UPDATE estudiantes SET carne=?, nombres=?, apellidos=?, direccion=?, telefono=?, correo_electronico=?, id_tipo_sangre=?, fecha_nacimiento=? WHERE id_estudiante=?");
                ps.setString(1, req.getParameter("carne"));
                ps.setString(2, req.getParameter("nombres"));
                ps.setString(3, req.getParameter("apellidos"));
                ps.setString(4, req.getParameter("direccion"));
                ps.setString(5, req.getParameter("telefono"));
                ps.setString(6, req.getParameter("correo_electronico"));
                ps.setInt(7, Integer.parseInt(req.getParameter("id_tipo_sangre")));
                ps.setString(8, req.getParameter("fecha_nacimiento"));
                ps.setInt(9, Integer.parseInt(req.getParameter("id_estudiante")));
                ps.executeUpdate();
            }
        } catch (Exception e) {
        }
        resp.sendRedirect("estudiantes.jsp");
    }

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String accion = req.getParameter("accion");
        try (Connection con = Conexion.getConexion()) {
            if ("eliminar".equals(accion)) {
                PreparedStatement ps = con.prepareStatement("DELETE FROM estudiantes WHERE id_estudiante=?");
                ps.setInt(1, Integer.parseInt(req.getParameter("id")));
                ps.executeUpdate();
            }
        } catch (Exception e) {
        }
        resp.sendRedirect("estudiantes.jsp");
    }
}
