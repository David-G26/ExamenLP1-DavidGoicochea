package dao;

import model.Categoria;
import util.Conexion;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

public class CategoriaDAO {

    public List<Categoria> listar() {
        List<Categoria> lista = new ArrayList<>();
        String sql = "SELECT id, nombre FROM categorias ORDER BY id";

        try (Connection con = Conexion.getConexion();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                Categoria c = new Categoria();
                c.setId(rs.getInt("id"));
                c.setNombre(rs.getString("nombre"));
                lista.add(c);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return lista;
    }

    public boolean insertar(Categoria c) {
        String sql;
        if (c.getId() > 0) {
            sql = "INSERT INTO categorias(id, nombre) VALUES(?, ?)";
        } else {
            sql = "INSERT INTO categorias(nombre) VALUES(?)"; // auto increment
        }

        try (Connection con = Conexion.getConexion();
             PreparedStatement ps = con.prepareStatement(sql)) {

            if (c.getId() > 0) {
                ps.setInt(1, c.getId());
                ps.setString(2, c.getNombre());
            } else {
                ps.setString(1, c.getNombre());
            }

            int filas = ps.executeUpdate();
            return filas > 0;

        } catch (Exception e) {
            e.printStackTrace();
        }

        return false;
    }
}
