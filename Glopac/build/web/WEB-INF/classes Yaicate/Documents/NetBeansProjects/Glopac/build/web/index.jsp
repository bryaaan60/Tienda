<%
String usuario = (String) session.getAttribute("usuario");
%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<!DOCTYPE html>
<html lang="es">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Inicio</title>
  <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">
  <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons/font/bootstrap-icons.css">
  <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
  </head>
  
  <style>
/* ====== NAVBAR ====== */
/* NAVBAR */
.navbar {
  display: flex;
  justify-content: space-between;
  align-items: center;
  padding: 15px 40px;
  border-bottom: 1px solid #eee;
  background: #fff;
  position: sticky; 
  top: 0;
  z-index: 1000;
}

.logo {
  text-decoration: none;
  font-size: 22px;
  font-weight: 800;
  letter-spacing: 2px;
  color: #000;
  flex: 1;
}

.nav-links {
  flex: 25; 
  display: flex;
  justify-content: center; 
  gap: 35px; 
}

.nav-links a {
  text-decoration: none;
  color: #000;
  font-weight: 600;
  font-size: 14px;
  text-transform: uppercase;
  transition: color 0.3s ease;
}

.nav-links a:hover {
  color: #666;
}


/* ====== HERO ====== */
.hero {
  position: relative;
  background: #f8f9fa;
  padding: 60px 0;
}

.hero h2 {
  font-size: 38px;
  margin-bottom: 15px;
}

.hero p {
  font-size: 18px;
  margin-bottom: 25px;
  color: #555;
}

.btn-explorar {
  background: #000;
  color: #fff;
  padding: 12px 28px;
  border-radius: 0;
  font-weight: bold;
  text-transform: uppercase;
  transition: all 0.3s;
  text-decoration: none;
}

.btn-explorar:hover {
  background: #333;
  color: #fff;
}

/* Carousel imágenes */
#heroCarousel img {
  max-height: 400px;
  object-fit: contain;
}

/* ====== CATEGORÍAS ====== */
.categorias {
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(150px, 1fr));
  gap: 30px;
  text-align: center;
  margin: 50px auto;
  max-width: 900px;
}

.categoria img {
  width: 70px;
  margin-bottom: 10px;
}

.categoria span {
  font-weight: bold;
  font-size: 16px;
  display: block;
}

/* ====== PRODUCTOS DESTACADOS ====== */


/* ====== FOOTER ====== */
.footer {
  margin-top: 50px;
  font-size: 14px;
}

.footer h6,
.footer h4 {
  text-transform: uppercase;
  font-weight: bold;
}

.footer a:hover {
  text-decoration: underline;
}
.catalogo {
  display: flex;
  gap: 15px;
  overflow-x: auto; /* scroll horizontal si hay muchos productos */
  padding: 20px ;
   overflow-x: hidden;   /* ocultamos el scroll */
  scroll-behavior: smooth;
}

/* ====== PRODUCTOS DESTACADOS ====== */

/* ---- TU ESTILO (NO SE TOCA) ---- */
.producto-card {
  position: relative;
  width: 250px;
  height: 350px;
  overflow: hidden;
  cursor: pointer;
  flex: 0 0 calc(100% / 6 - 15px);
  flex-shrink: 0; /* necesario para carrusel */
}
@media (max-width: 1024px) {
  .producto-card {
    flex: 0 0 calc(100% / 3 - 15px);
  }
}

/* Celulares (máx 768px): 2 productos */
@media (max-width: 768px) {
  .producto-card {
    flex: 0 0 calc(100% / 2 - 15px);
  }
}

/* Celulares muy pequeños (máx 480px): 1 producto */
@media (max-width: 480px) {
  .producto-card {
    flex: 0 0 100%;
  }
}

.producto-card img {
  width: 100%;
  height: 100%;
  object-fit: cover;
  transition: transform 0.4s ease;
}

.producto-card:hover img {
  transform: scale(1.1);
}

.producto-card .overlay {
  position: absolute;
  top: 0;
  left: 0;
  width: 100%;
  height: 100%;
  background: rgba(255, 255, 255, 0.8);
  display: flex;
  flex-direction: column;
  justify-content: center;
  align-items: center;
  opacity: 0;
  transition: opacity 0.3s ease;
  text-align: center;
}

