package conexion;

import java.sql.Statement;
import java.sql.ResultSet;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class OracleConexion {
    private static final String URL = "jdbc:oracle:thin:@localhost:1521/biblio";
    private static final String USER = "BIBLIOTECARIO";
    private static final String PASS = "1234567";

    public static Connection conectar() {
        Connection conexion = null;
        try {
            // Carga el driver de oracle
            Class.forName("oracle.jdbc.OracleDriver");
            conexion = DriverManager.getConnection(URL, USER, PASS);
            System.out.println("✓ Conexion exitosa");
        } catch (ClassNotFoundException e) {
            System.out.println("✕ Error al cargar el driver de Oracle: " + e.getMessage());
        } catch (SQLException e) {
            System.out.println("✕ Error al conectar a la base de datos Oracle: " + e.getMessage());
        }
        return conexion;
    }

    public static void ejecutarPruebaDeConexion() {
        Connection conexion = conectar();

        Statement stmt = null;
        ResultSet rs = null;
        
        if (conexion != null) {
            try {
                stmt = conexion.createStatement();
                String sql = "SELECT * FROM LIBRO";
                rs = stmt.executeQuery(sql);

                while (rs.next()){
                    int ID_LIBRO = rs.getInt("ID_LIBRO");
                    String TITULO = rs.getString("TITULO");
                    String AUTOR = rs.getString("AUTOR");
                    int STOCK_DISPONIBLE = rs.getInt("STOCK_DISPONIBLE");
                    char ESTADO = rs.getString("ESTADO").charAt(0);
                    System.out.println("ID Libro: " + ID_LIBRO + " | Título: " + TITULO + " | Autor: " + AUTOR + " | Stock Disponible: " + STOCK_DISPONIBLE + " | Estado: " + ESTADO);
                } 
            } catch (SQLException e) {
                System.out.println("✕ Error al ejecutar la prueba de conexión: " + e.getMessage());
            } finally {
                try {
                    if (rs != null) rs.close();
                    if (stmt != null) stmt.close();
                    if (conexion != null) conexion.close();
                } catch (SQLException e) {
                    System.out.println("✕ Error al cerrar la conexión: " + e.getMessage());
                }
            }
        }         
    }
}
