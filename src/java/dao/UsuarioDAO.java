package dao;

import java.sql.*;
import model.Usuario;
import util.Conexion;

public class UsuarioDAO {

    public Usuario login(String user, String pass) {
        Usuario u = null;
        String sql = "SELECT * FROM tb_usuario WHERE usuario=? AND password=?";

        try (Connection con = Conexion.getConexion();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, user);
            ps.setString(2, pass);

            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                u = new Usuario();
                u.setId_usuario(rs.getInt("id_usuario"));
                u.setUsuario(rs.getString("usuario"));
                u.setPassword(rs.getString("password"));
                u.setCorreo(rs.getString("correo"));
                u.setRol(rs.getString("rol"));
            }

        } catch (Exception e) {
            System.out.println("Error en login: " + e.getMessage());
        }

        return u;
    }

    public boolean register(String usuario, String correo, String password) {
        boolean registrado = false;
        String sql = "INSERT INTO tb_usuario(usuario, correo, password, rol) VALUES (?, ?, ?, 'user')";

        try (Connection con = Conexion.getConexion();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, usuario);
            ps.setString(2, correo);
            ps.setString(3, password);

            registrado = ps.executeUpdate() > 0;

        } catch (Exception e) {
            System.out.println("Error en register: " + e.getMessage());
        }

        return registrado;
    }
}
