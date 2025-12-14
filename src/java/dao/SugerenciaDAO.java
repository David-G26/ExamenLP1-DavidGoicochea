package dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import model.Sugerencia;
import util.Conexion;

public class SugerenciaDAO {

    // Guardar nueva sugerencia
    public boolean guardarSugerencia(String usuario, String titulo, String categoria, int anio, String director, String descripcion, String imagen) {
        String sql = "INSERT INTO sugerencias(usuario, titulo, categoria, anio, director, descripcion, imagen, estado) VALUES (?, ?, ?, ?, ?, ?, ?, 'PENDIENTE')";
        try (Connection con = Conexion.getConexion();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, usuario);
            ps.setString(2, titulo);
            ps.setString(3, categoria);
            ps.setInt(4, anio);
            ps.setString(5, director);
            ps.setString(6, descripcion);
            ps.setString(7, imagen);

            return ps.executeUpdate() > 0;

        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }

    // Listar todas las sugerencias pendientes
    public List<Sugerencia> listarSugerenciasPendientes() {
        List<Sugerencia> lista = new ArrayList<>();
        String sql = "SELECT * FROM sugerencias WHERE estado='PENDIENTE' ORDER BY id DESC";

        try (Connection con = Conexion.getConexion();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                Sugerencia s = new Sugerencia();
                s.setId(rs.getInt("id"));
                s.setUsuario(rs.getString("usuario"));
                s.setTitulo(rs.getString("titulo"));
                s.setCategoria(rs.getString("categoria"));
                s.setAnio(rs.getInt("anio"));
                s.setDirector(rs.getString("director"));
                s.setDescripcion(rs.getString("descripcion"));
                s.setImagen(rs.getString("imagen"));
                s.setEstado(rs.getString("estado"));
                lista.add(s);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return lista;
    }

    // Actualizar estado o eliminar sugerencia si es rechazado
    public boolean actualizarEstado(int id, String accion) {
        String sql;

        if ("RECHAZAR".equalsIgnoreCase(accion)) {
            sql = "DELETE FROM sugerencias WHERE id = ?";
        } else { // ACEPTAR
            sql = "UPDATE sugerencias SET estado = ? WHERE id = ?";
        }

        try (Connection con = Conexion.getConexion();
             PreparedStatement ps = con.prepareStatement(sql)) {

            if ("RECHAZAR".equalsIgnoreCase(accion)) {
                ps.setInt(1, id);
            } else {
                ps.setString(1, accion); // ACEPTAR
                ps.setInt(2, id);
            }

            return ps.executeUpdate() > 0;

        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }

    public List<Sugerencia> listarSugerencias() {
        throw new UnsupportedOperationException("Not supported yet."); // Generated from nbfs://nbhost/SystemFileSystem/Templates/Classes/Code/GeneratedMethodBody
    }
}
