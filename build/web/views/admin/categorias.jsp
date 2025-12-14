<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Categorías</title>
    <script src="https://cdn.tailwindcss.com"></script>
</head>
<body class="bg-gray-100 p-6">

<h1 class="text-3xl font-bold text-center mb-6">Categorías</h1>

<!-- Tabla de categorías -->
<div class="mb-6">
    <table class="table-auto w-full border-collapse border border-gray-300">
        <thead>
            <tr class="bg-gray-200">
                <th class="px-4 py-2 border">ID</th>
                <th class="px-4 py-2 border">Nombre</th>
            </tr>
        </thead>
        <tbody>
            <c:forEach var="categoria" items="${categorias}">
                <tr>
                    <td class="px-4 py-2 border">${categoria.id}</td>
                    <td class="px-4 py-2 border">${categoria.nombre}</td>
                </tr>
            </c:forEach>
        </tbody>
    </table>
</div>

<!-- Botón para abrir modal -->
<div class="text-center">
    <button id="openModal" class="bg-blue-600 hover:bg-blue-700 text-white px-4 py-2 rounded">
        + Agregar Categoría
    </button>
</div>

<!-- Modal -->
<div id="modal" class="fixed inset-0 bg-black bg-opacity-50 hidden justify-center items-center">
    <div class="bg-white p-6 rounded shadow w-96">
        <h2 class="text-xl font-bold mb-4">Agregar Nueva Categoría</h2>
        <form action="CategoriaController" method="post" class="space-y-4">
            <label>ID (opcional)</label>
            <input type="number" name="id" class="w-full p-2 border rounded" placeholder="Dejar vacío para autoincremento">
            
            <label>Nombre</label>
            <input type="text" name="nombre" class="w-full p-2 border rounded" required>
            
            <div class="flex justify-end space-x-2 mt-4">
                <button type="button" id="closeModal" class="px-4 py-2 border rounded">Cancelar</button>
                <button type="submit" class="px-4 py-2 bg-blue-600 text-white rounded">Guardar</button>
            </div>
        </form>
    </div>
</div>

<script>
    const modal = document.getElementById('modal');
    document.getElementById('openModal').addEventListener('click', () => {
        modal.classList.remove('hidden');
        modal.classList.add('flex');
    });
    document.getElementById('closeModal').addEventListener('click', () => {
        modal.classList.add('hidden');
        modal.classList.remove('flex');
    });
</script>

</body>
</html>
