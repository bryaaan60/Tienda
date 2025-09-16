<%@ page import="java.sql.*" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
String correo = request.getParameter("correo");
String contrasena = request.getParameter("contrasena");

if (correo != null && contrasena != null) {
    try {
        // Conexión BD
        Connection conn = DriverManager.getConnection(
            "jdbc:mysql://localhost:3306/bd_prendas_tienda", "root", "12345");

        PreparedStatement ps = conn.prepareStatement(
    "SELECT id, nombre FROM usuarios WHERE correo=? AND contrasena=?");

        ps.setString(1, correo);
        ps.setString(2, contrasena);

        ResultSet rs = ps.executeQuery();

        if (rs.next()) {
            int id = rs.getInt("id");
            String nombre = rs.getString("nombre");
            session.setAttribute("usuario", nombre);
            session.setAttribute("idUsuario", id);
            response.sendRedirect("index.jsp");
        } else {
            // ❌ Error
            out.println("<script>alert('Correo o contraseña incorrectos'); window.location='index.jsp';</script>");
        }

        rs.close();
        ps.close();
        conn.close();
    } catch (Exception e) {
        out.println("Error: " + e.getMessage());
    }
}
%>


