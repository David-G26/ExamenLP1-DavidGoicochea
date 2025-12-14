<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    String rol = (String) session.getAttribute("rol");
    if (rol == null || !rol.equals("admin")) {
        response.sendRedirect(request.getContextPath() + "/views/auth/login.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Dashboard | MiniFlix</title>
    <script src="https://cdn.tailwindcss.com"></script>
</head>
<body class="min-h-screen text-white bg-gray-900">

<jsp:include page="/views/shared/navbar.jsp" />

<main class="max-w-6xl mx-auto px-6 py-10">
    <h1 class="text-4xl font-extrabold mb-6">🎬 Panel de Administración</h1>
    
    <section class="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-3 gap-8">
        <!-- Películas -->
        <a href="${pageContext.request.contextPath}/PeliculaController?accion=listar"
           class="group bg-slate-900 rounded-2xl p-6 border border-slate-800
                  hover:border-purple-500 transition-all hover:-translate-y-1">
            <h2 class="text-xl font-bold group-hover:text-purple-400">🎞 Películas</h2>
            <p class="text-gray-400 mt-2">Agrega, edita o elimina películas del catálogo</p>
        </a>

        <!-- Sugerencias -->
        <a href="${pageContext.request.contextPath}/AdminSugerenciasServlet"
           class="group bg-slate-900 rounded-2xl p-6 border border-slate-800
                  hover:border-pink-500 transition-all hover:-translate-y-1">
            <h2 class="text-xl font-bold group-hover:text-pink-400">📩 Sugerencias</h2>
            <p class="text-gray-400 mt-2">Revisa las películas sugeridas por los usuarios</p>
        </a>

<!-- Categorías -->
<a href="${pageContext.request.contextPath}/CategoriaController?accion=listar"
   class="group bg-slate-900 rounded-2xl p-6 border border-slate-800
          hover:border-blue-500 transition-all hover:-translate-y-1">
    <h2 class="text-xl font-bold group-hover:text-blue-400">📂 Categorías</h2>
    <p class="text-gray-400 mt-2">Administra las categorías del sistema</p>
</a>


    </section>
</main>

</body>
</html>