.producto-card:hover .overlay {
  opacity: 1;
}

.producto-card h3 {
  font-size: 14px;
  font-weight: 600;
  margin: 0 0 5px;
  color: #000;
}

.producto-card p {
  font-size: 13px;
  color: #333;
}

/* ---- CARRUSEL ---- */
.carousel-container {
  position: relative;
  width: 100%;        /* ahora usa todo el ancho disponible */
  margin: 20px 0;     /* sin centrado automático */
  overflow: hidden;   /* oculta el scroll */
}



/* ocultar scrollbars (opcional) */
.catalogo::-webkit-scrollbar { display: none; }
.catalogo { -ms-overflow-style: none; scrollbar-width: none; }

/* FLECHAS: ocupan todo el lateral (alto completo) */
/* flechas: ocupan 100% de alto del contenedor */
.arrow {
  position: absolute;
  top: 0;
  bottom: 0;
  width: 80px; /* ancho zona clicable */
  display: flex;
  align-items: center;
  justify-content: center;
  background: transparent; /* solo se ve el icono */
  border: none;
  cursor: pointer;
  z-index: 30;
}

.arrow.left { left: 0; }
.arrow.right { right: 0; }

.arrow .arrow-icon {
  display: inline-block;
  background: #fff;
  color: #111;
  width: 42px;
  height: 42px;
  line-height: 42px;
  text-align: center;
  border-radius: 50%;
  box-shadow: 0 2px 8px rgba(0,0,0,0.25);
  font-size: 22px;
  transition: transform 0.2s ease;
}

.arrow:hover .arrow-icon {
  transform: scale(1.1);
}


  </style>

<body>

<!-- NAVBAR -->
<header class="navbar">
    <div> <a href="index.jsp" class="logo">LOGO</a></div>
  <nav class="nav-links">
    <a href="hombre.jsp">HOMBRE</a>
    <a href="mujer.jsp">MUJER</a>
    <a href="niño.jsp">NIÑO</a>
    <a href="niña.jsp">NIÑA</a>
  </nav>

<div class="d-flex gap-3">
      <% if (usuario != null) { %>
          <span class="fw-bold">Hola, <%= usuario %> 👋</span>
          <a href="logout.jsp" class="btn btn-outline-danger btn-sm">Cerrar Sesión</a>
      <% } else { %>
          <a class="d-inline-block" href="#" data-bs-toggle="modal" data-bs-target="#loginModal">
            <img src="img/login.png" alt="Usuario" style="width:22px;">
          </a>

      <% } %>
    </div>

</header>

    
 <section class="hero">
  <div class="overlay"></div>
  <div class="container">
    <div class="row align-items-center">
      <div class="col-md-6">
        <h2 class="fw-bold">Tu estilo, tu elección</h2>
        <p class="lead">Ropa urbana de calidad al mejor precio. Explora nuestras ofertas exclusivas.</p>
        <a href="Catalogo.jsp" class="btn-explorar">Explorar ahora</a>
      </div>

      <div class="col-md-6">
        <div id="heroCarousel" class="carousel slide carousel-fade" data-bs-ride="carousel" data-bs-pause="false">
          <div class="carousel-inner text-center">
            <div class="carousel-item active" data-bs-interval="3000">
              <img src="img/polo.png" class="d-block w-100" alt="Polo">
            </div>
            <div class="carousel-item" data-bs-interval="3000">
              <img src="img/laptop-.png" class="d-block w-100" alt="Laptop">
            </div>
            <div class="carousel-item" data-bs-interval="3000">
              <img src="img/polo.png" class="d-block w-100" alt="Polo 2">
            </div>
            <div class="carousel-item" data-bs-interval="3000">
              <img src="img/laptop-.png" class="d-block w-100" alt="Accesorios">
            </div>
          </div>
        </div>
      </div>
    </div>
  </div>
