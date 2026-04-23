package co.sena.cimm.adso.registraduria.controller;

import co.sena.cimm.adso.registraduria.dao.CiudadanoDAO;
import co.sena.cimm.adso.registraduria.dao.CiudadanoDAOImpl;
import co.sena.cimm.adso.registraduria.dao.MesaVotacionDAO;
import co.sena.cimm.adso.registraduria.dao.MesaVotacionDAOImpl;
import co.sena.cimm.adso.registraduria.model.Ciudadano;
import co.sena.cimm.adso.registraduria.model.MesaVotacion;
import java.io.IOException;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet(name = "CiudadanoAdminServlet", urlPatterns = {"/admin/ciudadanos"})
public class CiudadanoAdminServlet extends HttpServlet {
    
    private CiudadanoDAO ciudadanoDAO;
    private MesaVotacionDAO mesaDAO;
    
    @Override
    public void init() throws ServletException {
        super.init();
        ciudadanoDAO = new CiudadanoDAOImpl();
        mesaDAO = new MesaVotacionDAOImpl();
    }
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        String eliminarId = request.getParameter("eliminar");
        if (eliminarId != null) {
            try {
                int id = Integer.parseInt(eliminarId);
                
                // ✅ VALIDACIÓN DE INTEGRIDAD REFERENCIAL
                if (ciudadanoDAO.tieneDocumentos(id)) {
                    request.getSession().setAttribute("error", 
                        "No se puede eliminar: el ciudadano tiene documentos expedidos asociados");
                } else {
                    ciudadanoDAO.eliminar(id);
                    request.getSession().setAttribute("success", 
                        "Ciudadano eliminado correctamente");
                }
                
            } catch (Exception e) {
                request.getSession().setAttribute("error", 
                    "Error al eliminar: " + e.getMessage());
            }
            response.sendRedirect(request.getContextPath() + "/admin/ciudadanos");
            return;
        }
        
        // ... resto igual que tenías
        try {
            String busqueda = request.getParameter("buscar");
            List<Ciudadano> ciudadanos;
            
            if (busqueda != null && !busqueda.trim().isEmpty()) {
                ciudadanos = ciudadanoDAO.buscarPorNombre(busqueda.trim());
            } else {
                ciudadanos = ciudadanoDAO.listarTodos();
            }
            
            List<MesaVotacion> mesas = mesaDAO.listarTodos();
            
            request.setAttribute("ciudadanos", ciudadanos);
            request.setAttribute("mesas", mesas);
            request.setAttribute("totalCiudadanos", ciudadanos.size());
            
            if (busqueda != null) {
                request.setAttribute("busqueda", busqueda);
            }
            
            request.getRequestDispatcher("/WEB-INF/vistas/admin/ciudadanos/listado.jsp")
                   .forward(request, response);
                   
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "Error al cargar ciudadanos: " + e.getMessage());
            request.getRequestDispatcher("/WEB-INF/vistas/admin/ciudadanos/listado.jsp")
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
                Ciudadano c = new Ciudadano();
                c.setNumeroDocumento(request.getParameter("documento"));
                c.setNombres(request.getParameter("nombres"));
                c.setApellidos(request.getParameter("apellidos"));
                c.setFechaNacimiento(java.time.LocalDate.parse(request.getParameter("fechaNacimiento")));
                c.setVeredaBarrio(request.getParameter("veredaBarrio"));
                c.setTelefono(request.getParameter("telefono"));
                c.setCorreo(request.getParameter("correo"));
                
                String idMesa = request.getParameter("idMesa");
                if (idMesa != null && !idMesa.isEmpty()) {
                    c.setIdMesa(Integer.parseInt(idMesa));
                }
                
                ciudadanoDAO.insertar(c);
                request.getSession().setAttribute("success", "Ciudadano registrado exitosamente");
                
            } else if ("actualizar".equals(accion)) {
                Ciudadano c = new Ciudadano();
                c.setId(Integer.parseInt(request.getParameter("id")));
                c.setNombres(request.getParameter("nombres"));
                c.setApellidos(request.getParameter("apellidos"));
                c.setFechaNacimiento(java.time.LocalDate.parse(request.getParameter("fechaNacimiento")));
                c.setVeredaBarrio(request.getParameter("veredaBarrio"));
                c.setTelefono(request.getParameter("telefono"));
                c.setCorreo(request.getParameter("correo"));
                
                String idMesa = request.getParameter("idMesa");
                if (idMesa != null && !idMesa.isEmpty()) {
                    c.setIdMesa(Integer.parseInt(idMesa));
                } else {
                    c.setIdMesa(null);
                }
                
                ciudadanoDAO.actualizar(c);
                request.getSession().setAttribute("success", "Ciudadano actualizado exitosamente");
            }
            
        } catch (Exception e) {
            request.getSession().setAttribute("error", "Error: " + e.getMessage());
        }
        
        response.sendRedirect(request.getContextPath() + "/admin/ciudadanos");
    }
}