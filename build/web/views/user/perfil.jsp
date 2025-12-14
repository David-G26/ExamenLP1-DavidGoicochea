<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="model.Usuario" %>
<%
    // Obtener el usuario logueado desde la sesión
    Usuario u = (Usuario) session.getAttribute("usuarioLog");
    if (u == null) {
        // Redirigir a login si no hay usuario
        response.sendRedirect(request.getContextPath() + "/views/auth/login.jsp");
        return;
    }
%>

<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Perfil | MiniFlix</title>
    <link href="https://cdn.jsdelivr.net/npm/tailwindcss@2.2.19/dist/tailwind.min.css" rel="stylesheet">
</head>
<body class="bg-gray-900 text-white min-h-screen">

<jsp:include page="/views/shared/navbar.jsp" />

<main class="max-w-4xl mx-auto px-6 py-10">

    <h1 class="text-3xl font-bold mb-6">Perfil de Usuario</h1>

    <div class="bg-gray-800 p-6 rounded-xl shadow-md space-y-4">

        <div class="flex items-center space-x-4">
            <div class="w-20 h-20 bg-gray-700 rounded-full flex items-center justify-center text-2xl font-bold">
                <%= u.getUsuario().substring(0,1).toUpperCase() %>
            </div>
            <div>
                <h2 class="text-xl font-bold"><%= u.getUsuario() %></h2>
                <p class="text-gray-400">Rol: <%= u.getRol() %></p>
            </div>
        </div>

        <hr class="border-gray-700">

        <div class="space-y-2">
            <a href="#" class="block bg-pink-600 hover:bg-pink-700 px-4 py-2 rounded">Editar Perfil</a>
<!-- Cerrar sesión apuntando al index -->
<a href="<%=request.getContextPath()%>/index.jsp" 
   class="block bg-red-600 hover:bg-red-700 px-4 py-2 rounded">
   Cerrar Sesión
</a>

        </div>

    </div>

</main>

</body>
</html>
