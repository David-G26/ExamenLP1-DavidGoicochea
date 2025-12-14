package controller;

import dao.SugerenciaDAO;
import model.Sugerencia;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.util.List;

@WebServlet("/AdminSugerenciasServlet")
public class AdminSugerenciasServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        SugerenciaDAO dao = new SugerenciaDAO();
        List<Sugerencia> lista = dao.listarSugerenciasPendientes();

        request.setAttribute("sugerencias", lista);
        request.getRequestDispatcher("/views/admin/sugerencias.jsp").forward(request, response);
    }
}
