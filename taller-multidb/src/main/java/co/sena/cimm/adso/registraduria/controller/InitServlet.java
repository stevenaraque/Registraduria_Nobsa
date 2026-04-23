package co.sena.cimm.adso.registraduria.controller;

import co.sena.cimm.adso.registraduria.config.ConnectionFactory;
import java.io.IOException;
import java.io.InputStream;
import java.io.InputStreamReader;
import java.io.BufferedReader;
import java.sql.Connection;
import java.sql.SQLException;
import java.sql.Statement;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;

@WebServlet(name = "InitServlet", urlPatterns = {"/init"}, loadOnStartup = 1)
public class InitServlet extends HttpServlet {
    
    @Override
    public void init() throws ServletException {
        System.out.println("🚀 InitServlet ejecutándose...");
        
        try (Connection conn = ConnectionFactory.getConnection()) {
            String motor = ConnectionFactory.getCurrentEngine();
            
            // Verificar si ya existen tablas
            if (!tablasExisten(conn)) {
                System.out.println("📦 Tablas no encontradas. Creando esquema para: " + motor);
                
                if ("sqlite".equals(motor)) {
                    ejecutarScript(conn, "/sql/registraduria_sqlite.sql");
                } else if ("postgresql".equals(motor) || "supabase".equals(motor)) {
                    ejecutarScript(conn, "/sql/registraduria_postgresql.sql");
                }
                
                System.out.println("✅ Esquema creado exitosamente");
            } else {
                System.out.println("✅ Tablas ya existen. Saltando creación.");
            }
            
        } catch (Exception e) {
            System.err.println("❌ Error en InitServlet: " + e.getMessage());
            e.printStackTrace();
        }
    }
    
    private boolean tablasExisten(Connection conn) {
        try (Statement stmt = conn.createStatement()) {
            // Intentar hacer SELECT a una tabla clave
            stmt.executeQuery("SELECT 1 FROM ciudadanos LIMIT 1");
            return true;
        } catch (SQLException e) {
            return false; // La tabla no existe
        }
    }
    
    private void ejecutarScript(Connection conn, String resourcePath) throws Exception {
        StringBuilder sql = new StringBuilder();
        
        try (InputStream is = getClass().getResourceAsStream(resourcePath);
             BufferedReader reader = new BufferedReader(new InputStreamReader(is))) {
            
            if (is == null) {
                throw new RuntimeException("No se encontró el script: " + resourcePath);
            }
            
            String line;
            while ((line = reader.readLine()) != null) {
                line = line.trim();
                // Ignorar comentarios y líneas vacías
                if (!line.isEmpty() && !line.startsWith("--") && !line.startsWith("/*")) {
                    sql.append(line).append("\n");
                }
            }
        }
        
        // Ejecutar cada sentencia (separadas por ;)
        String[] sentencias = sql.toString().split(";");
        
        try (Statement stmt = conn.createStatement()) {
            for (String sentencia : sentencias) {
                sentencia = sentencia.trim();
                if (!sentencia.isEmpty()) {
                    stmt.execute(sentencia);
                    System.out.println("   ✓ Ejecutado: " + sentencia.substring(0, Math.min(50, sentencia.length())) + "...");
                }
            }
        }
    }
}