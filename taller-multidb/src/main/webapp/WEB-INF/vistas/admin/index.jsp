<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%@ page import="co.sena.cimm.adso.registraduria.model.Usuario" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Registraduría Municipal de Nobsa — Panel Administrativo</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <link href="https://fonts.googleapis.com/css2?family=Nunito+Sans:wght@400;600;700;800&display=swap" rel="stylesheet">
    
    <style>
        /* ========== PALETA GOV.CO OFICIAL ========== */
        :root {
            --azul-institucional: #003366;
            --azul-oscuro: #002244;
            --azul-bandeja: #003893;
            --amarillo: #FFCD00;
            --rojo: #C8102E;
            --blanco: #FFFFFF;
            --gris-fondo: #F5F7FA;
            --gris-claro: #E8ECF0;
            --gris-medio: #9CA3AF;
            --gris-oscuro: #4B5563;
            --texto-principal: #1F2937;
            --sombra: 0 1px 3px rgba(0,0,0,0.08);
            --sombra-hover: 0 4px 12px rgba(0,0,0,0.12);
            --sombra-card: 0 2px 8px rgba(0,0,0,0.06);
            --radio: 8px;
        }

        * { margin: 0; padding: 0; box-sizing: border-box; }
        
        body { 
            font-family: 'Nunito Sans', 'Segoe UI', sans-serif; 
            background: var(--gris-fondo); 
            color: var(--texto-principal);
            line-height: 1.6;
        }

        /* ========== HEADER INSTITUCIONAL GOV.CO ========== */
        .gov-header {
            background: var(--blanco);
            border-bottom: 1px solid var(--gris-claro);
            position: sticky;
            top: 0;
            z-index: 100;
        }
        
        .gov-header-top {
            background: var(--azul-institucional);
            height: 4px;
            position: relative;
        }
        
        .gov-header-top::after {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            right: 0;
            height: 4px;
            background: linear-gradient(to right, var(--amarillo) 33%, var(--azul-bandeja) 33%, var(--azul-bandeja) 66%, var(--rojo) 66%);
        }

        .gov-header-content {
            max-width: 1400px;
            margin: 0 auto;
            padding: 12px 30px;
            display: flex;
            align-items: center;
            gap: 20px;
        }

        .gov-logo {
            display: flex;
            align-items: center;
            gap: 12px;
            text-decoration: none;
        }

        .gov-escudo {
            width: 42px;
            height: 42px;
            background: var(--azul-institucional);
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            color: var(--blanco);
            font-size: 20px;
            border: 2px solid var(--amarillo);
            transition: transform 0.3s;
        }

        .gov-logo:hover .gov-escudo {
            transform: scale(1.05);
        }

        .gov-brand {
            display: flex;
            flex-direction: column;
        }

        .gov-brand-title {
            font-size: 15px;
            font-weight: 800;
            color: var(--azul-institucional);
            letter-spacing: 0.3px;
            text-transform: uppercase;
        }

        .gov-brand-subtitle {
            font-size: 12px;
            color: var(--gris-medio);
            font-weight: 600;
        }

        .gov-header-actions {
            margin-left: auto;
            display: flex;
            align-items: center;
            gap: 15px;
        }

        .gov-user-info {
            display: flex;
            align-items: center;
            gap: 8px;
            font-size: 13px;
            color: var(--gris-oscuro);
            font-weight: 600;
        }

        .gov-user-info i {
            color: var(--azul-institucional);
            font-size: 16px;
        }

        .gov-btn-logout {
            background: transparent;
            color: var(--rojo);
            border: 1.5px solid var(--rojo);
            padding: 8px 18px;
            border-radius: 20px;
            font-size: 13px;
            font-weight: 700;
            cursor: pointer;
            text-decoration: none;
            transition: all 0.3s;
            display: inline-flex;
            align-items: center;
            gap: 6px;
        }

        .gov-btn-logout:hover {
            background: var(--rojo);
            color: var(--blanco);
        }

        /* ========== LAYOUT ========== */
        .gov-container {
            max-width: 1400px;
            margin: 0 auto;
            padding: 30px;
            display: grid;
            grid-template-columns: 260px 1fr;
            gap: 30px;
        }

        /* ========== SIDEBAR ========== */
        .gov-sidebar {
            background: var(--blanco);
            border-radius: var(--radio);
            box-shadow: var(--sombra);
            padding: 20px 0;
            height: fit-content;
            position: sticky;
            top: 90px;
        }

        .gov-nav-title {
            font-size: 11px;
            text-transform: uppercase;
            color: var(--gris-medio);
            letter-spacing: 1.5px;
            padding: 0 20px;
            margin-bottom: 15px;
            font-weight: 800;
        }

        .gov-nav-item {
            display: flex;
            align-items: center;
            gap: 12px;
            padding: 12px 20px;
            color: var(--gris-oscuro);
            text-decoration: none;
            font-size: 14px;
            font-weight: 600;
            border-left: 3px solid transparent;
            transition: all 0.25s ease;
            margin: 0 8px;
            border-radius: 0 6px 6px 0;
        }

        .gov-nav-item:hover, .gov-nav-item.active {
            background: #EEF2FF;
            border-left-color: var(--azul-institucional);
            color: var(--azul-institucional);
        }

        .gov-nav-item.active { 
            font-weight: 700; 
            background: #E0E7FF;
        }

        .gov-nav-item i { 
            width: 22px; 
            text-align: center; 
            font-size: 15px;
            color: var(--gris-medio);
        }

        .gov-nav-item:hover i, .gov-nav-item.active i { 
            color: var(--azul-institucional); 
        }

        .gov-nav-divider {
            height: 1px;
            background: var(--gris-claro);
            margin: 15px 20px;
        }

        /* ========== MAIN CONTENT ========== */
        .gov-main {
            display: flex;
            flex-direction: column;
            gap: 24px;
        }

        /* ========== WELCOME CARD ========== */
        .gov-welcome-card {
            background: var(--blanco);
            border-radius: var(--radio);
            padding: 40px;
            box-shadow: var(--sombra);
            border-top: 3px solid var(--azul-institucional);
            animation: fadeIn 0.5s ease;
        }

        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(20px); }
            to { opacity: 1; transform: translateY(0); }
        }

        .gov-welcome-header {
            display: flex;
            align-items: center;
            gap: 15px;
            margin-bottom: 15px;
        }

        .gov-welcome-header i {
            font-size: 32px;
            color: var(--azul-institucional);
        }

        .gov-welcome-header h2 {
            color: var(--azul-institucional);
            font-size: 26px;
            font-weight: 800;
        }

        .gov-welcome-text {
            color: var(--gris-oscuro);
            line-height: 1.7;
            font-size: 15px;
            max-width: 700px;
        }

        /* ========== STATS GRID ========== */
        .gov-stats-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(240px, 1fr));
            gap: 20px;
            margin-top: 10px;
        }

        .gov-stat-card {
            background: var(--blanco);
            padding: 28px;
            border-radius: var(--radio);
            box-shadow: var(--sombra-card);
            transition: all 0.3s;
            position: relative;
            overflow: hidden;
        }

        .gov-stat-card::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            right: 0;
            height: 4px;
        }

        .gov-stat-card:nth-child(1)::before { background: var(--azul-institucional); }
        .gov-stat-card:nth-child(2)::before { background: #2563EB; }
        .gov-stat-card:nth-child(3)::before { background: #059669; }
        .gov-stat-card:nth-child(4)::before { background: #D97706; }

        .gov-stat-card:hover {
            transform: translateY(-4px);
            box-shadow: var(--sombra-hover);
        }

        .gov-stat-icon {
            width: 48px;
            height: 48px;
            border-radius: 12px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 22px;
            margin-bottom: 16px;
        }

        .gov-stat-card:nth-child(1) .gov-stat-icon {
            background: #EEF2FF;
            color: var(--azul-institucional);
        }

        .gov-stat-card:nth-child(2) .gov-stat-icon {
            background: #EFF6FF;
            color: #2563EB;
        }

        .gov-stat-card:nth-child(3) .gov-stat-icon {
            background: #ECFDF5;
            color: #059669;
        }

        .gov-stat-card:nth-child(4) .gov-stat-icon {
            background: #FFFBEB;
            color: #D97706;
        }

        .gov-stat-number {
            font-size: 36px;
            font-weight: 800;
            color: var(--texto-principal);
            line-height: 1;
            margin-bottom: 8px;
        }

        .gov-stat-label {
            font-size: 13px;
            color: var(--gris-medio);
            text-transform: uppercase;
            letter-spacing: 0.8px;
            font-weight: 700;
        }

        /* ========== QUICK LINKS ========== */
        .gov-quick-links {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
            gap: 16px;
            margin-top: 10px;
        }

        .gov-quick-link {
            background: var(--blanco);
            border-radius: var(--radio);
            padding: 20px 24px;
            box-shadow: var(--sombra-card);
            text-decoration: none;
            color: var(--texto-principal);
            display: flex;
            align-items: center;
            gap: 14px;
            transition: all 0.3s;
            border: 2px solid transparent;
        }

        .gov-quick-link:hover {
            transform: translateY(-2px);
            box-shadow: var(--sombra-hover);
            border-color: var(--azul-institucional);
        }

        .gov-quick-link i {
            width: 40px;
            height: 40px;
            border-radius: 10px;
            background: var(--gris-fondo);
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 18px;
            color: var(--azul-institucional);
            transition: all 0.3s;
        }

        .gov-quick-link:hover i {
            background: var(--azul-institucional);
            color: var(--blanco);
        }

        .gov-quick-link-text {
            font-size: 14px;
            font-weight: 700;
        }

        .gov-quick-link-desc {
            font-size: 12px;
            color: var(--gris-medio);
            font-weight: 600;
        }

        /* ========== SECTION TITLE ========== */
        .gov-section-title {
            font-size: 14px;
            font-weight: 800;
            color: var(--gris-medio);
            text-transform: uppercase;
            letter-spacing: 1px;
            margin-bottom: -10px;
        }

        /* ========== RESPONSIVE ========== */
        @media (max-width: 1024px) {
            .gov-container {
                grid-template-columns: 1fr;
            }
            .gov-sidebar {
                display: none;
            }
        }

        @media (max-width: 768px) {
            .gov-welcome-card {
                padding: 24px;
            }
            .gov-welcome-header h2 {
                font-size: 20px;
            }
            .gov-stats-grid {
                grid-template-columns: 1fr;
            }
        }
    </style>
</head>
<body>
    <%
        String nombreAdmin = (String) request.getAttribute("nombreAdmin");
    %>

    <jsp:include page="componentes/header.jsp" />

    <div class="gov-container">
        <jsp:include page="componentes/menu.jsp" />

        <main class="gov-main">
            
            <!-- Welcome Card -->
            <div class="gov-welcome-card">
                <div class="gov-welcome-header">
                    <i class="fas fa-chart-line"></i>
                    <h2>Bienvenido, <%= nombreAdmin %></h2>
                </div>
                <p class="gov-welcome-text">
                    Desde este panel puede gestionar toda la información del sistema electoral: 
                    registrar ciudadanos, administrar zonas y mesas de votación, expedir documentos 
                    y asignar ciudadanos a sus respectivas mesas.
                </p>
            </div>

            <!-- Stats Section -->
            <div class="gov-section-title">Resumen del Sistema</div>
            <div class="gov-stats-grid">
                <div class="gov-stat-card">
                    <div class="gov-stat-icon"><i class="fas fa-users"></i></div>
                    <div class="gov-stat-number"><%= request.getAttribute("totalCiudadanos") != null ? request.getAttribute("totalCiudadanos") : "--" %></div>
                    <div class="gov-stat-label">Ciudadanos Registrados</div>
                </div>
                <div class="gov-stat-card">
                    <div class="gov-stat-icon"><i class="fas fa-file-alt"></i></div>
                    <div class="gov-stat-number"><%= request.getAttribute("totalDocumentos") != null ? request.getAttribute("totalDocumentos") : "--" %></div>
                    <div class="gov-stat-label">Documentos Expedidos</div>
                </div>
                <div class="gov-stat-card">
                    <div class="gov-stat-icon"><i class="fas fa-map-marker-alt"></i></div>
                    <div class="gov-stat-number"><%= request.getAttribute("totalZonas") != null ? request.getAttribute("totalZonas") : "--" %></div>
                    <div class="gov-stat-label">Zonas Activas</div>
                </div>
                <div class="gov-stat-card">
                    <div class="gov-stat-icon"><i class="fas fa-vote-yea"></i></div>
                    <div class="gov-stat-number"><%= request.getAttribute("totalMesas") != null ? request.getAttribute("totalMesas") : "--" %></div>
                    <div class="gov-stat-label">Mesas Configuradas</div>
                </div>
            </div>

            <!-- Quick Links Section -->
            <div class="gov-section-title">Accesos Rápidos</div>
            <div class="gov-quick-links">
                <a href="<%= request.getContextPath() %>/admin/ciudadanos" class="gov-quick-link">
                    <i class="fas fa-users"></i>
                    <div>
                        <div class="gov-quick-link-text">Gestionar Ciudadanos</div>
                        <div class="gov-quick-link-desc">Registrar y editar ciudadanos</div>
                    </div>
                </a>
                <a href="<%= request.getContextPath() %>/admin/documentos" class="gov-quick-link">
                    <i class="fas fa-file-alt"></i>
                    <div>
                        <div class="gov-quick-link-text">Expedir Documentos</div>
                        <div class="gov-quick-link-desc">Cédulas y tarjetas</div>
                    </div>
                </a>
                <a href="<%= request.getContextPath() %>/admin/zonas" class="gov-quick-link">
                    <i class="fas fa-map-marker-alt"></i>
                    <div>
                        <div class="gov-quick-link-text">Administrar Zonas</div>
                        <div class="gov-quick-link-desc">Puestos de votación</div>
                    </div>
                </a>
                <a href="<%= request.getContextPath() %>/admin/mesas" class="gov-quick-link">
                    <i class="fas fa-vote-yea"></i>
                    <div>
                        <div class="gov-quick-link-text">Configurar Mesas</div>
                        <div class="gov-quick-link-desc">Capacidad y asignación</div>
                    </div>
                </a>
            </div>

        </main>
    </div>
</body>
</html>