</section>

   

      <!--<section>
    <h2 class="text-center">Categorías</h2>
    <div class="categorias">
      <div class="categoria"><img src="img/iconolaptop.png" alt="Laptops"><span>Laptops</span></div>
      <div class="categoria"><img src="img/desktop.png" alt="Desktop"><span>Computadoras</span></div>
      <div class="categoria"><img src="img/audifono.png" alt="Accesorios"><span>Accesorios</span></div>
      <div class="categoria"><img src="img/monitor.png" alt="Monitor"><span>Monitores</span></div>
    </div>
  </section>!-->

  
  <section>
  <h2 class="text-center">Productos Destacados</h2>

  <div class="carousel-container">
    <!-- Flecha izquierda (zona amplia clicable) -->
   <button class="arrow left" id="arrowLeft">
    <span class="arrow-icon">&#10094;</span>
  </button>

    <!-- Contenedor de productos -->
    <div class="catalogo" id="catalogo">
      <!-- Aquí tus .producto-card -->
      <div class="producto-card">
        <a href="detalleProducto.jsp?id=1">
          <img src="img/laptop-.png" alt="Producto 1">
          <div class="overlay">
            <h3>Seventh Denim 440 Bermuda Jeans</h3>
            <p>$480.00</p>
          </div>
        </a>
      </div>

      <div class="producto-card">
        <a href="detalleProducto.jsp?id=2">
          <img src="img/polo.png" alt="Producto 2">
          <div class="overlay">
            <h3>Casaca Oversize Negra</h3>
            <p>$650.00</p>
          </div>
        </a>
      </div>
      <div class="producto-card">
        <a href="detalleProducto.jsp?id=1">
          <img src="img/laptop-.png" alt="Producto 1">
          <div class="overlay">
            <h3>Seventh Denim 440 Bermuda Jeans</h3>
            <p>$480.00</p>
          </div>
        </a>
      </div>

      <div class="producto-card">
        <a href="detalleProducto.jsp?id=2">
          <img src="img/polo.png" alt="Producto 2">
          <div class="overlay">
            <h3>Casaca Oversize Negra</h3>
            <p>$650.00</p>
          </div>
        </a>
      </div><div class="producto-card">
        <a href="detalleProducto.jsp?id=1">
          <img src="img/laptop-.png" alt="Producto 1">
          <div class="overlay">
            <h3>Seventh Denim 440 Bermuda Jeans</h3>
            <p>$480.00</p>
          </div>
        </a>
      </div>

      <div class="producto-card">
        <a href="detalleProducto.jsp?id=2">
          <img src="img/polo.png" alt="Producto 2">
          <div class="overlay">
            <h3>Casaca Oversize Negra</h3>
            <p>$650.00</p>
          </div>
        </a>
      </div>
      <div class="producto-card">
        <a href="detalleProducto.jsp?id=1">
          <img src="img/laptop-.png" alt="Producto 1">
          <div class="overlay">
            <h3>Seventh Denim 440 Bermuda Jeans</h3>
            <p>$480.00</p>
          </div>
        </a>
      </div>

      <div class="producto-card">
        <a href="detalleProducto.jsp?id=2">
          <img src="img/polo.png" alt="Producto 2">
          <div class="overlay">
            <h3>Casaca Oversize Negra</h3>
            <p>$650.00</p>
          </div>
        </a>
      </div>
      <div class="producto-card">
        <a href="detalleProducto.jsp?id=1">
          <img src="img/laptop-.png" alt="Producto 1">
          <div class="overlay">
            <h3>Seventh Denim 440 Bermuda Jeans</h3>
            <p>$480.00</p>
          </div>
        </a>
      </div>

      <div class="producto-card">
        <a href="detalleProducto.jsp?id=2">
          <img src="img/polo.png" alt="Producto 2">
          <div class="overlay">
            <h3>Casaca Oversize Negra</h3>
            <p>$650.00</p>
          </div>
        </a>
      </div>

      <div class="producto-card">
        <a href="detalleProducto.jsp?id=3">
          <img src="img/polo.png" alt="Producto 3">
          <div class="overlay">
            <h3>Pantalón Ancho Azul</h3>
            <p>$520.00</p>
          </div>
        </a>
      </div>

      <!-- añade el resto de productos aquí (mantén .producto-card tal cual) -->
    </div>

    <!-- Flecha derecha (zona amplia clicable) -->
     <button class="arrow right" id="arrowRight">
    <span class="arrow-icon">&#10095;</span>
  </button>
  </div>
