package co.sena.cimm.adso.registraduria.controller;

import co.sena.cimm.adso.registraduria.dao.ZonaVotacionDAO;
import co.sena.cimm.adso.registraduria.dao.ZonaVotacionDAOImpl;
import co.sena.cimm.adso.registraduria.model.ZonaVotacion;
import java.io.IOException;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet(name = "ZonaAdminServlet", urlPatterns = {"/admin/zonas"})
public class ZonaAdminServlet extends HttpServlet {
    
    private ZonaVotacionDAO zonaDAO;
    
    @Override
    public void init() throws ServletException {
        super.init();
        zonaDAO = new ZonaVotacionDAOImpl();
    }
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        String eliminarId = request.getParameter("eliminar");
       if (eliminarId != null) {
    try {
        int id = Integer.parseInt(eliminarId);
        
        // ✅ VALIDAR que no tenga mesas asignadas
        if (zonaDAO.tieneMesasAsignadas(id)) {
            request.getSession().setAttribute("error", 
                "No se puede eliminar: la zona tiene mesas de votación asignadas");
        } else {
            zonaDAO.eliminar(id);
            request.getSession().setAttribute("success", 
                "Zona eliminada correctamente");
        }
        
    } catch (Exception e) {
        request.getSession().setAttribute("error", "Error: " + e.getMessage());
    }
    response.sendRedirect(request.getContextPath() + "/admin/zonas");
    return;
}
        
        try {
            List<ZonaVotacion> zonas = zonaDAO.listarTodos();
            request.setAttribute("zonas", zonas);
            request.setAttribute("totalZonas", zonas.size());
            request.getRequestDispatcher("/WEB-INF/vistas/admin/zonas/listado.jsp")
                   .forward(request, response);
        } catch (Exception e) {
            request.setAttribute("error", "Error al cargar zonas: " + e.getMessage());
            request.getRequestDispatcher("/WEB-INF/vistas/admin/zonas/listado.jsp")
                   .forward(request, response);
        }
    }
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        request.setCharacterEncoding("UTF-8");
        String accion = request.getParameter("accion");
        
        try {
            if ("guardar".equals(accion)) {
                ZonaVotacion z = new ZonaVotacion();
                z.setIdCiudad(Integer.parseInt(request.getParameter("idCiudad")));
                z.setNombreZona(request.getParameter("nombreZona"));
                z.setPuestoVotacion(request.getParameter("puestoVotacion"));
                z.setDireccion(request.getParameter("direccion"));
                zonaDAO.insertar(z);
                request.getSession().setAttribute("success", "Zona registrada exitosamente");
                
            } else if ("actualizar".equals(accion)) {
                ZonaVotacion z = new ZonaVotacion();
                z.setId(Integer.parseInt(request.getParameter("id")));
                z.setIdCiudad(Integer.parseInt(request.getParameter("idCiudad")));
                z.setNombreZona(request.getParameter("nombreZona"));
                z.setPuestoVotacion(request.getParameter("puestoVotacion"));
                z.setDireccion(request.getParameter("direccion"));
                zonaDAO.actualizar(z);
                request.getSession().setAttribute("success", "Zona actualizada exitosamente");
            }
        } catch (Exception e) {
            request.getSession().setAttribute("error", "Error: " + e.getMessage());
        }
        
        response.sendRedirect(request.getContextPath() + "/admin/zonas");
    }
}