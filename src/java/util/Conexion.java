package util;

import java.sql.Connection;
import java.sql.DriverManager;

public class Conexion {
    //mysql://root:RRPTwjkdJfhAEKycYBKsOSZUnIXnrasr@yamanote.proxy.rlwy.net:25633/railway
    private static final String URL = "jdbc:mysql://yamanote.proxy.rlwy.net:25633/railway";
    private static final String USER = "root";
    private static final String PASS = "RRPTwjkdJfhAEKycYBKsOSZUnIXnrasr";

    public static Connection getConexion() {
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            return DriverManager.getConnection(URL, USER, PASS);
        } catch (Exception e) {
            System.out.println("Error en la conexión: " + e.getMessage());
            return null;
        }
    }
}
