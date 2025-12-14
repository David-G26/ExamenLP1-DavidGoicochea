<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html>
<head>
    <title>Películas | MiniFlix</title>
    <link href="https://cdn.jsdelivr.net/npm/tailwindcss@2.2.19/dist/tailwind.min.css" rel="stylesheet">
</head>
<body class="bg-gray-900 text-white p-6">

<h1 class="text-3xl font-bold mb-6">🎬 Películas (Admin)</h1>

<a href="${pageContext.request.contextPath}/PeliculaController?accion=nuevo"
   class="bg-red-600 hover:bg-red-700 text-white px-4 py-2 rounded mb-6 inline-block">
   + Registrar Película
</a>

<div class="grid grid-cols-1 md:grid-cols-3 gap-6 mt-4">
    <c:forEach var="p" items="${peliculas}">
        <div class="bg-gray-800 rounded shadow p-4">
            <img src="${p.imagen}" class="w-full h-64 object-cover rounded mb-3">
            <h2 class="text-xl font-semibold">${p.titulo}</h2>
            <p class="text-sm text-gray-400">${p.descripcion}</p>
            <p class="text-sm mt-2">${p.duracion} min</p>
        </div>
    </c:forEach>
</div>

</body>
</html>
