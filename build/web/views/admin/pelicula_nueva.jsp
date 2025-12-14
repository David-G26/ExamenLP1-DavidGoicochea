<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Registrar Nueva Película</title>
    <link href="https://cdn.jsdelivr.net/npm/tailwindcss@2.2.19/dist/tailwind.min.css" rel="stylesheet">
    <style>
        /* Hacer que el select abra hacia arriba */
        select {
            direction: ltr;
        }
        select option {
            background-color: #1f2937; /* bg-gray-900 */
            color: white;
        }
    </style>
</head>
<body class="bg-gray-900 text-white p-6">

<h1 class="text-3xl font-bold mb-6">Registrar Nueva Película</h1>

<form action="PeliculaController" method="post" class="space-y-4 bg-gray-800 p-6 rounded-xl shadow-lg">
    <input type="hidden" name="accion" value="guardar">

    <div>
        <label class="block text-sm font-semibold mb-1">Título</label>
        <input type="text" name="titulo" required
               class="w-full px-4 py-2 rounded bg-gray-900 border border-gray-700 focus:outline-none focus:ring-2 focus:ring-pink-500">
    </div>

    <div>
        <label class="block text-sm font-semibold mb-1">Descripción</label>
        <textarea name="descripcion" rows="4" required
                  class="w-full px-4 py-2 rounded bg-gray-900 border border-gray-700 focus:outline-none focus:ring-2 focus:ring-pink-500"></textarea>
    </div>

    <div>
        <label class="block text-sm font-semibold mb-1">Duración (min)</label>
        <input type="number" name="duracion" required
               class="w-full px-4 py-2 rounded bg-gray-900 border border-gray-700 focus:outline-none focus:ring-2 focus:ring-pink-500">
    </div>

    <div>
        <label class="block text-sm font-semibold mb-1">Imagen (URL o nombre)</label>
        <input type="text" name="imagen" required
               class="w-full px-4 py-2 rounded bg-gray-900 border border-gray-700 focus:outline-none focus:ring-2 focus:ring-pink-500">
    </div>

    <!-- MENÚ DE CATEGORÍAS FIJO -->
    <div>
        <label class="block text-sm font-semibold mb-1">Categoría</label>
        <select name="categoria" required
                class="w-full px-4 py-2 rounded bg-gray-900 border border-gray-700 focus:outline-none focus:ring-2 focus:ring-pink-500">
            <option value="">Seleccione una categoría</option>
            <option>Acción</option>
            <option>Comedia</option>
            <option>Drama</option>
            <option>Terror</option>
            <option>Ciencia Ficción</option>
            <option>Romance</option>
            <option>Animación</option>
            <option>Documental</option>
            <option>Aventura</option>
            <option>Suspenso</option>
        </select>
    </div>

    <div class="text-center">
        <button type="submit"
                class="bg-pink-600 hover:bg-pink-700 px-6 py-2 rounded-lg font-semibold transition">
            Guardar Película
        </button>
    </div>

</form>

</body>
</html>
