<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Catálogo | Miniflix</title>
    <script src="https://cdn.jsdelivr.net/npm/@tailwindcss/browser@4"></script>
</head>

<body class="bg-gray-900 text-white">

<!-- ===== NAVBAR ===== -->
<jsp:include page="/views/shared/navbar.jsp" />

<div class="max-w-7xl mx-auto px-6 py-10">

    <!-- ===== TÍTULO ===== -->
    <div class="text-center mb-16">
        <h1 class="text-5xl md:text-6xl font-extrabold tracking-wide">
            <span class="bg-clip-text text-transparent bg-gradient-to-r from-red-500 via-pink-500 to-purple-500">
                Catálogo
            </span>
        </h1>

        <div class="mt-4 flex justify-center">
            <span class="h-1 w-28 rounded-full bg-gradient-to-r from-red-500 via-pink-500 to-purple-500"></span>
        </div>

        <p class="mt-4 text-gray-400 text-sm">
            Explora películas organizadas por categorías
        </p>
    </div>

    <% String base = request.getContextPath() + "/assets/img/peliculas/"; %>

    <%!
        String poster(String base, String cat, String nombre, int n) {
            return
            "<div class='group bg-gray-800 rounded-xl overflow-hidden shadow-lg transition hover:-translate-y-1 w-40'>" +
                "<div class='relative aspect-[2/3] bg-black flex items-center justify-center'>" +
                    "<img src='" + base + cat + "/pelicula" + n + ".jpg' " +
                    "class='w-full h-full object-contain transition duration-500 group-hover:scale-105'>" +
                    "<div class='absolute inset-0 bg-black/60 opacity-0 group-hover:opacity-100 transition flex items-end'>" +
                        "<p class='p-3 text-sm font-semibold text-center w-full'>" + nombre + "</p>" +
                    "</div>" +
                "</div>" +
            "</div>";
        }
    %>

    <!-- ================= ACCIÓN ================= -->
    <section class="mb-14">
        <h2 class="text-2xl font-semibold mb-5 text-red-500">Acción</h2>
        <div class="grid grid-cols-2 md:grid-cols-3 lg:grid-cols-6 gap-6 justify-items-center">
            <%= poster(base,"accion","John Wick",1) %>
            <%= poster(base,"accion","Mad Max",2) %>
            <%= poster(base,"accion","Gladiador",3) %>
        </div>
    </section>

    <!-- ================= COMEDIA ================= -->
    <section class="mb-14">
        <h2 class="text-2xl font-semibold mb-5 text-yellow-400">Comedia</h2>
        <div class="grid grid-cols-2 md:grid-cols-3 lg:grid-cols-6 gap-6 justify-items-center">
            <%= poster(base,"comedia","Son como niños",1) %>
            <%= poster(base,"comedia","¿Qué pasó ayer?",2) %>
            <%= poster(base,"comedia","Mi pobre angelito",3) %>
        </div>
    </section>

    <!-- ================= DRAMA ================= -->
    <section class="mb-14">
        <h2 class="text-2xl font-semibold mb-5 text-blue-400">Drama</h2>
        <div class="grid grid-cols-2 md:grid-cols-3 lg:grid-cols-6 gap-6 justify-items-center">
            <%= poster(base,"drama","Forrest Gump",1) %>
            <%= poster(base,"drama","Titanic",2) %>
            <%= poster(base,"drama","El pianista",3) %>
        </div>
    </section>

    <!-- ================= TERROR ================= -->
    <section class="mb-14">
        <h2 class="text-2xl font-semibold mb-5 text-purple-500">Terror</h2>
        <div class="grid grid-cols-2 md:grid-cols-3 lg:grid-cols-6 gap-6 justify-items-center">
            <%= poster(base,"terror","El conjuro",1) %>
            <%= poster(base,"terror","IT",2) %>
            <%= poster(base,"terror","Hereditary",3) %>
        </div>
    </section>

    <!-- ================= CIENCIA FICCIÓN ================= -->
    <section class="mb-14">
        <h2 class="text-2xl font-semibold mb-5 text-cyan-400">Ciencia Ficción</h2>
        <div class="grid grid-cols-2 md:grid-cols-3 lg:grid-cols-6 gap-6 justify-items-center">
            <%= poster(base,"scifi","Interstellar",1) %>
            <%= poster(base,"scifi","Matrix",2) %>
            <%= poster(base,"scifi","Blade Runner",3) %>
        </div>
    </section>

    <!-- ================= ROMANCE ================= -->
    <section class="mb-14">
        <h2 class="text-2xl font-semibold mb-5 text-pink-400">Romance</h2>
        <div class="grid grid-cols-2 md:grid-cols-3 lg:grid-cols-6 gap-6 justify-items-center">
            <%= poster(base,"romance","Diario de una pasión",1) %>
            <%= poster(base,"romance","La La Land",2) %>
            <%= poster(base,"romance","Titanic",3) %>
        </div>
    </section>

    <!-- ================= ANIMACIÓN ================= -->
    <section class="mb-14">
        <h2 class="text-2xl font-semibold mb-5 text-green-400">Animación</h2>
        <div class="grid grid-cols-2 md:grid-cols-3 lg:grid-cols-6 gap-6 justify-items-center">
            <%= poster(base,"animacion","Toy Story",1) %>
            <%= poster(base,"animacion","Shrek",2) %>
            <%= poster(base,"animacion","Kung Fu Panda",3) %>
        </div>
    </section>

    <!-- ================= DOCUMENTAL ================= -->
    <section class="mb-14">
        <h2 class="text-2xl font-semibold mb-5 text-orange-400">Documental</h2>
        <div class="grid grid-cols-2 md:grid-cols-3 lg:grid-cols-6 gap-6 justify-items-center">
            <%= poster(base,"documental","Nuestro Planeta",1) %>
            <%= poster(base,"documental","The Social Dilemma",2) %>
            <%= poster(base,"documental","Inside Job",3) %>
        </div>
    </section>

    <!-- ================= AVENTURA ================= -->
    <section class="mb-14">
        <h2 class="text-2xl font-semibold mb-5 text-lime-400">Aventura</h2>
        <div class="grid grid-cols-2 md:grid-cols-3 lg:grid-cols-6 gap-6 justify-items-center">
            <%= poster(base,"aventura","Indiana Jones",1) %>
            <%= poster(base,"aventura","Jumanji",2) %>
            <%= poster(base,"aventura","Piratas del Caribe",3) %>
        </div>
    </section>

    <!-- ================= SUSPENSO ================= -->
    <section class="mb-14">
        <h2 class="text-2xl font-semibold mb-5 text-red-400">Suspenso</h2>
        <div class="grid grid-cols-2 md:grid-cols-3 lg:grid-cols-6 gap-6 justify-items-center">
            <%= poster(base,"suspenso","Seven",1) %>
            <%= poster(base,"suspenso","Gone Girl",2) %>
            <%= poster(base,"suspenso","El silencio de los inocentes",3) %>
        </div>
    </section>

</div>

</body>
</html>
