<%@ page contentType="text/html; charset=UTF-8" language="java" %>

<!-- ========== HEADER INSTITUCIONAL GOV.CO ========== -->
<header class="gov-header">
    <!-- Línea tricolor de la bandera colombiana -->
    <div class="gov-header-top"></div>
    
    <div class="gov-header-content">
        <!-- Logo / Escudo institucional -->
        <a href="<%= request.getContextPath() %>/admin" class="gov-logo">
            <div class="gov-escudo">
                <i class="fas fa-landmark"></i>
            </div>
            <div class="gov-brand">
                <span class="gov-brand-title">Registraduría Municipal de Nobsa</span>
                <span class="gov-brand-subtitle">Sistema Administrativo — Gobierno de Colombia</span>
            </div>
        </a>
        
        <!-- Acciones del usuario -->
        <div class="gov-header-actions">
            <div class="gov-user-info">
                <i class="fas fa-user-shield"></i>
                <span>Administrador del Sistema</span>
            </div>
            <a href="<%= request.getContextPath() %>/logout" class="gov-btn-logout">
                <i class="fas fa-sign-out-alt"></i> Cerrar Sesión
            </a>
        </div>
    </div>
</header>