package controller;

import dao.CategoriaDAO;
import model.Categoria;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.util.List;

@WebServlet("/CategoriaController")
public class CategoriaController extends HttpServlet {

    private CategoriaDAO dao = new CategoriaDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        List<Categoria> categorias = dao.listar();
        request.setAttribute("categorias", categorias);
        request.getRequestDispatcher("/views/admin/categorias.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String nombre = request.getParameter("nombre");
        String idStr = request.getParameter("id");

        if (nombre != null && !nombre.trim().isEmpty()) {
            Categoria c = new Categoria();
            if (idStr != null && !idStr.isEmpty()) {
                c.setId(Integer.parseInt(idStr));
            }
            c.setNombre(nombre);
            dao.insertar(c);
        }

        // Redirige al GET para refrescar tabla automáticamente
        response.sendRedirect(request.getContextPath() + "/CategoriaController");
    }
}
