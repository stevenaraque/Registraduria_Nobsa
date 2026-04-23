package co.sena.cimm.adso.registraduria.config;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;
import java.util.Properties;

public class PostgreSQLConnection implements DatabaseConnection {
    
    private final String url;
    private final String user;
    private final String password;
    
    public PostgreSQLConnection(Properties props) {
        // Solo leer, NO validar aquí
        this.url = props.getProperty("postgresql.url");
        this.user = props.getProperty("postgresql.user");
        this.password = props.getProperty("postgresql.password");
        // Validación movida a getConnection() - lazy validation
    }
    
    @Override
    public Connection getConnection() throws SQLException {
        // ✅ Validar solo cuando realmente se va a conectar
        if (url == null || url.isEmpty()) {
            throw new SQLException("Falta postgresql.url en db.properties");
        }
        if (user == null || user.isEmpty()) {
            throw new SQLException("Falta postgresql.user en db.properties");
        }
        if (password == null) {  // password puede ser vacía pero no null
            throw new SQLException("Falta postgresql.password en db.properties");
        }
        
        return DriverManager.getConnection(url, user, password);
    }
    
    @Override
    public String getEngineName() {
        return "PostgreSQL Local";
    }
}