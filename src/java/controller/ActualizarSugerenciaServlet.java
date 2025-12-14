package controller;

import dao.SugerenciaDAO;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;

@WebServlet("/ActualizarSugerenciaServlet")
public class ActualizarSugerenciaServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String idStr = request.getParameter("id");
        String accion = request.getParameter("accion"); // "ACEPTAR" o "RECHAZAR"

        if (idStr == null || accion == null) {
            response.sendRedirect(request.getContextPath() + "/AdminSugerenciasServlet?error=true");
            return;
        }

        int id = Integer.parseInt(idStr);

        SugerenciaDAO dao = new SugerenciaDAO();
        boolean ok = dao.actualizarEstado(id, accion);

        if (ok) {
            response.sendRedirect(request.getContextPath() + "/AdminSugerenciasServlet?msg=ok");
        } else {
            response.sendRedirect(request.getContextPath() + "/AdminSugerenciasServlet?error=true");
        }
    }
}
