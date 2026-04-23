<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%@ page import="co.sena.cimm.adso.registraduria.dao.ConsultaMesaDAO.InformacionVotacionDTO" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Registraduría Municipal de Nobsa — Resultado de Consulta</title>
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
            min-height: 100vh;
            display: flex;
            flex-direction: column;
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

        /* ========== MAIN RESULTADO ========== */
        .gov-resultado-main {
            flex: 1;
            padding: 40px 30px;
            display: flex;
            justify-content: center;
            background: 
                radial-gradient(circle at 10% 20%, rgba(0,51,102,0.03) 0%, transparent 20%),
                radial-gradient(circle at 90% 80%, rgba(255,205,0,0.04) 0%, transparent 20%),
                var(--gris-fondo);
        }

        .gov-resultado-container {
            width: 100%;
            max-width: 720px;
            animation: slideUp 0.6s ease;
        }

        @keyframes slideUp {
            from { opacity: 0; transform: translateY(30px); }
            to { opacity: 1; transform: translateY(0); }
        }

        /* ========== HEADER RESULTADO ========== */
        .gov-resultado-header {
            background: var(--blanco);
            border-radius: 12px;
            padding: 35px 40px;
            text-align: center;
            box-shadow: var(--sombra-card);
            margin-bottom: 24px;
            border-top: 3px solid var(--azul-institucional);
            position: relative;
            overflow: hidden;
        }

        .gov-resultado-header::after {
            content: '';
            position: absolute;
            bottom: 0;
            left: 0;
            right: 0;
            height: 3px;
            background: linear-gradient(to right, var(--amarillo) 33%, var(--azul-bandeja) 33%, var(--azul-bandeja) 66%, var(--rojo) 66%);
        }

        .gov-resultado-icon {
            width: 72px;
            height: 72px;
            background: #ECFDF5;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            margin: 0 auto 16px;
            font-size: 28px;
            color: #059669;
            border: 2px solid #A7F3D0;
        }

        .gov-resultado-header h1 {
            color: var(--azul-institucional);
            font-size: 22px;
            font-weight: 800;
            margin-bottom: 16px;
        }

        .gov-ciudadano-nombre {
            font-size: 26px;
            color: var(--texto-principal);
            font-weight: 800;
            margin: 12px 0;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 10px;
        }

        .gov-ciudadano-doc {
            color: var(--gris-oscuro);
            font-size: 15px;
            font-weight: 600;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 8px;
        }

        /* ========== INFO GRID ========== */
        .gov-info-grid {
            background: var(--blanco);
            border-radius: 12px;
            box-shadow: var(--sombra-card);
            overflow: hidden;
            margin-bottom: 24px;
        }

        .gov-info-item {
            padding: 28px 32px;
            border-bottom: 1px solid var(--gris-claro);
            transition: background 0.3s;
        }

        .gov-info-item:hover {
            background: #F8FAFF;
        }

        .gov-info-item:last-child {
            border-bottom: none;
        }

        .gov-info-label {
            font-size: 11px;
            text-transform: uppercase;
            letter-spacing: 1.5px;
            color: var(--gris-medio);
            margin-bottom: 10px;
            font-weight: 800;
            display: flex;
            align-items: center;
            gap: 8px;
        }

        .gov-info-label i {
            color: var(--azul-institucional);
            font-size: 14px;
        }

        .gov-info-value {
            font-size: 22px;
            color: var(--azul-institucional);
            font-weight: 800;
        }

        .gov-info-sublabel {
            font-size: 15px;
            color: var(--gris-oscuro);
            margin-top: 6px;
            font-weight: 600;
            display: flex;
            align-items: center;
            gap: 8px;
        }

        .gov-info-sublabel i {
            color: var(--gris-medio);
            font-size: 14px;
        }

        /* ========== MESA DESTACADA ========== */
        .gov-mesa-destacada {
            padding: 32px;
            background: linear-gradient(135deg, #EEF2FF 0%, #E0E7FF 100%);
            border-radius: 12px;
            margin: 24px 32px 32px;
            text-align: center;
            border: 2px solid var(--azul-institucional);
            position: relative;
            overflow: hidden;
        }

        .gov-mesa-destacada::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            right: 0;
            height: 4px;
            background: linear-gradient(to right, var(--amarillo) 33%, var(--azul-bandeja) 33%, var(--azul-bandeja) 66%, var(--rojo) 66%);
        }

        .gov-mesa-numero {
            font-size: 56px;
            color: var(--azul-institucional);
            font-weight: 800;
            line-height: 1;
            margin: 16px 0 8px;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 12px;
        }

        .gov-mesa-label {
            font-size: 14px;
            color: var(--gris-oscuro);
            font-weight: 700;
            text-transform: uppercase;
            letter-spacing: 1px;
        }

        .gov-mesa-capacidad {
            margin-top: 16px;
            padding-top: 16px;
            border-top: 1px solid rgba(0,51,102,0.1);
            color: var(--gris-oscuro);
            font-size: 14px;
            font-weight: 600;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 8px;
        }

        /* ========== ACTIONS ========== */
        .gov-actions {
            display: flex;
            gap: 16px;
            margin-bottom: 24px;
        }

        .gov-btn {
            flex: 1;
            padding: 16px 24px;
            border: none;
            border-radius: 10px;
            font-size: 15px;
            font-weight: 700;
            font-family: inherit;
            cursor: pointer;
            text-align: center;
            text-decoration: none;
            transition: all 0.3s;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            gap: 10px;
        }

        .gov-btn-primary {
            background: var(--azul-institucional);
            color: var(--blanco);
            box-shadow: 0 4px 12px rgba(0,51,102,0.25);
        }

        .gov-btn-primary:hover {
            background: var(--azul-oscuro);
            transform: translateY(-2px);
            box-shadow: 0 6px 20px rgba(0,51,102,0.35);
        }

        .gov-btn-secondary {
            background: var(--blanco);
            color: var(--azul-institucional);
            border: 2px solid var(--gris-claro);
        }

        .gov-btn-secondary:hover {
            border-color: var(--azul-institucional);
            background: #EEF2FF;
            transform: translateY(-2px);
        }

        /* ========== FOOTER ========== */
        .gov-resultado-footer {
            text-align: center;
            padding: 20px;
            color: var(--gris-medio);
            font-size: 13px;
            font-weight: 600;
            background: var(--blanco);
            border-radius: 12px;
            box-shadow: var(--sombra-card);
        }

        .gov-resultado-footer i {
            color: var(--azul-institucional);
            margin: 0 4px;
        }

        .gov-resultado-footer strong {
            color: var(--azul-institucional);
        }

        /* ========== ERROR STATE ========== */
        .gov-error-container {
            text-align: center;
            padding: 80px 30px;
            background: var(--blanco);
            border-radius: 12px;
            box-shadow: var(--sombra-card);
            animation: slideUp 0.5s ease;
        }

        .gov-error-icon {
            width: 80px;
            height: 80px;
            background: #FEF2F2;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            margin: 0 auto 20px;
            font-size: 32px;
            color: #DC2626;
            border: 2px solid #FECACA;
        }

        .gov-error-container h1 {
            color: #DC2626;
            margin-bottom: 16px;
            font-size: 24px;
            font-weight: 800;
        }

        .gov-error-container p {
            color: var(--gris-oscuro);
            font-size: 15px;
            margin-bottom: 30px;
            font-weight: 600;
        }

        /* ========== PRINT STYLES ========== */
        @media print {
            .gov-header,
            .gov-actions,
            .gov-resultado-footer {
                display: none !important;
            }
            
            body { 
                background: white !important; 
            }
            
            .gov-resultado-main {
                padding: 0 !important;
            }
            
            .gov-resultado-container {
                max-width: 100% !important;
                animation: none !important;
            }
            
            .gov-resultado-header,
            .gov-info-grid,
            .gov-mesa-destacada {
                box-shadow: none !important;
                border: 1px solid var(--gris-claro) !important;
                break-inside: avoid;
            }
            
            .gov-mesa-destacada {
                background: white !important;
            }
        }

        /* ========== RESPONSIVE ========== */
        @media (max-width: 640px) {
            .gov-resultado-header,
            .gov-info-item,
            .gov-mesa-destacada {
                padding-left: 24px;
                padding-right: 24px;
            }
            
            .gov-ciudadano-nombre {
                font-size: 20px;
            }
            
            .gov-mesa-numero {
                font-size: 40px;
            }
            
            .gov-actions {
                flex-direction: column;
            }
        }
    </style>
