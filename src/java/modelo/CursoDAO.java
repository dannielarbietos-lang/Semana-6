package modelo;

import java.sql.*;
import java.util.*;

public class CursoDAO {
    
    private Connection conexion; 
    
    public CursoDAO() {
        try {
            this.conexion = ConexionSingleton.obtenerConexion(); 
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }
    
    // INSERTAR
    public void insertar(Curso curso) throws SQLException {
        String SQL = "INSERT INTO Cursos (nombre, descripcion, creditos, departamento) VALUES (?, ?, ?, ?)";
        try (PreparedStatement ps = conexion.prepareStatement(SQL)) {
            ps.setString(1, curso.getNombre());
            ps.setString(2, curso.getDescripcion());
            ps.setInt(3, curso.getCreditos());
            ps.setString(4, curso.getDepartamento());
            ps.executeUpdate();
        }
    }
    
    // LISTAR
    public List<Curso> listar() throws SQLException {
        List<Curso> cursos = new ArrayList<>();
        String SQL = "SELECT * FROM Cursos ORDER BY id_curso DESC";
        try (PreparedStatement ps = conexion.prepareStatement(SQL);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                Curso c = new Curso(
                    rs.getInt("id_curso"),
                    rs.getString("nombre"),
                    rs.getString("descripcion"),
                    rs.getInt("creditos"),
                    rs.getString("departamento")
                );
                cursos.add(c);
            }
        }
        return cursos;
    }
    
    // OBTENER POR ID (alias compatible con tu servlet)
    public Curso obtenerPorId(int id) throws SQLException {
        return obtenerCursoPorId(id);
    }
    
    public Curso obtenerCursoPorId(int cursoId) throws SQLException {
        Curso curso = null;
        String SQL = "SELECT * FROM Cursos WHERE id_curso = ?";
        try (PreparedStatement ps = conexion.prepareStatement(SQL)) {
            ps.setInt(1, cursoId);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    curso = new Curso(
                        rs.getInt("id_curso"),
                        rs.getString("nombre"),
                        rs.getString("descripcion"),
                        rs.getInt("creditos"),
                        rs.getString("departamento")
                    );
                }
            }
        }
        return curso;
    }
    
    // ACTUALIZAR
    public void actualizar(Curso curso) throws SQLException {
        String SQL = "UPDATE Cursos SET nombre=?, descripcion=?, creditos=?, departamento=? WHERE id_curso=?";
        try (PreparedStatement ps = conexion.prepareStatement(SQL)) {
            ps.setString(1, curso.getNombre());
            ps.setString(2, curso.getDescripcion());
            ps.setInt(3, curso.getCreditos());
            ps.setString(4, curso.getDepartamento());
            ps.setInt(5, curso.getId());
            ps.executeUpdate();
        }
    }

    // ELIMINAR
    public void eliminar(int cursoId) throws SQLException {
        if (tieneMatriculas(cursoId)) {
            throw new SQLException("El curso no puede ser eliminado porque tiene estudiantes matriculados.");
        }
        String SQL = "DELETE FROM Cursos WHERE id_curso = ?";
        try (PreparedStatement ps = conexion.prepareStatement(SQL)) {
            ps.setInt(1, cursoId);
            ps.executeUpdate();
        }
    }

    private boolean tieneMatriculas(int cursoId) throws SQLException {
        String SQL = "SELECT COUNT(*) FROM Matriculas WHERE id_curso = ?";
        try (PreparedStatement ps = conexion.prepareStatement(SQL)) {
            ps.setInt(1, cursoId);
            try (ResultSet rs = ps.executeQuery()) {
                return rs.next() && rs.getInt(1) > 0;
            }
        }
    }
}
