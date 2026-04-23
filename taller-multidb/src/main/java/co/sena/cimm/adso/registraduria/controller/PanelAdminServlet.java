package co.sena.cimm.adso.registraduria.controller;

import co.sena.cimm.adso.registraduria.dao.CiudadanoDAO;
import co.sena.cimm.adso.registraduria.dao.CiudadanoDAOImpl;
import co.sena.cimm.adso.registraduria.dao.DocumentoExpedidoDAO;
import co.sena.cimm.adso.registraduria.dao.DocumentoExpedidoDAOImpl;
import co.sena.cimm.adso.registraduria.dao.MesaVotacionDAO;
import co.sena.cimm.adso.registraduria.dao.MesaVotacionDAOImpl;
import co.sena.cimm.adso.registraduria.dao.ZonaVotacionDAO;
import co.sena.cimm.adso.registraduria.dao.ZonaVotacionDAOImpl;
import co.sena.cimm.adso.registraduria.model.Usuario;
import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet(name = "PanelAdminServlet", urlPatterns = {"/admin"})
public class PanelAdminServlet extends HttpServlet {
    
    private CiudadanoDAO ciudadanoDAO;
    private DocumentoExpedidoDAO documentoDAO;  // NUEVO
    private ZonaVotacionDAO zonaDAO;
    private MesaVotacionDAO mesaDAO;
    
    @Override
    public void init() throws ServletException {
        super.init();
        ciudadanoDAO = new CiudadanoDAOImpl();
        documentoDAO = new DocumentoExpedidoDAOImpl();  // NUEVO
        zonaDAO = new ZonaVotacionDAOImpl();
        mesaDAO = new MesaVotacionDAOImpl();
    }
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        HttpSession session = request.getSession(false);
        
        // Verificar sesión
        if (session == null || session.getAttribute("usuario") == null) {
            response.sendRedirect(request.getContextPath() + "/admin/login");
            return;
        }
        
        Usuario usuario = (Usuario) session.getAttribute("usuario");
        
        try {
            // Obtener estadísticas reales de TODAS las entidades
            int totalCiudadanos = ciudadanoDAO.listarTodos().size();  // o contarTotal() si lo tienes
            int totalDocumentos = documentoDAO.contarTotal();         // NUEVO
            int totalZonas = zonaDAO.listarTodos().size();            // o contarTotal()
            int totalMesas = mesaDAO.listarTodos().size();            // o contarTotal()
            
            request.setAttribute("nombreAdmin", usuario.getNombreCompleto());
            request.setAttribute("totalCiudadanos", totalCiudadanos);
            request.setAttribute("totalDocumentos", totalDocumentos);  // NUEVO
            request.setAttribute("totalZonas", totalZonas);
            request.setAttribute("totalMesas", totalMesas);
            
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("errorStats", "Error cargando estadísticas: " + e.getMessage());
            request.setAttribute("nombreAdmin", usuario.getNombreCompleto());
        }
        
        request.getRequestDispatcher("/WEB-INF/vistas/admin/index.jsp")
               .forward(request, response);
    }
}