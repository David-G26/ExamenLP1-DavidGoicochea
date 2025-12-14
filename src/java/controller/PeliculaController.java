package controller;

import dao.PeliculaDAO;
import dao.CategoriaDAO;
import model.Pelicula;
import model.Categoria;

import java.io.IOException;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/PeliculaController")
public class PeliculaController extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String accion = request.getParameter("accion");
        if (accion == null) {
            accion = "listar";
        }

        PeliculaDAO pdao = new PeliculaDAO();
        CategoriaDAO cdao = new CategoriaDAO();

        switch (accion) {
            case "listar":
                List<Pelicula> peliculas = pdao.listar();
                request.setAttribute("peliculas", peliculas);
                request.getRequestDispatcher("/views/admin/peliculas.jsp").forward(request, response);
                break;

            case "nuevo":
                // Cargar categorías para el select
                List<Categoria> categorias = cdao.listar();
                request.setAttribute("categorias", categorias);
                request.getRequestDispatcher("/views/admin/pelicula_nueva.jsp").forward(request, response);
                break;

            default:
                response.sendRedirect(request.getContextPath() + "/PeliculaController?accion=listar");
                break;
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String accion = request.getParameter("accion");

        if ("guardar".equals(accion)) {
            try {
                String titulo = request.getParameter("titulo");
                String descripcion = request.getParameter("descripcion");
                int duracion = Integer.parseInt(request.getParameter("duracion"));
                String imagen = request.getParameter("imagen");
                int id_categoria = Integer.parseInt(request.getParameter("id_categoria"));

                Pelicula p = new Pelicula();
                p.setTitulo(titulo);
                p.setDescripcion(descripcion);
                p.setDuracion(duracion);
                p.setImagen(imagen);
                p.setId_categoria(id_categoria);

                PeliculaDAO pdao = new PeliculaDAO();
                boolean ok = pdao.insertar(p); // Debe devolver true si se inserta correctamente

                if (ok) {
                    response.sendRedirect(request.getContextPath() + "/PeliculaController?accion=listar&msg=ok");
                } else {
                    response.sendRedirect(request.getContextPath() + "/PeliculaController?accion=nuevo&error=true");
                }

            } catch (Exception e) {
                e.printStackTrace();
                response.sendRedirect(request.getContextPath() + "/PeliculaController?accion=nuevo&error=true");
            }
        }
    }
}
