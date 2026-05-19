package modelo;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class ConexionSingleton {
    private static final String URL = "jdbc:mysql://localhost:3306/gestion_academica_db";
    private static final String USER = "root"; // 
    private static final String PASS = ""; //
    private static Connection connection = null;

    private ConexionSingleton() {
        // Constructor privado para evitar instanciación externa
    }

    public static Connection obtenerConexion() throws SQLException {
        if (connection == null || connection.isClosed()) {
            try {
               
                Class.forName("com.mysql.cj.jdbc.Driver");
                connection = DriverManager.getConnection(URL, USER, PASS);
                System.out.println("Conexión a la base de datos establecida.");
            } catch (ClassNotFoundException e) {
                // Manejar si el JAR del conector MySQL no se encuentra
                System.err.println("Error: No se encontró el driver JDBC de MySQL.");
                throw new SQLException("Error al cargar el driver JDBC: " + e.getMessage());
            }
        }
        return connection;
    }

    public static void cerrarConexion() {
        if (connection != null) {
            try {
                connection.close();
                connection = null;
                System.out.println("Conexión a la base de datos cerrada.");
            } catch (SQLException e) {
                e.printStackTrace();
            }
        }
    }
}