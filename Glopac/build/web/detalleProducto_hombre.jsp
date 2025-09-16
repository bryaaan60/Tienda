<%@ page import="java.sql.*" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
  <title>Detalle de Producto</title>
  <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css">
  <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons/font/bootstrap-icons.css">

  <style>
    body {
      background-color: #fff;
      font-family: Arial, sans-serif;
    }
    .producto-detalle {
      margin-top: 50px;
    }
    .producto-img {
      width: 100%;
      height: 800px;
      object-fit: cover;
      border-radius: 5px;
    }
    .precio {
      font-size: 1.5rem;
      font-weight: bold;
      margin: 15px 0;
    }
    .btn-add {
      background: #000;
      color: #fff;
      width: 100%;
      padding: 15px;
      font-size: 1rem;
      border-radius: 0;
    }
    .btn-add:hover {
      background: #333;
      color: #fff;
    }
    .accordion-button {
      background: #f9f9f9;
      font-weight: 600;
    }
  </style>
</head>
<body>
<%
  String id = request.getParameter("id");
  String nombre="", marca="", categoria="", descripcion="", imagen="";
  double precio=0;

  try {
      Class.forName("com.mysql.cj.jdbc.Driver");
      Connection conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/bd_prendas_tienda", "root", "12345");

      PreparedStatement ps = conn.prepareStatement(
          "SELECT * FROM productos_hombre WHERE id = ?");
      ps.setString(1, id);
      ResultSet rs = ps.executeQuery();

      if (rs.next()) {
          nombre = rs.getString("nombre");
          marca = rs.getString("marca");
          categoria = rs.getString("categoria");
          imagen = rs.getString("imagen");
          precio = rs.getDouble("precio");
      }

      rs.close(); ps.close(); conn.close();
  } catch(Exception e) {
      out.println("Error: " + e.getMessage());
  }
%>

<div class="container producto-detalle">
  <div class="row">
    <!-- Imagen grande -->
    <div class="col-md-7 text-center">
      <img src="<%=imagen%>" alt="<%=nombre%>" class="producto-img shadow-sm">
    </div>

    <!-- Info producto -->
    <div class="col-md-5">
      <h2 class="mb-2"><%=nombre%></h2>
      <p class="text-muted mb-2"><%=marca%> · <%=categoria%></p>
      <div class="precio">S/ <%=precio%></div>

      <!-- Colores (ejemplo si tienes más imágenes en BD) -->
      <p class="fw-bold mb-1">Color:</p>
      <div class="d-flex mb-3">
        <img src="<%=imagen%>" class="me-2 border" style="width:60px; height:60px; object-fit:cover;">
        <!-- Aquí podrías mostrar otras variantes -->
      </div>

      <!-- Tallas (ejemplo fijo, puedes sacar de BD) -->
      <p class="fw-bold mb-1">Talla Hombre:</p>
      <div class="btn-group mb-3" role="group">
        <button class="btn btn-outline-dark">S</button>
        <button class="btn btn-outline-dark">M</button>
        <button class="btn btn-outline-dark">L</button>
        <button class="btn btn-outline-dark">XL</button>
      </div>

      <!-- Botón añadir -->
      <button class="btn btn-add mb-3">AÑADIR</button>
      <a href="hombre.jsp" class="btn btn-outline-secondary w-100">Volver</a>

      <!-- Acordeón info extra -->
      <div class="accordion mt-4" id="accordionInfo">
        <div class="accordion-item">
          <h2 class="accordion-header">
            <button class="accordion-button collapsed" type="button" data-bs-toggle="collapse" data-bs-target="#desc">
              Descripción
            </button>
          </h2>
       
        </div>
        <div class="accordion-item">
          <h2 class="accordion-header">
            <button class="accordion-button collapsed" type="button" data-bs-toggle="collapse" data-bs-target="#materiales">
              Materiales
            </button>
          </h2>
          <div id="materiales" class="accordion-collapse collapse">
            <div class="accordion-body">Información sobre materiales aquí...</div>
          </div>
        </div>
        <div class="accordion-item">
          <h2 class="accordion-header">
            <button class="accordion-button collapsed" type="button" data-bs-toggle="collapse" data-bs-target="#cuidados">
              Guía de cuidados
            </button>
          </h2>
          <div id="cuidados" class="accordion-collapse collapse">
            <div class="accordion-body">Instrucciones de lavado y cuidados aquí...</div>
          </div>
        </div>
      </div>

    </div>
  </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
