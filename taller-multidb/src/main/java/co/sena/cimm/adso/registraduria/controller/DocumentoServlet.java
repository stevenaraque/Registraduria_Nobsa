package co.sena.cimm.adso.registraduria.controller;

import co.sena.cimm.adso.registraduria.dao.CiudadanoDAO;
import co.sena.cimm.adso.registraduria.dao.CiudadanoDAOImpl;
import co.sena.cimm.adso.registraduria.dao.DocumentoExpedidoDAO;
import co.sena.cimm.adso.registraduria.dao.DocumentoExpedidoDAOImpl;
import co.sena.cimm.adso.registraduria.model.Ciudadano;
import co.sena.cimm.adso.registraduria.model.DocumentoExpedido;
import java.io.IOException;
import java.time.LocalDate;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet(name = "DocumentoServlet", urlPatterns = {"/admin/documentos"})
public class DocumentoServlet extends HttpServlet {
    
    private DocumentoExpedidoDAO documentoDAO;
    private CiudadanoDAO ciudadanoDAO;
    
    @Override
    public void init() throws ServletException {
        super.init();
        documentoDAO = new DocumentoExpedidoDAOImpl();
        ciudadanoDAO = new CiudadanoDAOImpl();
    }
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        try {
            // Verificar si es cambio de estado
            String accion = request.getParameter("accion");
            if ("cambiarEstado".equals(accion)) {
                int idDoc = Integer.parseInt(request.getParameter("id"));
                String nuevoEstado = request.getParameter("estado");
                documentoDAO.cambiarEstado(idDoc, nuevoEstado);
                request.getSession().setAttribute("success", "Estado actualizado a: " + nuevoEstado);
                response.sendRedirect(request.getContextPath() + "/admin/documentos");
                return;
            }
            
            // Verificar si es listado por ciudadano específico
            String idCiudadanoParam = request.getParameter("ciudadano");
            
            List<DocumentoExpedido> documentos;
            Ciudadano ciudadanoSeleccionado = null;
            
            if (idCiudadanoParam != null && !idCiudadanoParam.isEmpty()) {
                int idCiudadano = Integer.parseInt(idCiudadanoParam);
                documentos = documentoDAO.listarPorCiudadano(idCiudadano);
                ciudadanoSeleccionado = ciudadanoDAO.buscarPorId(idCiudadano);
            } else {
                // Listado global con JOIN (muestra nombre del ciudadano)
                documentos = documentoDAO.listarTodosConNombreCiudadano();
            }
            
            // Lista de ciudadanos para el dropdown de "nuevo documento"
            List<Ciudadano> ciudadanos = ciudadanoDAO.listarTodos();
            
            request.setAttribute("documentos", documentos);
            request.setAttribute("ciudadanos", ciudadanos);
            request.setAttribute("ciudadanoSeleccionado", ciudadanoSeleccionado);
            request.setAttribute("totalDocumentos", documentos.size());
            
            request.getRequestDispatcher("/WEB-INF/vistas/admin/documentos/listado.jsp")
                   .forward(request, response);
                   
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "Error: " + e.getMessage());
            request.getRequestDispatcher("/WEB-INF/vistas/admin/documentos/listado.jsp")
                   .forward(request, response);
        }
    }
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        request.setCharacterEncoding("UTF-8");
        
        try {
            String accion = request.getParameter("accion");
            
            if ("guardar".equals(accion)) {
                DocumentoExpedido d = new DocumentoExpedido();
                d.setIdCiudadano(Integer.parseInt(request.getParameter("idCiudadano")));
                d.setTipoDocumento(request.getParameter("tipoDocumento"));
                d.setNumeroSerie(request.getParameter("numeroSerie"));
                d.setFechaExpedicion(LocalDate.parse(request.getParameter("fechaExpedicion")));
                
                String fechaVenc = request.getParameter("fechaVencimiento");
                if (fechaVenc != null && !fechaVenc.isEmpty()) {
                    d.setFechaVencimiento(LocalDate.parse(fechaVenc));
                }
                
                d.setEstado(request.getParameter("estado"));
                d.setObservaciones(request.getParameter("observaciones"));
                
                documentoDAO.insertar(d);
                request.getSession().setAttribute("success", "Documento expedido exitosamente");
            }
            
        } catch (Exception e) {
            request.getSession().setAttribute("error", "Error al guardar: " + e.getMessage());
        }
        
        // PRG Pattern
        response.sendRedirect(request.getContextPath() + "/admin/documentos");
    }
}