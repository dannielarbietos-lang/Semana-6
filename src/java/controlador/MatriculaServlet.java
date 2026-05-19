package controlador;

import modelo.*;
import java.io.IOException;
import java.sql.SQLException;
import java.util.List;
import javax.servlet.*;
import javax.servlet.http.*;

public class MatriculaServlet extends HttpServlet {

    private MatriculaDAO matriculaDAO = new MatriculaDAO();
    private EstudianteDAO estudianteDAO = new EstudianteDAO();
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
                    eliminarMatricula(request, response);
                    break;
                default:
                    listarMatriculas(request, response);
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
                    insertarMatricula(request, response);
                    break;
                case "actualizar":
                    actualizarMatricula(request, response);
                    break;
                default:
                    listarMatriculas(request, response);
                    break;
            }
        } catch (SQLException e) {
            request.setAttribute("error", e.getMessage());
            request.getRequestDispatcher("/WEB-INF/jsp/error.jsp").forward(request, response);
        }
    }

    private void listarMatriculas(HttpServletRequest request, HttpServletResponse response)
            throws SQLException, ServletException, IOException {
        List<Matricula> lista = matriculaDAO.listar();
        request.setAttribute("listaMatriculas", lista);
        request.getRequestDispatcher("/WEB-INF/jsp/lista_matriculas.jsp").forward(request, response);
    }

    private void mostrarFormularioNuevo(HttpServletRequest request, HttpServletResponse response)
            throws SQLException, ServletException, IOException {
        request.setAttribute("estudiantes", estudianteDAO.listar());
        request.setAttribute("cursos", cursoDAO.listar());
        request.getRequestDispatcher("/WEB-INF/jsp/form_matricula.jsp").forward(request, response);
    }

    private void mostrarFormularioEditar(HttpServletRequest request, HttpServletResponse response)
            throws SQLException, ServletException, IOException {
        int id = Integer.parseInt(request.getParameter("id"));
        Matricula matricula = matriculaDAO.obtenerPorId(id);
        request.setAttribute("matricula", matricula);
        request.setAttribute("estudiantes", estudianteDAO.listar());
        request.setAttribute("cursos", cursoDAO.listar());
        request.getRequestDispatcher("/WEB-INF/jsp/form_matricula.jsp").forward(request, response);
    }

    private void insertarMatricula(HttpServletRequest request, HttpServletResponse response)
            throws SQLException, IOException {
        Matricula m = new Matricula(
            0,
            Integer.parseInt(request.getParameter("id_estudiante")),
            Integer.parseInt(request.getParameter("id_curso")),
            null,
            request.getParameter("estado"),
            null,
            null
        );
        matriculaDAO.insertar(m);
        response.sendRedirect(request.getContextPath() + "/matriculas?accion=listar");
    }

    private void actualizarMatricula(HttpServletRequest request, HttpServletResponse response)
            throws SQLException, IOException {
        Matricula m = new Matricula(
            Integer.parseInt(request.getParameter("id")),
            Integer.parseInt(request.getParameter("id_estudiante")),
            Integer.parseInt(request.getParameter("id_curso")),
            null,
            request.getParameter("estado"),
            null,
            null
        );
        matriculaDAO.actualizarMatricula(m);
        response.sendRedirect(request.getContextPath() + "/matriculas?accion=listar");
    }

    private void eliminarMatricula(HttpServletRequest request, HttpServletResponse response)
            throws SQLException, IOException {
        int id = Integer.parseInt(request.getParameter("id"));
        matriculaDAO.eliminar(id);
        response.sendRedirect(request.getContextPath() + "/matriculas?accion=listar");
    }
}
