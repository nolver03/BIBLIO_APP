package modelos;

import java.sql.Date;

public class Usuario_Sistema {
    private int id_Usuario;
    private String Nombre, Correo, Tipo_Usuario, Estado, Usuario_bd;
    private Date Fecha_Alta; 

    public Usuario_Sistema() {
    }

    public Usuario_Sistema(int id_Usuario, String Nombre, String Correo, String Tipo_Usuario, String Estado, Date Fecha_Alta, String Usuario_bd) {
        this.id_Usuario = id_Usuario;
        this.Nombre = Nombre;
        this.Correo = Correo;
        this.Tipo_Usuario = Tipo_Usuario;
        this.Estado = Estado;
        this.Fecha_Alta = Fecha_Alta;
        this.Usuario_bd = Usuario_bd;
    }

    public int getId_Usuario() {
        return id_Usuario;
    }

    public void setId_Usuario(int id_Usuario) {
        this.id_Usuario = id_Usuario;
    }

    public String getNombre() {
        return Nombre;
    }

    public void setNombre(String nombre) {
        Nombre = nombre;
    }

    public String getCorreo() {
        return Correo;
    }

    public void setCorreo(String correo) {
        Correo = correo;
    }

    public String getTipo_Usuario() {
        return Tipo_Usuario;
    }

    public void setTipo_Usuario(String tipo_Usuario) {
        Tipo_Usuario = tipo_Usuario;
    }

    public String getEstado() {
        return Estado;
    }

    public void setEstado(String estado) {
        Estado = estado;
    }

    public Date getFecha_Alta() {
        return Fecha_Alta;
    }

    public void setFecha_Alta(Date fecha_Alta) {
        Fecha_Alta = fecha_Alta;
    }

    public String getUsuario_bd() {
        return Usuario_bd;
    }

    public void setUsuario_bd(String usuario_bd) {
        Usuario_bd = usuario_bd;
    }

}
