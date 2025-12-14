<%
    request.setAttribute("pageTitle", "MiniFlix");
%>

<jsp:include page="views/shared/header.jsp"/>
<jsp:include page="views/shared/navbar.jsp"/>

<!-- HERO / BANNER -->
<section class="relative h-[80vh] bg-cover bg-center"
         style="background-image: url('assets/img/banner.jpg');">

    <!-- Overlay oscuro -->
    <div class="absolute inset-0 bg-black bg-opacity-60"></div>

    <!-- Contenido -->
    <div class="relative z-10 h-full flex flex-col justify-center px-12 max-w-2xl">
        <img src="assets/img/logo.png" alt="MiniFlix"
             class="w-48 mb-6">

        <h1 class="text-4xl md:text-5xl font-bold mb-4">
            Películas ilimitadas, sin anuncios
        </h1>

        <p class="text-lg text-gray-300 mb-6">
            Disfruta de un catálogo de películas recomendado para ti.
        </p>

        <a href="${pageContext.request.contextPath}/views/auth/register.jsp"
           class="bg-red-600 hover:bg-red-700 text-white px-6 py-3 rounded text-lg w-fit">
            Comenzar ahora
        </a>
    </div>
</section>

<jsp:include page="views/shared/footer.jsp"/>
