package modelo;

import java.sql.*;
import java.util.*;

public class MatriculaDAO {
    
    private Connection conexion; 
    
    public MatriculaDAO() {
        try {
            this.conexion = ConexionSingleton.obtenerConexion(); 
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    // INSERTAR
    public void insertar(Matricula matricula) throws SQLException {
        String SQL = "INSERT INTO Matriculas (id_estudiante, id_curso, estado) VALUES (?, ?, ?)";
        try (PreparedStatement ps = conexion.prepareStatement(SQL)) {
            ps.setInt(1, matricula.getEstudianteId());
            ps.setInt(2, matricula.getCursoId());
            ps.setString(3, matricula.getEstado());
            ps.executeUpdate();
        }
    }

    // LISTAR COMPLETO
    public List<Matricula> listar() throws SQLException {
        List<Matricula> matriculas = new ArrayList<>();
        String SQL = "SELECT M.id_matricula, M.id_estudiante, M.id_curso, M.fecha_matricula, M.estado, "
                   + "E.nombre AS nom_estudiante, C.nombre AS nom_curso "
                   + "FROM Matriculas M "
                   + "JOIN Estudiantes E ON M.id_estudiante = E.id_estudiante "
                   + "JOIN Cursos C ON M.id_curso = C.id_curso "
                   + "ORDER BY M.id_matricula DESC";
        try (PreparedStatement ps = conexion.prepareStatement(SQL);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                matriculas.add(new Matricula(
                    rs.getInt("id_matricula"),
                    rs.getInt("id_estudiante"),
                    rs.getInt("id_curso"),
                    rs.getString("fecha_matricula"),
                    rs.getString("estado"),
                    rs.getString("nom_estudiante"),
                    rs.getString("nom_curso")
                ));
            }
        }
        return matriculas;
    }

    // OBTENER POR ID (alias compatible)
    public Matricula obtenerPorId(int id) throws SQLException {
        return obtenerMatriculaPorId(id);
    }

    public Matricula obtenerMatriculaPorId(int id) throws SQLException {
        Matricula m = null;
        String SQL = "SELECT * FROM Matriculas WHERE id_matricula = ?";
        try (PreparedStatement ps = conexion.prepareStatement(SQL)) {
            ps.setInt(1, id);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    m = new Matricula(
                        rs.getInt("id_matricula"),
                        rs.getInt("id_estudiante"),
                        rs.getInt("id_curso"),
                        rs.getString("fecha_matricula"),
                        rs.getString("estado"),
                        null,
                        null
                    );
                }
            }
        }
        return m;
    }

    // ACTUALIZAR COMPLETO
    public void actualizarMatricula(Matricula m) throws SQLException {
        String SQL = "UPDATE Matriculas SET id_estudiante=?, id_curso=?, estado=? WHERE id_matricula=?";
        try (PreparedStatement ps = conexion.prepareStatement(SQL)) {
            ps.setInt(1, m.getEstudianteId());
            ps.setInt(2, m.getCursoId());
            ps.setString(3, m.getEstado());
            ps.setInt(4, m.getId());
            ps.executeUpdate();
        }
    }

    // ELIMINAR
    public void eliminar(int id) throws SQLException {
        String SQL = "DELETE FROM Matriculas WHERE id_matricula=?";
        try (PreparedStatement ps = conexion.prepareStatement(SQL)) {
            ps.setInt(1, id);
            ps.executeUpdate();
        }
    }
}
