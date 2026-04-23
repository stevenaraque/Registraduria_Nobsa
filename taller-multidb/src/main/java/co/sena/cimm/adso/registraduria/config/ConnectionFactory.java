package co.sena.cimm.adso.registraduria.config;

import java.io.File;
import java.io.FileInputStream;
import java.io.InputStream;
import java.sql.Connection;
import java.sql.SQLException;
import java.util.Properties;

public class ConnectionFactory {
    
    private static Properties PROPS = new Properties();
    private static volatile DatabaseConnection strategy;
    private static volatile String currentEngine;
    private static volatile String lastError;
    private static final Object LOCK = new Object();
    
    // Para auto-reload
    private static File externalConfigFile;
    private static long lastModifiedTime = 0;
    private static boolean useExternal = false;
    
    /**
     * Constructor privado para evitar instanciación.
     * La inicialización real ocurre en getConnection() la primera vez.
     */
    static {
        cargarDrivers();
        initExternalConfigPath();
        // NO cargamos configuración aquí - se carga bajo demanda
    }
    
    private static void initExternalConfigPath() {
        String configPath = System.getProperty("registraduria.config");
        
        if (configPath == null || configPath.isEmpty()) {
            configPath = System.getProperty("user.home") 
                + File.separator + "registraduria" 
                + File.separator + "db.properties";
        }
        
        externalConfigFile = new File(configPath);
    }
    
    private static void cargarDrivers() {
        try {
            Class.forName("org.postgresql.Driver");
            System.out.println("✅ Driver PostgreSQL cargado");
        } catch (ClassNotFoundException e) {
            System.err.println("⚠️ Driver PostgreSQL no encontrado");
        }
        
        try {
            Class.forName("org.sqlite.JDBC");
            System.out.println("✅ Driver SQLite cargado");
        } catch (ClassNotFoundException e) {
            System.err.println("⚠️ Driver SQLite no encontrado");
        }
    }
    
    /**
     * Carga la configuración desde el mejor origen disponible.
     */
    private static synchronized boolean loadConfiguration() {
        InputStream in = null;
        
        try {
            // PRIORIDAD 1: Archivo externo
            if (externalConfigFile != null && externalConfigFile.exists()) {
                in = new FileInputStream(externalConfigFile);
                lastModifiedTime = externalConfigFile.lastModified();
                useExternal = true;
                System.out.println("📁 Usando configuración EXTERNA: " + externalConfigFile.getAbsolutePath());
            } else {
                // PRIORIDAD 2: Classpath
                in = ConnectionFactory.class.getClassLoader().getResourceAsStream("db.properties");
                if (in == null) {
                    lastError = "No se encontró db.properties ni externo (" + 
                               (externalConfigFile != null ? externalConfigFile.getAbsolutePath() : "null") + 
                               ") ni en classpath";
                    System.err.println("❌ " + lastError);
                    return false;
                }
                useExternal = false;
                System.out.println("📦 Usando configuración INTERNA (classpath)");
            }
            
            PROPS.clear();
            PROPS.load(in);
            
            String newEngine = PROPS.getProperty("db.engine", "sqlite").trim().toLowerCase();
            
            // Solo recrear estrategia si cambió el motor
            if (strategy == null || !newEngine.equals(currentEngine)) {
                currentEngine = newEngine;
                strategy = createStrategy(currentEngine);
                System.out.println("🔄 Motor activo: " + getEngineName());
            }
            
            lastError = null;
            return true;
            
        } catch (Exception e) {
            lastError = "Error cargando db.properties: " + e.getMessage();
            System.err.println("❌ " + lastError);
            e.printStackTrace();
            return false;
        } finally {
            if (in != null) {
                try { in.close(); } catch (Exception ignored) {}
            }
        }
    }
    
    private static DatabaseConnection createStrategy(String engine) {
        switch (engine) {
            case "postgresql":
                return new PostgreSQLConnection(PROPS);
            case "supabase":
                return new SupabaseConnection(PROPS);
            case "sqlite":
                return new SQLiteConnection(PROPS);
            default:
                throw new IllegalArgumentException(
                    "Motor '" + engine + "' no soportado. Use: postgresql, supabase o sqlite"
                );
        }
    }
    
    /**
     * Obtiene conexión, inicializando si es necesario.
     */
    public static Connection getConnection() throws SQLException {
        // Primera vez o error previo: intentar inicializar
        if (strategy == null) {
            synchronized (LOCK) {
                if (strategy == null) {
                    if (!loadConfiguration()) {
                        throw new SQLException("No se pudo inicializar ConnectionFactory: " + lastError);
                    }
                }
            }
        }
        
        // Si usamos archivo externo, verificar cambios
        if (useExternal) {
            checkForChanges();
        }
        
        return strategy.getConnection();
    }
    
    private static void checkForChanges() {
        if (externalConfigFile != null && externalConfigFile.exists()) {
            long currentModified = externalConfigFile.lastModified();
            if (currentModified > lastModifiedTime) {
                System.out.println("📝 Cambio detectado en db.properties. Recargando...");
                synchronized (LOCK) {
                    loadConfiguration();
                }
            }
        }
    }
    
    /**
     * Recarga forzada (útil para debugging).
     */
    public static void reload() {
        synchronized (LOCK) {
            System.out.println("🔄 Recarga forzada...");
            strategy = null; // Forzar recreación
            loadConfiguration();
        }
    }
    
    public static String getCurrentEngine() {
        return currentEngine;
    }
    
    public static String getEngineName() {
        return strategy != null ? strategy.getEngineName() : "No inicializado";
    }
    
    public static boolean testConnection() {
        try (Connection conn = getConnection()) {
            return conn != null && !conn.isClosed();
        } catch (Exception e) {
            return false;
        }
    }
    
    public static String getLastError() {
        return lastError;
    }
}