<%
    request.setAttribute("pageTitle", "Iniciar sesión | MiniFlix");
%>

<jsp:include page="../shared/header.jsp"/>
<jsp:include page="../shared/navbar.jsp"/>

<div class="min-h-screen flex items-center justify-center bg-gray-900">
    <div class="bg-black bg-opacity-80 p-8 rounded w-full max-w-md">
        <h2 class="text-3xl font-bold mb-6 text-center">Iniciar sesión</h2>

        <form method="post" action="${pageContext.request.contextPath}/UsuarioController">
            <input type="hidden" name="accion" value="login">

            <input type="text" name="usuario" placeholder="Usuario"
                   class="w-full mb-4 p-3 rounded bg-gray-800 text-white" required>

            <input type="password" name="password" placeholder="Contraseña"
                   class="w-full mb-6 p-3 rounded bg-gray-800 text-white" required>

            <button class="w-full bg-red-600 hover:bg-red-700 py-3 rounded font-semibold">
                Entrar
            </button>
        </form>

        <div class="text-center text-gray-400 mt-4 space-y-2">
            <p><a href="${pageContext.request.contextPath}/views/auth/forgot_password.jsp"
                  class="hover:underline">¿Olvidaste tu contraseña?</a></p>

            <p>¿No tienes cuenta?
                <a href="${pageContext.request.contextPath}/views/auth/register.jsp"
                   class="text-red-500 hover:underline">Regístrate</a>
            </p>
        </div>
    </div>
</div>

<jsp:include page="../shared/footer.jsp"/>
