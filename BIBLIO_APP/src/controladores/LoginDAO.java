package controladores;

import conexion.OracleConexion;
import java.sql.CallableStatement;
import java.sql.Connection;
import java.sql.SQLException;
import modelos.Usuario_Sistema;


public class LoginDAO { 
    public static Usuario_Sistema ValidarLogin(String usuario_bd, String pass){
        Connection conexion = null;
        CallableStatement cstmt = null;
        Usuario_Sistema usuario_sistema = null;

        try {
            conexion = OracleConexion.conectar();
            String sql = "{call SP_VALIDAR_LOGIN_USUARIO(?, ?, ?, ?, ?)}";
            cstmt = conexion.prepareCall(sql);

            cstmt.setString(1, usuario_bd);
            cstmt.setString(2, pass);

            cstmt.registerOutParameter(3, java.sql.Types.INTEGER); // p_valido
            cstmt.registerOutParameter(4, java.sql.Types.VARCHAR); // p_nombre
            cstmt.registerOutParameter(5, java.sql.Types.VARCHAR); // Tipo_Usuario

            cstmt.execute();

            int valido = cstmt.getInt(3);
            if (valido == 1) {
                String Nombre = cstmt.getString(4);
                String Tipo_Usuario = cstmt.getString(5);
                usuario_sistema = new Usuario_Sistema();
                usuario_sistema.setUsuario_bd(usuario_bd);
                usuario_sistema.setNombre(Nombre);
                usuario_sistema.setTipo_Usuario(Tipo_Usuario);
            }
        } catch (SQLException e) {
            System.out.println("✕ Error al validar login: " + e.getMessage());
        } finally {
            try {
                if (cstmt != null) cstmt.close();
                if (conexion != null) conexion.close();
            } catch (SQLException e) {
                System.out.println("✕ Error al cerrar la conexión: " + e.getMessage());
            }
        }

        return usuario_sistema;
    }
}
