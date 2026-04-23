package co.sena.cimm.adso.registraduria.controller;

import co.sena.cimm.adso.registraduria.config.ConnectionFactory;
import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet(name = "TestConexionServlet", urlPatterns = {"/test-conexion"})
public class TestConexionServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        response.setContentType("text/html;charset=UTF-8");
        PrintWriter out = response.getWriter();
        
        out.println("<!DOCTYPE html>");
        out.println("<html>");
        out.println("<head>");
        out.println("<title>Test de Conexión</title>");
        out.println("<style>");
        out.println("body { font-family: Arial, sans-serif; padding: 40px; background: #f5f5f5; }");
        out.println(".box { background: white; padding: 30px; border-radius: 8px; max-width: 600px; margin: 0 auto; box-shadow: 0 2px 10px rgba(0,0,0,0.1); }");
        out.println(".success { color: #2e7d32; background: #e8f5e9; padding: 15px; border-radius: 4px; border-left: 4px solid #2e7d32; }");
        out.println(".error { color: #c33; background: #fee; padding: 15px; border-radius: 4px; border-left: 4px solid #c33; }");
        out.println("h1 { color: #003366; }");
        out.println("</style>");
        out.println("</head>");
        out.println("<body>");
        out.println("<div class='box'>");
        out.println("<h1>Test de Conexión a Base de Datos</h1>");
        out.println("<hr>");
        
        try {
            // Intentar obtener conexión
            Connection conn = ConnectionFactory.getConnection();
            String motor = ConnectionFactory.getCurrentEngine();
            String motorInfo = ConnectionFactory.getEngineName();
            
            out.println("<div class='success'>");
            out.println("<h3>✅ Conexión Exitosa</h3>");
            out.println("<p><strong>Motor configurado:</strong> " + motor + "</p>");
            out.println("<p><strong>Info:</strong> " + motorInfo + "</p>");
            out.println("<p><strong>Estado:</strong> Conectado correctamente</p>");
            out.println("</div>");
            
            // Cerrar conexión
            conn.close();
            
        } catch (Exception e) {
            out.println("<div class='error'>");
            out.println("<h3>❌ Error de Conexión</h3>");
            out.println("<p><strong>Tipo:</strong> " + e.getClass().getSimpleName() + "</p>");
            out.println("<p><strong>Mensaje:</strong> " + e.getMessage() + "</p>");
            out.println("<hr>");
            out.println("<p><strong>Posibles causas:</strong></p>");
            out.println("<ul>");
            out.println("<li>PostgreSQL no está corriendo</li>");
            out.println("<li>Contraseña incorrecta en db.properties</li>");
            out.println("<li>No existe la base de datos 'registraduria_nobsa'</li>");
            out.println("<li>El archivo db.properties no está en src/main/resources</li>");
            out.println("</ul>");
            out.println("</div>");
            
            // Stack trace (opcional, para debug)
            out.println("<details style='margin-top: 20px;'>");
            out.println("<summary>Ver detalles técnicos (stack trace)</summary>");
            out.println("<pre style='background: #f5f5f5; padding: 10px; overflow: auto;'>");
            e.printStackTrace(out);
            out.println("</pre>");
            out.println("</details>");
        }
        
        out.println("<hr style='margin-top: 30px;'>");
        out.println("<p><a href='consulta' style='color: #003366;'>← Volver a la consulta</a></p>");
        out.println("</div>");
        out.println("</body>");
        out.println("</html>");
    }
}