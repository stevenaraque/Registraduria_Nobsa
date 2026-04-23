package co.sena.cimm.adso.registraduria.config;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;
import java.util.Properties;

public class SupabaseConnection implements DatabaseConnection {
    
    private final String url;
    private final String user;
    private final String password;
    
    public SupabaseConnection(Properties props) {
        // Solo leer, NO validar aquí
        String host = props.getProperty("supabase.host");
        this.user = props.getProperty("supabase.user");
        this.password = props.getProperty("supabase.password");
        
        // Construir URL si hay host
        if (host != null && !host.isEmpty()) {
            this.url = "jdbc:postgresql://" + host + ":5432/postgres?sslmode=require";
        } else {
            this.url = null;
        }
    }
    
    @Override
    public Connection getConnection() throws SQLException {
        // ✅ Validar solo al conectar
        if (url == null) {
            throw new SQLException("Falta supabase.host en db.properties");
        }
        if (user == null || user.isEmpty()) {
            throw new SQLException("Falta supabase.user en db.properties");
        }
        if (password == null) {
            throw new SQLException("Falta supabase.password en db.properties");
        }
        
        return DriverManager.getConnection(url, user, password);
    }
    
    @Override
    public String getEngineName() {
        return "Supabase (PostgreSQL)";
    }
}