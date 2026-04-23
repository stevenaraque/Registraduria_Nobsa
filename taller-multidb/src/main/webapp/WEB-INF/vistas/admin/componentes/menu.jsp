<%@ page contentType="text/html; charset=UTF-8" language="java" %>

<%
    // Obtener la página actual para marcarla como activa
    String uri = request.getRequestURI();
    String paginaActual = "";
    
    if (uri.contains("ciudadanos")) {
        paginaActual = "ciudadanos";
    } else if (uri.contains("documentos")) {
        paginaActual = "documentos";
    } else if (uri.contains("zonas")) {
        paginaActual = "zonas";
    } else if (uri.contains("mesas")) {
        paginaActual = "mesas";
    } else if (uri.contains("index") || uri.endsWith("/admin/") || uri.endsWith("/admin")) {
        paginaActual = "index";
    }
%>

<!-- ========== SIDEBAR GOV.CO ========== -->
<aside class="gov-sidebar">
    <div class="gov-nav-title">Menú Principal</div>
    
    <a href="<%= request.getContextPath() %>/admin" class="gov-nav-item <%= "index".equals(paginaActual) ? "active" : "" %>">
        <i class="fas fa-tachometer-alt"></i> Panel Principal
    </a>
    
    <div class="gov-nav-divider"></div>
    <div class="gov-nav-title">Gestión</div>
    
    <a href="<%= request.getContextPath() %>/admin/ciudadanos" class="gov-nav-item <%= "ciudadanos".equals(paginaActual) ? "active" : "" %>">
        <i class="fas fa-users"></i> Ciudadanos
    </a>
    <a href="<%= request.getContextPath() %>/admin/documentos" class="gov-nav-item <%= "documentos".equals(paginaActual) ? "active" : "" %>">
        <i class="fas fa-file-alt"></i> Documentos
    </a>
    <a href="<%= request.getContextPath() %>/admin/zonas" class="gov-nav-item <%= "zonas".equals(paginaActual) ? "active" : "" %>">
        <i class="fas fa-map-marker-alt"></i> Zonas de Votación
    </a>
    <a href="<%= request.getContextPath() %>/admin/mesas" class="gov-nav-item <%= "mesas".equals(paginaActual) ? "active" : "" %>">
        <i class="fas fa-vote-yea"></i> Mesas de Votación
    </a>
    
    <div class="gov-nav-divider"></div>
    <div class="gov-nav-title">Sistema</div>
    
    <a href="<%= request.getContextPath() %>/consulta" class="gov-nav-item" target="_blank">
        <i class="fas fa-globe"></i> Ver Consulta Pública
    </a>
</aside>