</section>





 <footer class="footer bg-dark text-light pt-5">
  <div class="container">

    
   <div class="row mb-5">
  <div class="col-md-12">
    <h4 class="fw-bold mb-3">Contacto</h4>
    <p>¿Tienes alguna pregunta? <br> Ponte en contacto con nosotros</p>
    <form class="row g-3 col-md-6 ms-auto">
      <div class="col-12">
        <input type="text" name="nombre" placeholder="Nombre" class="form-control" required>
      </div>
      <div class="col-12">
        <input type="email" name="correo" placeholder="Correo Electrónico" class="form-control" required>
      </div>
      <div class="col-12">
        <button type="submit" class="btn btn-primary">Enviar</button>
      </div>
    </form>
  </div>
</div>

    <hr class="border-secondary">

 
    <div class="row">
      
  
      <div class="col-md-6 mb-4">
        <div class="footer-img mb-3 d-flex align-items-center">
          <img src="img/producto_1.png" alt="logo" style="width:50px; height:auto;" class="me-2">
          <div>
            <h5 class="fw-bold">"Nombre"</h5>
            <p class="small">"descripcion"</p>
          </div>
        </div>
        <h6 class="fw-bold">Enlaces Rápidos</h6>
        <ul class="list-unstyled">
          <li><a href="index.jsp" class="text-decoration-none text-light">Inicio</a></li>
          <li><a href="Catalogo.jsp" class="text-decoration-none text-light">Catálogo</a></li>
          <li><a href="Clientes.jsp" class="text-decoration-none text-light">Ofertas</a></li>
          <li><a href="soporte.jsp" class="text-decoration-none text-light">Soporte Técnico</a></li>
          <li><a href="nosotros.jsp" class="text-decoration-none text-light">Sobre Nosotros</a></li>
        </ul>
      </div>


      <div class="col-md-6 mb-4">
  <h6 class="fw-bold mb-3">Mantente Informado</h6>
  <p>Suscríbete para recibir ofertas y novedades</p>
  <form class="row g-3">
    <div class="col-12">
      <input type="email" class="form-control" placeholder="Email" required>
    </div>
    <div class="col-12">
      <button type="submit" class="btn btn-primary">Suscribirse</button>
    </div>
  </form>
</div>

    <hr class="border-secondary">

   
  </div>
</footer>
    
    
    
    

<div class="modal fade" id="loginModal" tabindex="-1" aria-hidden="true">
  <div class="modal-dialog modal-dialog-centered modal-lg">
    <div class="modal-content login-modal">
      <div class="row g-0">

      
        <div class="col-md-5 login-left d-flex flex-column justify-content-center align-items-center">
          <img src="img/producto_1.png" alt="Logo tienda" class="mb-3" style="max-width:100px;">
          <h3 class="fw-bold mb-2">"NOMBRE"</h3>
          <p class="text-center px-3">
            ¡Conéctate a nuestra tienda y disfruta de la mejor experiencia en tecnología y moda urbana!
          </p>
        </div>

        
        <div class="col-md-7 login-right p-4">
          <div class="d-flex justify-content-end">
            <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
          </div>

          <h4 class="fw-bold mb-3 text-center">Inicia Sesión</h4>
          <form action="login.jsp" method="post">
            <input type="email" name="correo" class="form-control mb-3" placeholder="Correo electrónico" required>
            <input type="password" name="contrasena" class="form-control mb-2" placeholder="Contraseña" required>
            <a href="#" class="small d-block mb-3 text-end text-primary">¿Olvidaste tu contraseña?</a>
            <button type="submit" class="btn btn-login w-100 mb-3 fw-bold">Ingresar</button>
          </form>


        
          <div class="d-flex justify-content-around mb-3">
            <button class="btn btn-outline-dark"><i class="bi bi-facebook"></i></button>
            <button class="btn btn-outline-dark"><i class="bi bi-google"></i></button>
            <button class="btn btn-outline-dark"><i class="bi bi-apple"></i></button>
            <button class="btn btn-outline-dark"><i class="bi bi-microsoft"></i></button>
          </div>

          <p class="text-center">¿Aún no eres miembro? 
            <a href="#" class="text-primary fw-bold" data-bs-toggle="modal" data-bs-target="#registerModal" data-bs-dismiss="modal">
              Regístrate Ahora
            </a>
          </p>
        </div>

      </div>
    </div>
  </div>
