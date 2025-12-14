package model;

public class Usuario {
    private int id_usuario;
    private String usuario;
    private String password;
    private String correo;
    private String rol;

    public Usuario() {}

    public Usuario(int id_usuario, String usuario, String password, String correo, String rol) {
        this.id_usuario = id_usuario;
        this.usuario = usuario;
        this.password = password;
        this.correo = correo;
        this.rol = rol;
    }

    public int getId_usuario() { return id_usuario; }
    public void setId_usuario(int id_usuario) { this.id_usuario = id_usuario; }

    public String getUsuario() { return usuario; }
    public void setUsuario(String usuario) { this.usuario = usuario; }

    public String getPassword() { return password; }
    public void setPassword(String password) { this.password = password; }

    public String getCorreo() { return correo; }
    public void setCorreo(String correo) { this.correo = correo; }

    public String getRol() { return rol; }
    public void setRol(String rol) { this.rol = rol; }
}
