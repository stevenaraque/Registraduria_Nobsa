package co.sena.cimm.adso.registraduria.controller;

import co.sena.cimm.adso.registraduria.dao.MesaVotacionDAO;
import co.sena.cimm.adso.registraduria.dao.MesaVotacionDAOImpl;
import co.sena.cimm.adso.registraduria.model.MesaVotacion;
import java.io.IOException;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet(name = "MesaAdminServlet", urlPatterns = {"/admin/mesas"})
public class MesaAdminServlet extends HttpServlet {
    
    private MesaVotacionDAO mesaDAO;
    
    @Override
    public void init() throws ServletException {
        super.init();
        mesaDAO = new MesaVotacionDAOImpl();
    }
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        String eliminarId = request.getParameter("eliminar");
        if (eliminarId != null) {
    try {
        int id = Integer.parseInt(eliminarId);
        
        // ✅ VALIDAR que no tenga ciudadanos asignados
        if (mesaDAO.tieneCiudadanosAsignados(id)) {
            request.getSession().setAttribute("error", 
                "No se puede eliminar: la mesa tiene ciudadanos asignados");
        } else {
            mesaDAO.eliminar(id);
            request.getSession().setAttribute("success", 
                "Mesa eliminada correctamente");
        }
        
    } catch (Exception e) {
        request.getSession().setAttribute("error", "Error: " + e.getMessage());
    }
    response.sendRedirect(request.getContextPath() + "/admin/mesas");
    return;
}
        
        try {
            List<MesaVotacion> mesas = mesaDAO.listarTodos();
            request.setAttribute("mesas", mesas);
            request.setAttribute("totalMesas", mesas.size());
            request.getRequestDispatcher("/WEB-INF/vistas/admin/mesas/listado.jsp")
                   .forward(request, response);
        } catch (Exception e) {
            request.setAttribute("error", "Error al cargar mesas: " + e.getMessage());
            request.getRequestDispatcher("/WEB-INF/vistas/admin/mesas/listado.jsp")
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
                MesaVotacion m = new MesaVotacion();
                m.setIdZona(Integer.parseInt(request.getParameter("idZona")));
                m.setNumeroMesa(Integer.parseInt(request.getParameter("numeroMesa")));
                m.setCapacidad(Integer.parseInt(request.getParameter("capacidad")));
                mesaDAO.insertar(m);
                request.getSession().setAttribute("success", "Mesa registrada exitosamente");
                
            } else if ("actualizar".equals(accion)) {
                MesaVotacion m = new MesaVotacion();
                m.setId(Integer.parseInt(request.getParameter("id")));
                m.setIdZona(Integer.parseInt(request.getParameter("idZona")));
                m.setNumeroMesa(Integer.parseInt(request.getParameter("numeroMesa")));
                m.setCapacidad(Integer.parseInt(request.getParameter("capacidad")));
                mesaDAO.actualizar(m);
                request.getSession().setAttribute("success", "Mesa actualizada exitosamente");
            }
        } catch (Exception e) {
            request.getSession().setAttribute("error", "Error: " + e.getMessage());
        }
        
        response.sendRedirect(request.getContextPath() + "/admin/mesas");
    }
}