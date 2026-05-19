package controlador;

import modelo.Estudiante;
import modelo.EstudianteDAO;
import java.io.IOException;
import java.sql.SQLException;
import java.util.List;
import javax.servlet.*;
import javax.servlet.http.*;

public class EstudianteServlet extends HttpServlet {

    private EstudianteDAO estudianteDAO = new EstudianteDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        String accion = request.getParameter("accion");
        if (accion == null) accion = "listar";
        
        try {
            switch (accion) {
                case "nuevo":
                    mostrarFormularioNuevo(request, response);
                    break;
                case "editar":
                    mostrarFormularioEditar(request, response);
                    break;
                case "eliminar":
                    eliminarEstudiante(request, response);
                    break;
                default:
                    listarEstudiantes(request, response);
                    break;
            }
        } catch (SQLException e) {
            request.setAttribute("error", e.getMessage());
            request.getRequestDispatcher("/WEB-INF/jsp/error.jsp").forward(request, response);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        String accion = request.getParameter("accion");
        
        try {
            switch (accion) {
                case "insertar":
                    insertarEstudiante(request, response);
                    break;
                case "actualizar":
                    actualizarEstudiante(request, response);
                    break;
                default:
                    listarEstudiantes(request, response);
                    break;
            }
        } catch (SQLException e) {
            request.setAttribute("error", e.getMessage());
            request.getRequestDispatcher("/WEB-INF/jsp/error.jsp").forward(request, response);
        }
    }

    private void listarEstudiantes(HttpServletRequest request, HttpServletResponse response)
            throws SQLException, ServletException, IOException {
        List<Estudiante> lista = estudianteDAO.listar();
        request.setAttribute("listaEstudiantes", lista);
        request.getRequestDispatcher("/WEB-INF/jsp/lista_estudiantes.jsp").forward(request, response);
    }

    private void mostrarFormularioNuevo(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.getRequestDispatcher("/WEB-INF/jsp/form_estudiantes.jsp").forward(request, response);
    }

    private void mostrarFormularioEditar(HttpServletRequest request, HttpServletResponse response)
            throws SQLException, ServletException, IOException {
        int id = Integer.parseInt(request.getParameter("id"));
        Estudiante estudiante = estudianteDAO.obtenerPorId(id);
        request.setAttribute("estudiante", estudiante);
        request.getRequestDispatcher("/WEB-INF/jsp/form_estudiantes.jsp").forward(request, response);
    }

    private void insertarEstudiante(HttpServletRequest request, HttpServletResponse response)
            throws SQLException, IOException {
        Estudiante e = new Estudiante(
            0,
            request.getParameter("nombre"),
            request.getParameter("apellido"),
            request.getParameter("email"),
            request.getParameter("codigo"),
            request.getParameter("fechaNacimiento")
        );
        estudianteDAO.insertar(e);
        response.sendRedirect(request.getContextPath() + "/estudiantes?accion=listar");
    }

    private void actualizarEstudiante(HttpServletRequest request, HttpServletResponse response)
            throws SQLException, IOException {
        Estudiante e = new Estudiante(
            Integer.parseInt(request.getParameter("id")),
            request.getParameter("nombre"),
            request.getParameter("apellido"),
            request.getParameter("email"),
            request.getParameter("codigo"),
            request.getParameter("fechaNacimiento")
        );
        estudianteDAO.actualizar(e);
        response.sendRedirect(request.getContextPath() + "/estudiantes?accion=listar");
    }

    private void eliminarEstudiante(HttpServletRequest request, HttpServletResponse response)
            throws SQLException, IOException {
        int id = Integer.parseInt(request.getParameter("id"));
        estudianteDAO.eliminar(id);
        response.sendRedirect(request.getContextPath() + "/estudiantes?accion=listar");
    }
}
