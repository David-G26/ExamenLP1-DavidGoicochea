package controller;

import dao.PeliculaDAO;
import model.Pelicula;

import java.io.IOException;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/HomeController")
public class HomeController extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        PeliculaDAO peliculaDAO = new PeliculaDAO();

        List<Pelicula> recomendadas = peliculaDAO.obtenerRecomendadas();
        List<Pelicula> populares = peliculaDAO.obtenerPopulares();
        List<Pelicula> nuevos = peliculaDAO.obtenerNuevos();

        // Pasar las listas al JSP
        request.setAttribute("recomendadas", recomendadas);
        request.setAttribute("populares", populares);
        request.setAttribute("nuevos", nuevos);

        request.getRequestDispatcher("/views/user/home.jsp").forward(request, response);
    }
}
