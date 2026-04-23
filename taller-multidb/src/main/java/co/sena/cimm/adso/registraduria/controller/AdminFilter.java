package co.sena.cimm.adso.registraduria.filter;

import co.sena.cimm.adso.registraduria.model.Usuario;
import java.io.IOException;
import javax.servlet.Filter;
import javax.servlet.FilterChain;
import javax.servlet.FilterConfig;
import javax.servlet.ServletException;
import javax.servlet.ServletRequest;
import javax.servlet.ServletResponse;
import javax.servlet.annotation.WebFilter;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebFilter(filterName = "AdminFilter", urlPatterns = {"/admin/*"})
public class AdminFilter implements Filter {
    
    @Override
    public void init(FilterConfig filterConfig) throws ServletException {
        // Inicialización si es necesaria
    }
    
    @Override
    public void doFilter(ServletRequest request, ServletResponse response, 
                        FilterChain chain) throws IOException, ServletException {
        
        HttpServletRequest httpRequest = (HttpServletRequest) request;
        HttpServletResponse httpResponse = (HttpServletResponse) response;
        
        String path = httpRequest.getRequestURI();
        
        // Permitir acceso al login y logout sin autenticación
        if (path.endsWith("/admin/login") || path.endsWith("/admin/logout")) {
            chain.doFilter(request, response);
            return;
        }
        
        // Verificar sesión
        HttpSession session = httpRequest.getSession(false);
        
        if (session == null || session.getAttribute("usuario") == null) {
            // No hay sesión, redirigir a login
            httpResponse.sendRedirect(httpRequest.getContextPath() + "/admin/login");
            return;
        }
        
        // Verificar que sea admin
        Usuario usuario = (Usuario) session.getAttribute("usuario");
        if (!usuario.esAdmin()) {
            // No es admin, redirigir a consulta pública
            httpResponse.sendRedirect(httpRequest.getContextPath() + "/consulta");
            return;
        }
        
        // Todo OK, continuar
        chain.doFilter(request, response);
    }
    
    @Override
    public void destroy() {
        // Limpieza si es necesaria
    }
}