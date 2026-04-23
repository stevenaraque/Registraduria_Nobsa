package co.sena.cimm.adso.registraduria.config;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;
import java.util.Properties;
import java.io.File;

public class SQLiteConnection implements DatabaseConnection {
    
    private final String url;
    private final String dbPath;
    
    public SQLiteConnection(Properties props) {
        // Ruta configurable en db.properties, o por defecto en user.home (siempre accesible)
        String configPath = props.getProperty("sqlite.dbpath");
        
        if (configPath != null && !configPath.isEmpty()) {
            this.dbPath = configPath;
        } else {
            // Ruta por defecto: carpeta del usuario + nombre fijo
            // Así no depende de dónde arranque Tomcat
            this.dbPath = System.getProperty("user.home") + File.separator + "registraduria_nobsa.db";
        }
        
        this.url = "jdbc:sqlite:" + dbPath;
        
        // Crear carpeta si no existe
        File dbFile = new File(dbPath);
        File parentDir = dbFile.getParentFile();
        if (parentDir != null && !parentDir.exists()) {
            parentDir.mkdirs();
        }
        
        System.out.println("📁 SQLite usará: " + dbFile.getAbsolutePath());
    }
    
    @Override
    public Connection getConnection() throws SQLException {
        return DriverManager.getConnection(url);
    }
    
    @Override
    public String getEngineName() {
        return "SQLite (" + dbPath + ")";
    }
    
    public boolean databaseExists() {
        return new File(dbPath).exists();
    }
}