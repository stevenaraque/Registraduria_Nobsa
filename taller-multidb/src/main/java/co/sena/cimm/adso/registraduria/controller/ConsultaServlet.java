package co.sena.cimm.adso.registraduria.controller;

import co.sena.cimm.adso.registraduria.config.ConnectionFactory;
import co.sena.cimm.adso.registraduria.dao.ConsultaMesaDAO;
import co.sena.cimm.adso.registraduria.dao.ConsultaMesaDAOImpl;
import co.sena.cimm.adso.registraduria.util.RecaptchaValidator;
import java.io.IOException;
import java.util.Properties;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet(name = "ConsultaServlet", urlPatterns = {"/consulta"})
public class ConsultaServlet extends HttpServlet {
    
    private ConsultaMesaDAO consultaDAO;
    private RecaptchaValidator recaptchaValidator;
    private String recaptchaSiteKey;  // <-- FALTABA ESTA LÍNEA
    
    @Override
    public void init() throws ServletException {
        super.init();
        consultaDAO = new ConsultaMesaDAOImpl();
        
        // Cargar configuración de reCAPTCHA
        try {
            Properties props = new Properties();
            props.load(ConnectionFactory.class.getClassLoader()
                    .getResourceAsStream("db.properties"));
            
            recaptchaValidator = new RecaptchaValidator(props);
            recaptchaSiteKey = props.getProperty("recaptcha.site.key");  // <-- FALTABA ESTO
            
        } catch (Exception e) {
            throw new ServletException("Error cargando reCAPTCHA: " + e.getMessage(), e);
        }
    }
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        // Pasar la clave al JSP
        request.setAttribute("recaptchaSiteKey", recaptchaSiteKey);
        
        request.getRequestDispatcher("/WEB-INF/vistas/publico/consulta.jsp")
               .forward(request, response);
    }
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        request.setCharacterEncoding("UTF-8");
        
        String cedula = request.getParameter("cedula");
        String recaptchaResponse = request.getParameter("g-recaptcha-response");
        
        // Validar campos vacíos
        if (cedula == null || cedula.trim().isEmpty()) {
            request.setAttribute("error", "Ingrese su número de cédula");
            request.setAttribute("recaptchaSiteKey", recaptchaSiteKey);
            request.getRequestDispatcher("/WEB-INF/vistas/publico/consulta.jsp")
                   .forward(request, response);
            return;
        }
        
        // Validar reCAPTCHA
        if (!recaptchaValidator.validar(recaptchaResponse)) {
            request.setAttribute("error", "Por favor complete el desafío de seguridad (reCAPTCHA)");
            request.setAttribute("recaptchaSiteKey", recaptchaSiteKey);
            request.getRequestDispatcher("/WEB-INF/vistas/publico/consulta.jsp")
                   .forward(request, response);
            return;
        }
        
        // Consultar en BD
        try {
            var resultado = consultaDAO.buscarPorDocumento(cedula.trim());
            
            if (resultado.isPresent()) {
                var info = resultado.get();
                
                if (info.tieneMesaAsignada()) {
                    request.setAttribute("info", info);
                    request.getRequestDispatcher("/WEB-INF/vistas/publico/resultado.jsp")
                           .forward(request, response);
                } else {
                    request.setAttribute("mensaje", 
                        "Ciudadano encontrado, pero no tiene mesa de votación asignada.");
                    request.setAttribute("recaptchaSiteKey", recaptchaSiteKey);
                    request.getRequestDispatcher("/WEB-INF/vistas/publico/consulta.jsp")
                           .forward(request, response);
                }
            } else {
                request.setAttribute("error", 
                    "El número de documento " + cedula + " no se encuentra registrado.");
                request.setAttribute("recaptchaSiteKey", recaptchaSiteKey);
                request.getRequestDispatcher("/WEB-INF/vistas/publico/consulta.jsp")
                       .forward(request, response);
            }
            
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "Error al consultar: " + e.getMessage());
            request.setAttribute("recaptchaSiteKey", recaptchaSiteKey);
            request.getRequestDispatcher("/WEB-INF/vistas/publico/consulta.jsp")
                   .forward(request, response);
        }
    }
}