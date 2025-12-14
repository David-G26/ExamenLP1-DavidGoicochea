<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List" %>
<%@ page import="model.Sugerencia" %>

<%
    String rol = (String) session.getAttribute("rol");
    if (rol == null || !rol.equals("admin")) {
        response.sendRedirect(request.getContextPath() + "/views/auth/login.jsp");
        return;
    }
    String msg = request.getParameter("msg");
    String error = request.getParameter("error");
%>

<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Sugerencias | MiniFlix</title>
    <script src="https://cdn.tailwindcss.com"></script>
</head>
<body class="bg-gray-900 text-white min-h-screen">

<jsp:include page="/views/shared/navbar.jsp" />

<main class="max-w-7xl mx-auto px-6 py-10">
    <div class="mb-8">
        <h1 class="text-4xl font-extrabold text-center">📩 Sugerencias de Películas</h1>
        <p class="text-gray-400 text-center mt-2">Películas sugeridas por los usuarios</p>
    </div>

    <!-- Mensajes -->
    <%
        if ("ok".equals(msg)) {
    %>
        <div class="bg-green-600 text-white p-3 rounded mb-4 text-center">
            ✅ Acción realizada correctamente.
        </div>
    <%
        } else if ("true".equals(error)) {
    %>
        <div class="bg-red-600 text-white p-3 rounded mb-4 text-center">
            ❌ Ocurrió un error, inténtalo nuevamente.
        </div>
    <%
        }
    %>

    <!-- Tabla -->
    <div class="overflow-x-auto bg-slate-900 rounded-xl shadow-lg border border-slate-800">
        <table class="w-full text-left">
            <thead class="bg-slate-800 text-gray-300">
                <tr>
                    <th class="p-4">Usuario</th>
                    <th class="p-4">Película</th>
                    <th class="p-4">Categoría</th>
                    <th class="p-4">Año</th>
                    <th class="p-4 text-center">Acciones</th>
                </tr>
            </thead>
            <tbody class="divide-y divide-slate-800">
            <%
                List<Sugerencia> lista = (List<Sugerencia>) request.getAttribute("sugerencias");
                if (lista != null) {
                    for (Sugerencia s : lista) {
            %>
                <tr class="hover:bg-slate-800 transition">
                    <td class="p-4"><%= s.getUsuario() %></td>
                    <td class="p-4 font-semibold"><%= s.getTitulo() %></td>
                    <td class="p-4"><%= s.getCategoria() %></td>
                    <td class="p-4"><%= s.getAnio() %></td>
                    <td class="p-4 text-center space-x-2">
                        <a href="ActualizarSugerenciaServlet?id=<%= s.getId() %>&accion=ACEPTAR"
                           class="bg-green-600 hover:bg-green-700 px-4 py-1 rounded text-sm">Aceptar</a>
                        <a href="ActualizarSugerenciaServlet?id=<%= s.getId() %>&accion=RECHAZAR"
                           class="bg-red-600 hover:bg-red-700 px-4 py-1 rounded text-sm">Rechazar</a>
                    </td>
                </tr>
            <%
                    }
                }
            %>
            </tbody>
        </table>
    </div>

    <div class="mt-8 text-center">
        <a href="${pageContext.request.contextPath}/views/admin/dashboard.jsp"
           class="inline-block bg-gray-700 hover:bg-gray-600 px-6 py-2 rounded">
           ⬅ Volver al Dashboard
        </a>
    </div>
</main>

</body>
</html>
