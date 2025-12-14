package dao;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;
import model.Pelicula;
import util.Conexion;

public class PeliculaDAO {

    // Listar todas las películas
    public List<Pelicula> listar() {
        List<Pelicula> lista = new ArrayList<>();
        String sql = "SELECT * FROM peliculas ORDER BY id DESC";

        try (Connection con = Conexion.getConexion();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                Pelicula p = new Pelicula();
                p.setId(rs.getInt("id"));
                p.setTitulo(rs.getString("titulo"));
                p.setDescripcion(rs.getString("descripcion"));
                p.setDuracion(rs.getInt("duracion"));
                p.setImagen(rs.getString("imagen"));
                p.setId_categoria(rs.getInt("id_categoria"));
                lista.add(p);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return lista;
    }

    // Insertar película
    public boolean insertar(Pelicula p) {
        String sql = "INSERT INTO peliculas(titulo, descripcion, duracion, imagen, id_categoria) VALUES (?, ?, ?, ?, ?)";
        try (Connection con = Conexion.getConexion();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, p.getTitulo());
            ps.setString(2, p.getDescripcion());
            ps.setInt(3, p.getDuracion());
            ps.setString(4, p.getImagen());
            ps.setInt(5, p.getId_categoria());

            ps.executeUpdate();
            return true;

        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }

    // 🔹 Obtener películas recomendadas (por ejemplo, 5 más recientes)
    public List<Pelicula> obtenerRecomendadas() {
        List<Pelicula> recomendadas = new ArrayList<>();
        String sql = "SELECT * FROM peliculas ORDER BY id DESC LIMIT 5";

        try (Connection con = Conexion.getConexion();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                Pelicula p = new Pelicula();
                p.setId(rs.getInt("id"));
                p.setTitulo(rs.getString("titulo"));
                p.setDescripcion(rs.getString("descripcion"));
                p.setDuracion(rs.getInt("duracion"));
                p.setImagen(rs.getString("imagen"));
                p.setId_categoria(rs.getInt("id_categoria"));
                recomendadas.add(p);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return recomendadas;
    }

    public List<Pelicula> obtenerNuevos() {
        throw new UnsupportedOperationException("Not supported yet."); // Generated from nbfs://nbhost/SystemFileSystem/Templates/Classes/Code/GeneratedMethodBody
    }

    public List<Pelicula> obtenerPopulares() {
        throw new UnsupportedOperationException("Not supported yet."); // Generated from nbfs://nbhost/SystemFileSystem/Templates/Classes/Code/GeneratedMethodBody
    }
}
