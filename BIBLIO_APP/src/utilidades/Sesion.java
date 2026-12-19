package utilidades;

public class Sesion {
    public static String usuarioActual;

    public static void setUsuarioActual(String usuario) {
        usuarioActual = usuario;
    }

    public static String getUsuarioActual() {
        return usuarioActual;
    }

    public static boolean esUsuarioPrincipal() {
        return "BIBLIOTECARIO".equalsIgnoreCase(usuarioActual);
    }

}