</head>
<body>
    <%
        InformacionVotacionDTO info = (InformacionVotacionDTO) request.getAttribute("info");
        if (info != null && info.tieneMesaAsignada()) {
    %>

    <!-- ========== HEADER INSTITUCIONAL ========== -->
    <header class="gov-header">
        <div class="gov-header-top"></div>
        <div class="gov-header-content">
            <a href="<%= request.getContextPath() %>/" class="gov-logo">
                <div class="gov-escudo">
                    <i class="fas fa-landmark"></i>
                </div>
                <div class="gov-brand">
                    <span class="gov-brand-title">Registraduría Municipal de Nobsa</span>
                    <span class="gov-brand-subtitle">Gobierno de Colombia</span>
                </div>
            </a>
        </div>
    </header>

    <!-- ========== MAIN RESULTADO ========== -->
    <main class="gov-resultado-main">
        <div class="gov-resultado-container">
            
            <!-- Header Resultado -->
            <div class="gov-resultado-header">
                <div class="gov-resultado-icon">
                    <i class="fas fa-check-circle"></i>
                </div>
                <h1>Información de Votación</h1>
                <div class="gov-ciudadano-nombre">
                    <i class="fas fa-user"></i> <%= info.getCiudadano().getNombreCompleto() %>
                </div>
                <div class="gov-ciudadano-doc">
                    <i class="fas fa-id-card"></i> Documento: <%= info.getCiudadano().getNumeroDocumento() %>
                </div>
            </div>

            <!-- Info Grid -->
            <div class="gov-info-grid">
                <div class="gov-info-item">
                    <div class="gov-info-label"><i class="fas fa-city"></i> Municipio</div>
                    <div class="gov-info-value"><%= info.getCiudad().getNombre() %></div>
                    <div class="gov-info-sublabel"><i class="fas fa-map"></i> <%= info.getCiudad().getDepartamento() %></div>
                </div>

                <div class="gov-info-item">
                    <div class="gov-info-label"><i class="fas fa-map-marker-alt"></i> Zona de Votación</div>
                    <div class="gov-info-value"><%= info.getZona().getNombreZona() %></div>
                </div>

                <div class="gov-info-item">
                    <div class="gov-info-label"><i class="fas fa-building"></i> Puesto de Votación</div>
                    <div class="gov-info-value"><%= info.getZona().getPuestoVotacion() %></div>
                    <div class="gov-info-sublabel"><i class="fas fa-road"></i> <%= info.getZona().getDireccion() %></div>
                </div>

                <div class="gov-info-item" style="padding-bottom: 0;">
                    <div class="gov-info-label"><i class="fas fa-vote-yea"></i> Mesa Asignada</div>
                    <div class="gov-mesa-destacada">
                        <div class="gov-mesa-label">Su número de mesa es</div>
                        <div class="gov-mesa-numero">
                            <i class="fas fa-hashtag"></i> <%= info.getMesa().getNumeroMesa() %>
                        </div>
                        <div class="gov-mesa-capacidad">
                            <i class="fas fa-users"></i> Capacidad: <%= info.getMesa().getCapacidad() %> votantes
                        </div>
                    </div>
                </div>
            </div>

            <!-- Actions -->
            <div class="gov-actions">
                <button onclick="window.print()" class="gov-btn gov-btn-primary">
                    <i class="fas fa-print"></i> Imprimir / Guardar PDF
                </button>
                <a href="consulta" class="gov-btn gov-btn-secondary">
                    <i class="fas fa-arrow-left"></i> Nueva Consulta
                </a>
            </div>

            <!-- Footer -->
            <div class="gov-resultado-footer">
                <i class="fas fa-shield-alt"></i> Esta información es oficial de la <strong>Registraduría Municipal de Nobsa</strong>
                <br>
                <i class="fas fa-clock"></i> Consulta generada el <%= new java.util.Date() %>
            </div>

        </div>
    </main>

    <%
    } else {
    %>

    <!-- ========== ERROR STATE ========== -->
    <main class="gov-resultado-main">
        <div class="gov-resultado-container">
            <div class="gov-error-container">
                <div class="gov-error-icon">
                    <i class="fas fa-exclamation-triangle"></i>
                </div>
                <h1>No se encontró información</h1>
                <p>El ciudadano no tiene una mesa de votación asignada o no existe en la base de datos.</p>
                <a href="consulta" class="gov-btn gov-btn-primary" style="display: inline-flex; width: auto; padding: 16px 40px;">
                    <i class="fas fa-arrow-left"></i> Volver al formulario
                </a>
            </div>
        </div>
    </main>

    <%
        }
    %>

</body>
</html>