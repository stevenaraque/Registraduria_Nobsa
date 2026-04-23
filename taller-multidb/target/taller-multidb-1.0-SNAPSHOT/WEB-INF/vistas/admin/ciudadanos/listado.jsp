<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%@ page import="java.util.List" %>
<%@ page import="co.sena.cimm.adso.registraduria.model.Ciudadano" %>
<%@ page import="co.sena.cimm.adso.registraduria.model.MesaVotacion" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Registraduría Municipal de Nobsa — Gestión de Ciudadanos</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <link href="https://fonts.googleapis.com/css2?family=Nunito+Sans:wght@400;600;700;800&display=swap" rel="stylesheet">
    <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>
    
    <!-- DataTables -->
    <link rel="stylesheet" href="https://cdn.datatables.net/1.13.6/css/jquery.dataTables.min.css">
    <script src="https://code.jquery.com/jquery-3.7.1.min.js"></script>
    <script src="https://cdn.datatables.net/1.13.6/js/jquery.dataTables.min.js"></script>
    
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

        /* ========== PAGE HEADER CARD ========== */
        .gov-page-header {
            background: var(--blanco);
            border-radius: var(--radio);
            padding: 24px 30px;
            box-shadow: var(--sombra);
            display: flex;
            justify-content: space-between;
            align-items: center;
            border-top: 3px solid var(--azul-institucional);
        }

        .gov-page-title {
            display: flex;
            align-items: center;
            gap: 12px;
        }

        .gov-page-title h1 {
            font-size: 22px;
            font-weight: 800;
            color: var(--azul-institucional);
        }

        .gov-page-title i {
            font-size: 24px;
            color: var(--azul-institucional);
        }

        .gov-btn-primary {
            background: var(--azul-institucional);
            color: var(--blanco);
            border: none;
            padding: 12px 24px;
            border-radius: 25px;
            font-size: 14px;
            font-weight: 700;
            cursor: pointer;
            text-decoration: none;
            display: inline-flex;
            align-items: center;
            gap: 8px;
            transition: all 0.3s;
            box-shadow: 0 2px 8px rgba(0,51,102,0.25);
        }

        .gov-btn-primary:hover {
            background: var(--azul-oscuro);
            transform: translateY(-2px);
            box-shadow: 0 4px 16px rgba(0,51,102,0.35);
        }

        /* ========== SEARCH CARD ========== */
        .gov-search-card {
            background: var(--blanco);
            border-radius: var(--radio);
            padding: 20px 30px;
            box-shadow: var(--sombra);
            display: flex;
            gap: 15px;
            align-items: center;
        }

        .gov-search-input {
            flex: 1;
            padding: 12px 18px;
            border: 2px solid var(--gris-claro);
            border-radius: 25px;
            font-size: 14px;
            font-family: inherit;
            transition: all 0.3s;
            outline: none;
        }

        .gov-search-input:focus {
            border-color: var(--azul-institucional);
            box-shadow: 0 0 0 3px rgba(0,51,102,0.1);
        }

        .gov-btn-search {
            background: var(--azul-institucional);
            color: var(--blanco);
            border: none;
            padding: 12px 24px;
            border-radius: 25px;
            font-size: 14px;
            font-weight: 700;
            cursor: pointer;
            transition: all 0.3s;
            display: inline-flex;
            align-items: center;
            gap: 8px;
        }

        .gov-btn-search:hover {
            background: var(--azul-oscuro);
        }

        .gov-btn-clear {
            color: var(--gris-medio);
            text-decoration: none;
            font-size: 14px;
            font-weight: 600;
            display: inline-flex;
            align-items: center;
            gap: 6px;
            padding: 10px;
            transition: color 0.3s;
        }

        .gov-btn-clear:hover {
            color: var(--rojo);
        }

        /* ========== TABLE CARD ========== */
        .gov-table-card {
            background: var(--blanco);
            border-radius: var(--radio);
            box-shadow: var(--sombra);
            overflow: hidden;
        }

        .gov-table-header {
            padding: 20px 30px;
            border-bottom: 1px solid var(--gris-claro);
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

        .gov-table-title {
            font-size: 16px;
            font-weight: 700;
            color: var(--azul-institucional);
            display: flex;
            align-items: center;
            gap: 8px;
        }

        .gov-table-title i {
            color: var(--amarillo);
            font-size: 18px;
        }

        /* DataTables customization */
        .dataTables_wrapper {
            padding: 0 30px 20px;
        }

        .dataTables_filter input {
            border: 2px solid var(--gris-claro);
            border-radius: 20px;
            padding: 8px 16px;
            font-size: 13px;
            font-family: inherit;
            outline: none;
        }

        .dataTables_filter input:focus {
            border-color: var(--azul-institucional);
        }

        .dataTables_length select {
            border: 2px solid var(--gris-claro);
            border-radius: 6px;
            padding: 6px 10px;
            font-family: inherit;
        }

        .dataTables_paginate .paginate_button.current {
            background: var(--azul-institucional) !important;
            color: var(--blanco) !important;
            border: none !important;
            border-radius: 6px !important;
        }

        .dataTables_paginate .paginate_button:hover {
            background: var(--azul-oscuro) !important;
            color: var(--blanco) !important;
            border: none !important;
            border-radius: 6px !important;
        }

        table.dataTable {
            border-collapse: separate;
            border-spacing: 0;
        }

        table.dataTable thead th {
            background: var(--gris-fondo);
            color: var(--azul-institucional);
            font-weight: 700;
            font-size: 12px;
            text-transform: uppercase;
            letter-spacing: 0.5px;
            padding: 14px 16px;
            border-bottom: 2px solid var(--gris-claro);
        }

        table.dataTable tbody td {
            padding: 16px;
            font-size: 14px;
            color: var(--texto-principal);
            border-bottom: 1px solid var(--gris-claro);
            vertical-align: middle;
        }

        table.dataTable tbody tr:hover {
            background: #F8FAFF;
        }

        /* ========== BADGES & ACTIONS ========== */
        .gov-badge {
            display: inline-flex;
            align-items: center;
            gap: 6px;
            padding: 6px 14px;
            border-radius: 20px;
            font-size: 12px;
            font-weight: 700;
            text-transform: uppercase;
            letter-spacing: 0.3px;
        }

        .gov-badge-success {
            background: #ECFDF5;
            color: #059669;
        }

        .gov-badge-warning {
            background: #FFFBEB;
            color: #D97706;
        }

        .gov-badge-danger {
            background: #FEF2F2;
            color: #DC2626;
        }

        .gov-actions {
            display: flex;
            gap: 8px;
        }

        .gov-btn-action {
            padding: 8px 14px;
            border-radius: 6px;
            font-size: 12px;
            font-weight: 700;
            cursor: pointer;
            border: none;
            text-decoration: none;
            display: inline-flex;
            align-items: center;
            gap: 6px;
            transition: all 0.25s;
        }

        .gov-btn-edit {
            background: #EFF6FF;
            color: #2563EB;
        }

        .gov-btn-edit:hover {
            background: #DBEAFE;
        }

        .gov-btn-delete {
            background: #FEF2F2;
            color: #DC2626;
        }

        .gov-btn-delete:hover {
            background: #FEE2E2;
        }

        /* ========== EMPTY STATE ========== */
        .gov-empty {
            text-align: center;
            padding: 60px 30px;
            color: var(--gris-medio);
        }

        .gov-empty i {
            font-size: 48px;
            color: var(--gris-claro);
            margin-bottom: 16px;
        }

        .gov-empty h3 {
            color: var(--azul-institucional);
            font-size: 18px;
            margin-bottom: 8px;
        }

        /* ========== FOOTER INFO ========== */
        .gov-footer-info {
            display: flex;
            align-items: center;
            gap: 8px;
            color: var(--gris-medio);
            font-size: 13px;
            font-weight: 600;
        }

        .gov-footer-info i {
            color: var(--azul-institucional);
        }

        /* ========== MODALES GOV.CO ========== */
        .gov-modal-overlay {
            display: none;
            position: fixed;
            top: 0; left: 0;
            width: 100%; height: 100%;
            background: rgba(0,0,0,0.45);
            z-index: 1000;
            justify-content: center;
            align-items: center;
            backdrop-filter: blur(4px);
        }

        .gov-modal-overlay.active {
            display: flex;
        }

        .gov-modal {
            background: var(--blanco);
            width: 90%;
            max-width: 600px;
            max-height: 90vh;
            border-radius: 12px;
            box-shadow: 0 20px 60px rgba(0,0,0,0.3);
            overflow: hidden;
            display: flex;
            flex-direction: column;
            transform: scale(0.95);
            transition: transform 0.3s;
        }

        .gov-modal-overlay.active .gov-modal {
            transform: scale(1);
        }

        .gov-modal-header {
            background: var(--azul-institucional);
            color: var(--blanco);
            padding: 22px 30px;
            display: flex;
            justify-content: space-between;
            align-items: center;
            position: relative;
            overflow: hidden;
        }

        .gov-modal-header::after {
            content: '';
            position: absolute;
            bottom: 0;
            left: 0;
            right: 0;
            height: 3px;
            background: linear-gradient(to right, var(--amarillo) 33%, var(--azul-bandeja) 33%, var(--azul-bandeja) 66%, var(--rojo) 66%);
        }

        .gov-modal-header h3 {
            font-size: 18px;
            font-weight: 800;
            display: flex;
            align-items: center;
            gap: 10px;
        }

        .gov-modal-close {
            background: rgba(255,255,255,0.15);
            border: none;
            color: var(--blanco);
            width: 36px;
            height: 36px;
            border-radius: 50%;
            cursor: pointer;
            display: flex;
            align-items: center;
            justify-content: center;
            transition: background 0.3s;
        }

        .gov-modal-close:hover {
            background: rgba(255,255,255,0.3);
        }

        .gov-modal-body {
            padding: 30px;
            overflow-y: auto;
        }

        .gov-form-row {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 20px;
            margin-bottom: 20px;
        }

        .gov-form-group {
            margin-bottom: 20px;
        }

        .gov-form-group label {
            display: block;
            margin-bottom: 8px;
            color: var(--azul-institucional);
            font-weight: 700;
            font-size: 12px;
            text-transform: uppercase;
            letter-spacing: 0.5px;
        }

        .gov-form-group input,
        .gov-form-group select {
            width: 100%;
            padding: 12px 16px;
            border: 2px solid var(--gris-claro);
            border-radius: 8px;
            font-size: 14px;
            font-family: inherit;
            transition: all 0.3s;
            background: var(--blanco);
        }

        .gov-form-group input:focus,
        .gov-form-group select:focus {
            outline: none;
            border-color: var(--azul-institucional);
            box-shadow: 0 0 0 3px rgba(0,51,102,0.1);
        }

        .gov-modal-footer {
            padding: 20px 30px;
            background: var(--gris-fondo);
            display: flex;
            justify-content: flex-end;
            gap: 12px;
            border-top: 1px solid var(--gris-claro);
        }

        .gov-btn-secondary {
            background: var(--blanco);
            color: var(--gris-oscuro);
            border: 2px solid var(--gris-claro);
            padding: 12px 24px;
            border-radius: 25px;
            cursor: pointer;
            font-weight: 700;
            font-family: inherit;
            transition: all 0.3s;
        }

        .gov-btn-secondary:hover {
            border-color: var(--gris-medio);
            background: var(--gris-fondo);
        }

        .gov-btn-save {
            background: var(--azul-institucional);
            color: var(--blanco);
            border: none;
            padding: 12px 28px;
            border-radius: 25px;
            cursor: pointer;
            font-weight: 700;
            font-family: inherit;
            display: inline-flex;
            align-items: center;
            gap: 8px;
            transition: all 0.3s;
            box-shadow: 0 2px 8px rgba(0,51,102,0.25);
        }

        .gov-btn-save:hover {
            background: var(--azul-oscuro);
            transform: translateY(-1px);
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
            .gov-page-header {
                flex-direction: column;
                gap: 15px;
                align-items: flex-start;
            }
            .gov-form-row {
                grid-template-columns: 1fr;
            }
        }
    </style>
</head>
<body>

    <jsp:include page="../componentes/header.jsp" />

    <div class="gov-container">
        <jsp:include page="../componentes/menu.jsp" />

        <main class="gov-main">
            
            <!-- Page Header -->
            <div class="gov-page-header">
                <div class="gov-page-title">
                    <i class="fas fa-users"></i>
                    <h1>Gestión de Ciudadanos</h1>
                </div>
                <button onclick="abrirModalCrear()" class="gov-btn-primary">
                    <i class="fas fa-plus"></i> Nuevo Ciudadano
                </button>
            </div>

            <!-- Search -->
            <div class="gov-search-card">
                <form action="ciudadanos" method="get" style="display: flex; gap: 15px; width: 100%; align-items: center;">
                    <input type="text" name="buscar" class="gov-search-input" 
                           placeholder="Buscar por nombre o número de documento..." 
                           value="<%= request.getAttribute("busqueda") != null ? request.getAttribute("busqueda") : "" %>">
                    <button type="submit" class="gov-btn-search">
                        <i class="fas fa-search"></i> Buscar
                    </button>
                    <% if (request.getAttribute("busqueda") != null) { %>
                    <a href="ciudadanos" class="gov-btn-clear">
                        <i class="fas fa-times"></i> Limpiar
                    </a>
                    <% } %>
                </form>
            </div>

            <!-- Table -->
            <div class="gov-table-card">
                <div class="gov-table-header">
                    <div class="gov-table-title">
                        <i class="fas fa-list"></i> Listado de Ciudadanos
                    </div>
                </div>
                
                <%
                    List<Ciudadano> ciudadanos = (List<Ciudadano>) request.getAttribute("ciudadanos");
                    if (ciudadanos != null && !ciudadanos.isEmpty()) {
                %>
                <table id="tablaCiudadanos" class="display" style="width:100%">
                    <thead>
                        <tr>
                            <th>Documento</th>
                            <th>Nombre Completo</th>
                            <th>Vereda/Barrio</th>
                            <th>Teléfono</th>
                            <th>Mesa</th>
                            <th>Acciones</th>
                        </tr>
                    </thead>
                    <tbody>
                        <% for (Ciudadano c : ciudadanos) { 
                            String nombresJs = c.getNombres().replace("'", "\\'");
                            String apellidosJs = c.getApellidos().replace("'", "\\'");
                            String nombreCompletoJs = c.getNombreCompleto().replace("'", "\\'");
                            String veredaJs = c.getVeredaBarrio() != null ? c.getVeredaBarrio().replace("'", "\\'") : "";
                            String telefonoJs = c.getTelefono() != null ? c.getTelefono().replace("'", "\\'") : "";
                            String correoJs = c.getCorreo() != null ? c.getCorreo().replace("'", "\\'") : "";
                        %>
                        <tr>
                            <td><strong style="color: var(--azul-institucional);"><%= c.getNumeroDocumento() %></strong></td>
                            <td>
                                <div style="display: flex; align-items: center; gap: 8px;">
                                    <div style="width: 32px; height: 32px; background: var(--azul-institucional); border-radius: 50%; display: flex; align-items: center; justify-content: center; color: white; font-size: 13px; font-weight: 700;">
                                        <%= c.getNombres().charAt(0) %><%= c.getApellidos().charAt(0) %>
                                    </div>
                                    <%= c.getNombreCompleto() %>
                                </div>
                            </td>
                            <td><%= c.getVeredaBarrio() != null ? c.getVeredaBarrio() : "-" %></td>
                            <td><%= c.getTelefono() != null ? c.getTelefono() : "-" %></td>
                            <td>
                                <% if (c.getIdMesa() != null) { %>
                                <span class="gov-badge gov-badge-success">
                                    <i class="fas fa-check-circle"></i> Mesa <%= c.getIdMesa() %>
                                </span>
                                <% } else { %>
                                <span class="gov-badge gov-badge-warning">
                                    <i class="fas fa-minus-circle"></i> Sin asignar
                                </span>
                                <% } %>
                            </td>
                            <td>
                                <div class="gov-actions">
                                    <button type="button" class="gov-btn-action gov-btn-edit" 
                                            onclick='abrirModalEditar(<%= c.getId() %>, "<%= c.getNumeroDocumento() %>", "<%= nombresJs %>", "<%= apellidosJs %>", "<%= c.getFechaNacimiento() %>", "<%= veredaJs %>", "<%= telefonoJs %>", "<%= correoJs %>", <%= c.getIdMesa() != null ? c.getIdMesa() : "null" %>)'>
                                        <i class="fas fa-edit"></i> Editar
                                    </button>
                                    <button type="button" class="gov-btn-action gov-btn-delete" 
                                            onclick='confirmarEliminar(<%= c.getId() %>, "<%= nombreCompletoJs %>")'>
                                        <i class="fas fa-trash-alt"></i> Eliminar
                                    </button>
                                </div>
                            </td>
                        </tr>
                        <% } %>
                    </tbody>
                </table>
                <% } else { %>
                <div class="gov-empty">
                    <i class="fas fa-inbox"></i>
                    <h3>No se encontraron ciudadanos</h3>
                    <p><%= request.getAttribute("busqueda") != null ? "Intente con otros términos de búsqueda" : "Comience registrando un nuevo ciudadano" %></p>
                </div>
                <% } %>
            </div>

            <div class="gov-footer-info">
                <i class="fas fa-info-circle"></i>
                <span>Total: <%= request.getAttribute("totalCiudadanos") %> ciudadanos registrados en el sistema</span>
            </div>
        </main>
    </div>

    <!-- ========== MODAL CREAR ========== -->
    <div id="modalCrear" class="gov-modal-overlay">
        <div class="gov-modal">
            <div class="gov-modal-header">
                <h3><i class="fas fa-user-plus"></i> Registrar Nuevo Ciudadano</h3>
                <button class="gov-modal-close" onclick="cerrarModal('modalCrear')"><i class="fas fa-times"></i></button>
            </div>
            <form action="ciudadanos" method="post">
                <input type="hidden" name="accion" value="guardar">
                <div class="gov-modal-body">
                    <div class="gov-form-row">
                        <div class="gov-form-group">
                            <label>Número de Documento *</label>
                            <input type="text" name="documento" required placeholder="Ej: 1052345678">
                        </div>
                        <div class="gov-form-group">
                            <label>Fecha de Nacimiento *</label>
                            <input type="date" name="fechaNacimiento" required>
                        </div>
                    </div>
                    <div class="gov-form-row">
                        <div class="gov-form-group">
                            <label>Nombres *</label>
                            <input type="text" name="nombres" required placeholder="Nombres completos">
                        </div>
                        <div class="gov-form-group">
                            <label>Apellidos *</label>
                            <input type="text" name="apellidos" required placeholder="Apellidos completos">
                        </div>
                    </div>
                    <div class="gov-form-row">
                        <div class="gov-form-group">
                            <label>Vereda/Barrio</label>
                            <input type="text" name="veredaBarrio" placeholder="Ej: Centro, La Heroica...">
                        </div>
                        <div class="gov-form-group">
                            <label>Teléfono</label>
                            <input type="text" name="telefono" placeholder="Ej: 3123456789">
                        </div>
                    </div>
                    <div class="gov-form-row">
                        <div class="gov-form-group">
                            <label>Correo Electrónico</label>
                            <input type="email" name="correo" placeholder="ejemplo@correo.com">
                        </div>
                        <div class="gov-form-group">
                            <label>Mesa de Votación</label>
                            <select name="idMesa">
                                <option value="">Sin asignar</option>
                                <%
                                    List<MesaVotacion> mesas = (List<MesaVotacion>) request.getAttribute("mesas");
                                    if (mesas != null) {
                                        for (MesaVotacion m : mesas) {
                                %>
                                <option value="<%= m.getId() %>">
                                    Mesa <%= m.getNumeroMesa() %> - <%= m.getNombreZona() %> (Cap: <%= m.getCapacidad() %>)
                                </option>
                                <%
                                        }
                                    }
                                %>
                            </select>
                        </div>
                    </div>
                </div>
                <div class="gov-modal-footer">
                    <button type="button" class="gov-btn-secondary" onclick="cerrarModal('modalCrear')">Cancelar</button>
                    <button type="submit" class="gov-btn-save"><i class="fas fa-save"></i> Guardar Ciudadano</button>
                </div>
            </form>
        </div>
    </div>

    <!-- ========== MODAL EDITAR ========== -->
    <div id="modalEditar" class="gov-modal-overlay">
        <div class="gov-modal">
            <div class="gov-modal-header">
                <h3><i class="fas fa-user-edit"></i> Editar Ciudadano</h3>
                <button class="gov-modal-close" onclick="cerrarModal('modalEditar')"><i class="fas fa-times"></i></button>
            </div>
            <form action="ciudadanos" method="post">
                <input type="hidden" name="accion" value="actualizar">
                <input type="hidden" name="id" id="editId">
                <div class="gov-modal-body">
                    <div class="gov-form-group">
                        <label>Número de Documento</label>
                        <input type="text" id="editDocumento" disabled style="background: var(--gris-fondo); color: var(--gris-medio);">
                        <small style="color: var(--gris-medio); font-size: 12px;">El documento no se puede modificar</small>
                    </div>
                    <div class="gov-form-row">
                        <div class="gov-form-group">
                            <label>Nombres *</label>
                            <input type="text" name="nombres" id="editNombres" required>
                        </div>
                        <div class="gov-form-group">
                            <label>Apellidos *</label>
                            <input type="text" name="apellidos" id="editApellidos" required>
                        </div>
                    </div>
                    <div class="gov-form-row">
                        <div class="gov-form-group">
                            <label>Fecha de Nacimiento *</label>
                            <input type="date" name="fechaNacimiento" id="editFechaNacimiento" required>
                        </div>
                        <div class="gov-form-group">
                            <label>Vereda/Barrio</label>
                            <input type="text" name="veredaBarrio" id="editVeredaBarrio">
                        </div>
                    </div>
                    <div class="gov-form-row">
                        <div class="gov-form-group">
                            <label>Teléfono</label>
                            <input type="text" name="telefono" id="editTelefono">
                        </div>
                        <div class="gov-form-group">
                            <label>Correo Electrónico</label>
                            <input type="email" name="correo" id="editCorreo">
                        </div>
                    </div>
                    <div class="gov-form-group">
                        <label>Mesa de Votación</label>
                        <select name="idMesa" id="editIdMesa">
                            <option value="">Sin asignar</option>
                            <%
                                if (mesas != null) {
                                    for (MesaVotacion m : mesas) {
                            %>
                            <option value="<%= m.getId() %>">
                                Mesa <%= m.getNumeroMesa() %> - <%= m.getNombreZona() %> (Cap: <%= m.getCapacidad() %>)
                            </option>
                            <%
                                    }
                                }
                            %>
                        </select>
                    </div>
                </div>
                <div class="gov-modal-footer">
                    <button type="button" class="gov-btn-secondary" onclick="cerrarModal('modalEditar')">Cancelar</button>
                    <button type="submit" class="gov-btn-save"><i class="fas fa-save"></i> Actualizar Cambios</button>
                </div>
            </form>
        </div>
    </div>

    <script>
        const swalConfig = {
            confirmButtonColor: '#003366',
            cancelButtonColor: '#9CA3AF',
            confirmButtonText: 'Confirmar',
            cancelButtonText: 'Cancelar'
        };

        function confirmarEliminar(id, nombre) {
            Swal.fire({
                title: 'Confirmar Eliminación',
                html: '¿Está seguro de eliminar a <strong>' + nombre + '</strong>?<br><small style="color: #DC2626;">Esta acción no se puede deshacer</small>',
                icon: 'warning',
                showCancelButton: true,
                confirmButtonColor: '#DC2626',
                confirmButtonText: 'Sí, Eliminar',
                cancelButtonText: 'Cancelar',
                reverseButtons: true
            }).then((result) => {
                if (result.isConfirmed) {
                    window.location.href = 'ciudadanos?eliminar=' + id;
                }
            });
        }

        function abrirModalCrear() {
            document.getElementById('modalCrear').classList.add('active');
            document.querySelector('#modalCrear form').reset();
        }

        function abrirModalEditar(id, documento, nombres, apellidos, fechaNac, vereda, telefono, correo, idMesa) {
            document.getElementById('modalEditar').classList.add('active');
            document.getElementById('editId').value = id;
            document.getElementById('editDocumento').value = documento;
            document.getElementById('editNombres').value = nombres;
            document.getElementById('editApellidos').value = apellidos;
            document.getElementById('editFechaNacimiento').value = fechaNac;
            document.getElementById('editVeredaBarrio').value = vereda || '';
            document.getElementById('editTelefono').value = telefono || '';
            document.getElementById('editCorreo').value = correo || '';
            document.getElementById('editIdMesa').value = idMesa || '';
        }

        function cerrarModal(modalId) {
            document.getElementById(modalId).classList.remove('active');
        }

        document.querySelectorAll('.gov-modal-overlay').forEach(modal => {
            modal.addEventListener('click', function(e) {
                if (e.target === this) this.classList.remove('active');
            });
        });

        document.addEventListener('keydown', function(e) {
            if (e.key === 'Escape') {
                document.querySelectorAll('.gov-modal-overlay.active').forEach(modal => {
                    modal.classList.remove('active');
                });
            }
        });

        <% 
            String errorMsg = (String) session.getAttribute("error");
            String successMsg = (String) session.getAttribute("success");
            if (errorMsg != null) { 
                session.removeAttribute("error");
        %>
        Swal.fire({
            title: 'Error',
            text: '<%= errorMsg.replace("'", "\\'") %>',
            icon: 'error',
            confirmButtonColor: '#DC2626'
        });
        <% } 
            if (successMsg != null) { 
                session.removeAttribute("success");
        %>
        Swal.fire({
            title: 'Operación Exitosa',
            text: '<%= successMsg.replace("'", "\\'") %>',
            icon: 'success',
            confirmButtonColor: '#059669'
        });
        <% } %>

        // DataTables
        $(document).ready(function() {
          // ✅ DESPUÉS - jsDelivr sí permite CORS
$('#tablaCiudadanos').DataTable({
    language: {
        url: 'https://cdn.jsdelivr.net/npm/datatables.net-plugins@1.13.6/i18n/es-ES.json'
    },
                pageLength: 10,
                ordering: true,
                searching: true,
                info: true,
                lengthChange: true,
                dom: '<"top"lf>rt<"bottom"ip>'
            });
        });
    </script>
</body>
</html>