<%@ page contentType="text/html;charset=UTF-8" %>

<nav class="bg-gray-900 text-white">
  <div class="max-w-7xl mx-auto px-4">
    <div class="flex justify-between items-center h-16">

      <!-- LOGO -->
      <a href="${pageContext.request.contextPath}/views/user/home.jsp"
         class="text-red-500 font-bold text-xl">
        MINIFLIX
      </a>

      <!-- MENU DESKTOP -->
      <div class="hidden md:flex items-center space-x-6">

        <a href="${pageContext.request.contextPath}/views/user/home.jsp"
           class="hover:text-red-500 transition">
          Inicio
        </a>

        <!-- CATALOGO -->
        <div class="relative group">
          <button class="hover:text-red-500 transition">
            Catálogo
          </button>

          <ul class="absolute left-0 mt-2 w-48 bg-gray-800 rounded-md
                     opacity-0 invisible group-hover:opacity-100
                     group-hover:visible transition-all duration-200 z-50">

            <li>
              <a href="${pageContext.request.contextPath}/views/user/catalogo.jsp"
                 class="block px-4 py-2 hover:bg-gray-700">
                Ver catálogo
              </a>
            </li>

            <li>
              <a href="${pageContext.request.contextPath}/views/user/sugerir.jsp"
                 class="block px-4 py-2 hover:bg-gray-700">
                Sugerir película
              </a>
            </li>
          </ul>
        </div>

        <a href="${pageContext.request.contextPath}/views/user/perfil.jsp"
           class="hover:text-red-500 transition">
          Perfil
        </a>

        <a href="${pageContext.request.contextPath}/views/auth/login.jsp"
           class="bg-red-600 px-4 py-2 rounded hover:bg-red-700 transition">
          Cerrar sesión
        </a>
      </div>

      <!-- BOTON MOBILE -->
      <button id="menuBtn" class="md:hidden text-xl">☰</button>
    </div>
  </div>

  <!-- MENU MOBILE -->
  <div id="mobileMenu" class="hidden md:hidden bg-gray-800 px-4 pb-4 space-y-2">
    <a href="${pageContext.request.contextPath}/views/user/home.jsp" class="block">Inicio</a>
    <a href="${pageContext.request.contextPath}/views/user/catalogo.jsp" class="block">Catálogo</a>
    <a href="${pageContext.request.contextPath}/views/user/perfil.jsp" class="block">Perfil</a>
    <a href="${pageContext.request.contextPath}/views/auth/login.jsp"
       class="block text-red-500">
      Salir
    </a>
  </div>
</nav>

<script>
  const btn = document.getElementById("menuBtn");
  const menu = document.getElementById("mobileMenu");

  if (btn && menu) {
    btn.addEventListener("click", () => {
      menu.classList.toggle("hidden");
    });
  }
</script>
