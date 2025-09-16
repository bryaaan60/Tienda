<%@ page import="java.sql.*" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<%
Integer idUsuario = (Integer) session.getAttribute("idUsuario");
if (idUsuario == null) {
    response.sendRedirect("login.jsp");
    return;
}
%>

<h2>🛒 Tu carrito</h2>

<%
try {
    Connection conn = DriverManager.getConnection(
        "jdbc:mysql://localhost:3306/bd_prendas_tienda", "root", "12345");

    PreparedStatement ps = conn.prepareStatement(
        "SELECT p.nombre, p.precio, c.cantidad, (p.precio * c.cantidad) AS total " +
        "FROM carrito c INNER JOIN productos p ON c.id_producto = p.id " +
        "WHERE c.id_usuario = ?");
    ps.setInt(1, idUsuario);

    ResultSet rs = ps.executeQuery();
%>

<table border="1" cellpadding="10">
  <tr>
    <th>Producto</th>
    <th>Precio</th>
    <th>Cantidad</th>
    <th>Total</th>
  </tr>
<%
    while (rs.next()) {
%>
  <tr>
    <td><%= rs.getString("nombre") %></td>
    <td>$<%= rs.getDouble("precio") %></td>
    <td><%= rs.getInt("cantidad") %></td>
    <td>$<%= rs.getDouble("total") %></td>
  </tr>
<%
    }
%>
</table>

<%
    rs.close();
    ps.close();
    conn.close();
} catch (Exception e) {
    out.println("Error: " + e.getMessage());
}
%>
