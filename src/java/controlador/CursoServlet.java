package controlador;

import modelo.Curso;
import modelo.CursoDAO;
import java.io.IOException;
import java.sql.SQLException;
import java.util.List;
import javax.servlet.*;
import javax.servlet.http.*;

public class CursoServlet extends HttpServlet {

    private CursoDAO cursoDAO = new CursoDAO();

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
                    eliminarCurso(request, response);
                    break;
                default:
                    listarCursos(request, response);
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
                    insertarCurso(request, response);
                    break;
                case "actualizar":
                    actualizarCurso(request, response);
                    break;
                default:
                    listarCursos(request, response);
                    break;
            }
        } catch (SQLException e) {
            request.setAttribute("error", e.getMessage());
            request.getRequestDispatcher("/WEB-INF/jsp/error.jsp").forward(request, response);
        }
    }

    private void listarCursos(HttpServletRequest request, HttpServletResponse response)
            throws SQLException, ServletException, IOException {
        List<Curso> lista = cursoDAO.listar();
        request.setAttribute("listaCursos", lista);
        request.getRequestDispatcher("/WEB-INF/jsp/lista_cursos.jsp").forward(request, response);
    }

    private void mostrarFormularioNuevo(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.getRequestDispatcher("/WEB-INF/jsp/form_curso.jsp").forward(request, response);
    }

    private void mostrarFormularioEditar(HttpServletRequest request, HttpServletResponse response)
            throws SQLException, ServletException, IOException {
        int id = Integer.parseInt(request.getParameter("id"));
        Curso curso = cursoDAO.obtenerPorId(id);
        request.setAttribute("curso", curso);
        request.getRequestDispatcher("/WEB-INF/jsp/form_curso.jsp").forward(request, response);
    }

    private void insertarCurso(HttpServletRequest request, HttpServletResponse response)
            throws SQLException, IOException {
        Curso c = new Curso(
            0,
            request.getParameter("nombre"),
            request.getParameter("descripcion"),
            Integer.parseInt(request.getParameter("creditos")),
            request.getParameter("departamento")
        );
        cursoDAO.insertar(c);
        response.sendRedirect(request.getContextPath() + "/cursos?accion=listar");
    }

    private void actualizarCurso(HttpServletRequest request, HttpServletResponse response)
            throws SQLException, IOException {
        Curso c = new Curso(
            Integer.parseInt(request.getParameter("id")),
            request.getParameter("nombre"),
            request.getParameter("descripcion"),
            Integer.parseInt(request.getParameter("creditos")),
            request.getParameter("departamento")
        );
        cursoDAO.actualizar(c);
        response.sendRedirect(request.getContextPath() + "/cursos?accion=listar");
    }

    private void eliminarCurso(HttpServletRequest request, HttpServletResponse response)
            throws SQLException, IOException {
        int id = Integer.parseInt(request.getParameter("id"));
        cursoDAO.eliminar(id);
        response.sendRedirect(request.getContextPath() + "/cursos?accion=listar");
    }
}