</div>

<!-- ? MODAL REGISTRO -->
<div class="modal fade" id="registerModal" tabindex="-1" aria-hidden="true">
  <div class="modal-dialog modal-dialog-centered modal-lg">
    <div class="modal-content rounded-4 overflow-hidden">

      <div class="row g-0">
        <!-- IZQUIERDA -->
        <div class="col-md-5 login-left d-flex flex-column justify-content-center align-items-center">
          <h3 class="fw-bold mb-3">Únete a "  "</h3>
          <p class="text-center">Regístrate gratis y empieza a disfrutar de todos nuestros beneficios.</p>
          <img src="img/producto_1.png" alt="Registro" class="img-fluid mt-3" style="max-height:180px;">
        </div>

        <!-- DERECHA -->
        <div class="col-md-7 p-4">
          <div class="d-flex justify-content-end">
            <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
          </div>
          <h4 class="fw-bold mb-3">Crear Cuenta</h4>
          <form action="register.jsp" method="post">
            <input type="text" name="nombre" class="form-control mb-3" placeholder="Nombre completo" required>
            <input type="email" name="correo" class="form-control mb-3" placeholder="Correo electrónico" required>
            <input type="password" name="contrasena" class="form-control mb-3" placeholder="Contraseña" required>
            <button type="submit" class="btn btn-login w-100 mb-3 fw-bold">Registrarme</button>
          </form>


          <p class="text-center mt-3">¿Ya tienes cuenta?
            <a href="#" class="text-primary fw-bold" data-bs-toggle="modal" data-bs-target="#loginModal" data-bs-dismiss="modal">
              Inicia Sesión
            </a>
          </p>
        </div>
      </div>
    </div>
  </div>
</div>   
</body>

<script>
document.addEventListener("DOMContentLoaded", function(){
  const catalogo = document.getElementById("catalogo");
  const btnLeft = document.getElementById("arrowLeft");
  const btnRight = document.getElementById("arrowRight");

  function getCardStep() {
    const card = catalogo.querySelector(".producto-card");
    if (!card) return 240;
    const gap = parseFloat(getComputedStyle(catalogo).gap) || 15;
    return card.offsetWidth + gap;
  }

  function scrollByCards(direction) {
    const step = getCardStep();
    catalogo.scrollBy({ left: direction * step, behavior: "smooth" });
  }

  btnLeft.addEventListener("click", e => {
    e.preventDefault();
    scrollByCards(-1);
  });
  btnRight.addEventListener("click", e => {
    e.preventDefault();
    scrollByCards(1);
  });
});
</script>

<script>

  let usuarioLogueado = <%= (session.getAttribute("usuario") != null) ? "true" : "false" %>;
 



 function agregarCarrito(productoId) {
  if (!usuarioLogueado) {
    var myModal = new bootstrap.Modal(document.getElementById('loginModal'));
    myModal.show();
  } else {
    // Aquí ya puedes enviar el producto + idUsuario a tu carrito en la BD
    alert("Producto añadido al carrito ✅ (Usuario ID: " + idUsuario + ")");
  }
}


    let usuarioLogueado = <%= (session.getAttribute("usuario") != null) ? "true" : "false" %>;
    let idUsuario = <%= (session.getAttribute("idUsuario") != null) ? session.getAttribute("idUsuario") : "null" %>;



function moveCarousel(direction) {
  const catalogo = document.querySelector('.catalogo');
  const card = document.querySelector('.producto-card');
  if (!card) return;

  const cardWidth = card.offsetWidth + 15; // ancho tarjeta + gap
  const scrollAmount = direction === 'left' ? -cardWidth : cardWidth;

  let start = catalogo.scrollLeft;
  let end = start + scrollAmount;
  let duration = 600; // tiempo en ms (0.6s → lento y dinámico)
  let startTime = null;

  function animateScroll(time) {
    if (!startTime) startTime = time;
    let progress = (time - startTime) / duration;
    if (progress > 1) progress = 1;

    catalogo.scrollLeft = start + (end - start) * progress;

    if (progress < 1) {
      requestAnimationFrame(animateScroll);
    }
  }

  requestAnimationFrame(animateScroll);
}
</script>
</html>
