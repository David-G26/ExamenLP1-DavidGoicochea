<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    String msg = (String) request.getAttribute("msg");
    Boolean error = (Boolean) request.getAttribute("error");
%>

<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Sugerir Película | Miniflix</title>
    <script src="https://cdn.jsdelivr.net/npm/@tailwindcss/browser@4"></script>
</head>
<body class="bg-gray-900 text-white">

<!-- NAVBAR -->
<jsp:include page="/views/shared/navbar.jsp" />

<div class="max-w-3xl mx-auto px-6 py-12">

    <!-- TÍTULO -->
    <div class="text-center mb-10">
        <h1 class="text-4xl font-extrabold text-pink-500">Sugerir Película</h1>
        <p class="mt-2 text-gray-400 text-sm">Ayúdanos a ampliar el catálogo de Miniflix</p>
    </div>

    <!-- Mensajes -->
    <%
        if ("sugerencia_enviada".equals(msg)) {
    %>
        <div class="bg-yellow-400 text-black p-3 rounded mb-4 text-center">
            ⚡ Su sugerencia fue enviada correctamente.
        </div>
    <%
        } else if (error != null && error) {
    %>
        <div class="bg-red-600 text-white p-3 rounded mb-4 text-center">
            ❌ Ocurrió un error al enviar la sugerencia, inténtelo nuevamente.
        </div>
    <%
        }
    %>

    <!-- FORMULARIO -->
    <form action="<%=request.getContextPath()%>/SugerirPeliculaServlet" method="post"
          class="bg-gray-800 p-8 rounded-xl shadow-lg space-y-6">

        <div>
            <label class="block text-sm font-semibold mb-1">Título</label>
            <input type="text" name="titulo" required
                   class="w-full px-4 py-2 rounded bg-gray-900 border border-gray-700 focus:outline-none focus:ring-2 focus:ring-pink-500">
        </div>

        <div>
            <label class="block text-sm font-semibold mb-1">Categoría</label>
            <select name="categoria" required
                    class="w-full px-4 py-2 rounded bg-gray-900 border border-gray-700">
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

        <div>
            <label class="block text-sm font-semibold mb-1">Año de estreno</label>
            <input type="number" name="anio" min="1900" max="2100" required
                   class="w-full px-4 py-2 rounded bg-gray-900 border border-gray-700">
        </div>

        <div>
            <label class="block text-sm font-semibold mb-1">Director</label>
            <input type="text" name="director" required
                   class="w-full px-4 py-2 rounded bg-gray-900 border border-gray-700">
        </div>

        <div>
            <label class="block text-sm font-semibold mb-1">Descripción</label>
            <textarea name="descripcion" rows="4" required
                      class="w-full px-4 py-2 rounded bg-gray-900 border border-gray-700"></textarea>
        </div>

        <div>
            <label class="block text-sm font-semibold mb-1">Imagen (nombre o URL)</label>
            <input type="text" name="imagen" placeholder="pelicula4.jpg o https://..."
                   class="w-full px-4 py-2 rounded bg-gray-900 border border-gray-700">
        </div>

        <div class="text-center">
            <button type="submit"
                    class="px-8 py-3 bg-pink-600 hover:bg-pink-700 rounded-lg font-semibold transition">
                Enviar sugerencia
            </button>
        </div>

    </form>
</div>

</body>
</html>
