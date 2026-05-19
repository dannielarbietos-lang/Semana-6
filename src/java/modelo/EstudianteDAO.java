package modelo;

import java.sql.*;
import java.util.*;

public class EstudianteDAO {
    
    private Connection conexion; 
    
    public EstudianteDAO() {
        try {
            this.conexion = ConexionSingleton.obtenerConexion(); 
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    // INSERTAR
    public void insertar(Estudiante estudiante) throws SQLException {
        String SQL = "INSERT INTO Estudiantes (nombre, apellido, email, codigo_estudiante, fecha_nacimiento) VALUES (?, ?, ?, ?, ?)";
        try (PreparedStatement ps = conexion.prepareStatement(SQL)) {
            ps.setString(1, estudiante.getNombre());
            ps.setString(2, estudiante.getApellido());
            ps.setString(3, estudiante.getEmail());
            ps.setString(4, estudiante.getCodigo());
            ps.setString(5, estudiante.getFechaNacimiento());
            ps.executeUpdate();
        }
    }

    // LISTAR
    public List<Estudiante> listar() throws SQLException {
        List<Estudiante> estudiantes = new ArrayList<>();
        String SQL = "SELECT * FROM Estudiantes ORDER BY id_estudiante DESC";
        try (PreparedStatement ps = conexion.prepareStatement(SQL);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                estudiantes.add(new Estudiante(
                    rs.getInt("id_estudiante"),
                    rs.getString("nombre"),
                    rs.getString("apellido"),
                    rs.getString("email"),
                    rs.getString("codigo_estudiante"),
                    rs.getString("fecha_nacimiento")
                ));
            }
        }
        return estudiantes;
    }

    // OBTENER POR ID (alias compatible)
    public Estudiante obtenerPorId(int id) throws SQLException {
        return obtenerEstudiantePorId(id);
    }

    public Estudiante obtenerEstudiantePorId(int id) throws SQLException {
        Estudiante estudiante = null;
        String SQL = "SELECT * FROM Estudiantes WHERE id_estudiante = ?";
        try (PreparedStatement ps = conexion.prepareStatement(SQL)) {
            ps.setInt(1, id);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    estudiante = new Estudiante(
                        rs.getInt("id_estudiante"),
                        rs.getString("nombre"),
                        rs.getString("apellido"),
                        rs.getString("email"),
                        rs.getString("codigo_estudiante"),
                        rs.getString("fecha_nacimiento")
                    );
                }
            }
        }
        return estudiante;
    }

    // ACTUALIZAR
    public void actualizar(Estudiante estudiante) throws SQLException {
        String SQL = "UPDATE Estudiantes SET nombre=?, apellido=?, email=?, codigo_estudiante=?, fecha_nacimiento=? WHERE id_estudiante=?";
        try (PreparedStatement ps = conexion.prepareStatement(SQL)) {
            ps.setString(1, estudiante.getNombre());
            ps.setString(2, estudiante.getApellido());
            ps.setString(3, estudiante.getEmail());
            ps.setString(4, estudiante.getCodigo());
            ps.setString(5, estudiante.getFechaNacimiento());
            ps.setInt(6, estudiante.getId());
            ps.executeUpdate();
        }
    }

    // ELIMINAR
    public void eliminar(int id) throws SQLException {
        if (tieneCursosMatriculados(id)) {
            throw new SQLException("El estudiante no puede ser eliminado porque está matriculado en cursos.");
        }
        String SQL = "DELETE FROM Estudiantes WHERE id_estudiante = ?";
        try (PreparedStatement ps = conexion.prepareStatement(SQL)) {
            ps.setInt(1, id);
            ps.executeUpdate();
        }
    }

    private boolean tieneCursosMatriculados(int id) throws SQLException {
        String SQL = "SELECT COUNT(*) FROM Matriculas WHERE id_estudiante = ?";
        try (PreparedStatement ps = conexion.prepareStatement(SQL)) {
            ps.setInt(1, id);
            try (ResultSet rs = ps.executeQuery()) {
                return rs.next() && rs.getInt(1) > 0;
            }
        }
    }
}
