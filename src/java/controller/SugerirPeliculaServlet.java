package controller;

import dao.SugerenciaDAO;
import model.Sugerencia;
import model.Usuario;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;

@WebServlet("/SugerirPeliculaServlet")
public class SugerirPeliculaServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession sesion = request.getSession();
        Usuario u = (Usuario) sesion.getAttribute("usuarioLog");

        if (u == null) {
            response.sendRedirect(request.getContextPath() + "/views/auth/login.jsp");
            return;
        }

        String titulo = request.getParameter("titulo");
        String categoria = request.getParameter("categoria");
        int anio = Integer.parseInt(request.getParameter("anio"));
        String director = request.getParameter("director");
        String descripcion = request.getParameter("descripcion");
        String imagen = request.getParameter("imagen");

        SugerenciaDAO dao = new SugerenciaDAO();

        boolean ok = dao.guardarSugerencia(u.getUsuario(), titulo, categoria, anio, director, descripcion, imagen);

        if (ok) {
            response.sendRedirect(request.getContextPath() + "/views/user/sugerir.jsp?msg=sugerencia_enviada");
        } else {
            response.sendRedirect(request.getContextPath() + "/views/user/sugerir.jsp?error=true");
        }
    }
}
