package co.sena.cimm.adso.registraduria.controller;

import co.sena.cimm.adso.registraduria.dao.AuthDAO;
import co.sena.cimm.adso.registraduria.model.Usuario;
import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet(name = "LoginServlet", urlPatterns = {"/admin/login"})
public class LoginServlet extends HttpServlet {
    
    private AuthDAO authDAO;
    
    @Override
    public void init() throws ServletException {
        super.init();
        authDAO = new AuthDAO();
    }
    
    /**
     * GET: Muestra el formulario de login
     */
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        // Si ya está logueado, redirige al panel
        HttpSession session = request.getSession(false);
        if (session != null && session.getAttribute("usuario") != null) {
            response.sendRedirect(request.getContextPath() + "/admin");
            return;
        }
        
        request.getRequestDispatcher("/WEB-INF/vistas/admin/login.jsp")
               .forward(request, response);
    }
    
    /**
     * POST: Procesa el login
     */
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        request.setCharacterEncoding("UTF-8");
        
        String username = request.getParameter("username");
        String password = request.getParameter("password");
        
        // Validar campos vacíos
        if (username == null || username.trim().isEmpty() || 
            password == null || password.trim().isEmpty()) {
            request.setAttribute("error", "Ingrese usuario y contraseña");
            request.getRequestDispatcher("/WEB-INF/vistas/admin/login.jsp")
                   .forward(request, response);
            return;
        }
        
        // Autenticar
        Usuario usuario = authDAO.autenticar(username.trim(), password);
        
        if (usuario != null && usuario.esAdmin()) {
            // Login exitoso - crear sesión
            HttpSession session = request.getSession();
            session.setAttribute("usuario", usuario);
            session.setMaxInactiveInterval(30 * 60); // 30 minutos
            
            // Redirigir al panel admin
            response.sendRedirect(request.getContextPath() + "/admin");
            
        } else {
            // Login fallido
            request.setAttribute("error", "Usuario o contraseña incorrectos");
            request.getRequestDispatcher("/WEB-INF/vistas/admin/login.jsp")
                   .forward(request, response);
        }
    }
}