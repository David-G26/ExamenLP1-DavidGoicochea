package controller;

import dao.UsuarioDAO;
import model.Usuario;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/UsuarioController")
public class UsuarioController extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String accion = request.getParameter("accion");
        UsuarioDAO dao = new UsuarioDAO();

        if ("login".equals(accion)) {

            String usuario = request.getParameter("usuario");
            String password = request.getParameter("password");

            Usuario u = dao.login(usuario, password);

            if (u != null) {
                HttpSession sesion = request.getSession();
                sesion.setAttribute("usuarioLog", u);
                sesion.setAttribute("rol", u.getRol()); // ✅ CLAVE

                if ("admin".equalsIgnoreCase(u.getRol())) {
                    response.sendRedirect(request.getContextPath() + "/views/admin/dashboard.jsp");
                } else {
                    response.sendRedirect(request.getContextPath() + "/views/user/home.jsp");
                }

            } else {
                response.sendRedirect(request.getContextPath() + "/views/auth/login.jsp?error=true");
            }

        } else if ("register".equals(accion)) {

            String usuario = request.getParameter("usuario");
            String correo = request.getParameter("correo");
            String password = request.getParameter("password");

            boolean registrado = dao.register(usuario, correo, password);

            if (registrado) {
                response.sendRedirect(request.getContextPath() + "/views/auth/login.jsp?register=success");
            } else {
                response.sendRedirect(request.getContextPath() + "/views/auth/register.jsp?error=true");
            }
        }
    }
}
