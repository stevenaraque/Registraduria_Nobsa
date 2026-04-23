<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%@ page import="co.sena.cimm.adso.registraduria.model.Ciudadano" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Registraduría Municipal de Nobsa — Consulta de Mesa de Votación</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <link href="https://fonts.googleapis.com/css2?family=Nunito+Sans:wght@400;600;700;800&display=swap" rel="stylesheet">
    <script src="https://www.google.com/recaptcha/api.js" async defer></script>
    <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>
    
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

        .gov-header-actions {
            margin-left: auto;
            display: flex;
            align-items: center;
            gap: 15px;
        }

        .gov-btn-admin {
            background: transparent;
            color: var(--azul-institucional);
            border: 1.5px solid var(--azul-institucional);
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

        .gov-btn-admin:hover {
            background: var(--azul-institucional);
            color: var(--blanco);
        }

        /* ========== MAIN CONSULTA ========== */
        .gov-consulta-main {
            flex: 1;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 40px 30px;
            background: 
                radial-gradient(circle at 10% 20%, rgba(0,51,102,0.03) 0%, transparent 20%),
                radial-gradient(circle at 90% 80%, rgba(255,205,0,0.04) 0%, transparent 20%),
                var(--gris-fondo);
        }

        /* ========== CONSULTA CARD ========== */
        .gov-consulta-card {
            background: var(--blanco);
            width: 100%;
            max-width: 520px;
            border-radius: 12px;
            box-shadow: 0 10px 40px rgba(0,0,0,0.08);
            overflow: hidden;
            animation: slideUp 0.6s ease;
        }

        @keyframes slideUp {
            from { opacity: 0; transform: translateY(30px); }
            to { opacity: 1; transform: translateY(0); }
        }

        .gov-consulta-header {
            background: var(--azul-institucional);
            padding: 35px 40px 30px;
            text-align: center;
            position: relative;
            overflow: hidden;
        }

        .gov-consulta-header::after {
            content: '';
            position: absolute;
            bottom: 0;
            left: 0;
            right: 0;
            height: 3px;
            background: linear-gradient(to right, var(--amarillo) 33%, var(--azul-bandeja) 33%, var(--azul-bandeja) 66%, var(--rojo) 66%);
        }

        .gov-consulta-icon {
            width: 72px;
            height: 72px;
            background: rgba(255,255,255,0.15);
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            margin: 0 auto 16px;
            font-size: 28px;
            color: var(--blanco);
            border: 2px solid rgba(255,255,255,0.3);
            backdrop-filter: blur(4px);
        }

        .gov-consulta-header h1 {
            color: var(--blanco);
            font-size: 20px;
            font-weight: 800;
            margin-bottom: 6px;
        }

        .gov-consulta-header p {
            color: rgba(255,255,255,0.85);
            font-size: 13px;
            font-weight: 600;
        }

        .gov-consulta-body {
            padding: 35px 40px;
        }

        /* ========== ALERTS ========== */
        .gov-alert {
            padding: 14px 18px;
            border-radius: 8px;
            margin-bottom: 24px;
            font-size: 14px;
            font-weight: 600;
            display: flex;
            align-items: center;
            gap: 12px;
            animation: fadeIn 0.3s ease;
        }

        @keyframes fadeIn {
            from { opacity: 0; }
            to { opacity: 1; }
        }

        .gov-alert-error {
            background: #FEF2F2;
            color: #DC2626;
            border: 1px solid #FECACA;
        }

        .gov-alert-info {
            background: #EFF6FF;
            color: #2563EB;
            border: 1px solid #BFDBFE;
        }

        .gov-alert-success {
            background: #ECFDF5;
            color: #059669;
            border: 1px solid #A7F3D0;
        }

        /* ========== FORM ========== */
        .gov-form-group {
            margin-bottom: 24px;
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

        .gov-input-wrapper {
            position: relative;
        }

        .gov-input-wrapper i {
            position: absolute;
            left: 16px;
            top: 50%;
            transform: translateY(-50%);
            color: var(--gris-medio);
            font-size: 18px;
            transition: color 0.3s;
        }

        .gov-form-group input {
            width: 100%;
            padding: 14px 16px 14px 48px;
            border: 2px solid var(--gris-claro);
            border-radius: 10px;
            font-size: 16px;
            font-family: inherit;
            transition: all 0.3s;
            background: var(--blanco);
            color: var(--texto-principal);
        }

        .gov-form-group input:focus {
            outline: none;
            border-color: var(--azul-institucional);
            box-shadow: 0 0 0 4px rgba(0,51,102,0.08);
        }

        .gov-form-group input:focus + i,
        .gov-input-wrapper:focus-within i {
            color: var(--azul-institucional);
        }

        .gov-form-group input::placeholder {
            color: var(--gris-medio);
            font-size: 14px;
        }

        /* ========== RECAPTCHA ========== */
        .gov-recaptcha-container {
            display: flex;
            justify-content: center;
            margin: 24px 0;
        }

        .gov-divider {
            height: 1px;
            background: var(--gris-claro);
            margin: 24px 0;
        }

        /* ========== BUTTON ========== */
        .gov-btn-consultar {
            width: 100%;
            padding: 16px;
            background: var(--azul-institucional);
            color: var(--blanco);
            border: none;
            border-radius: 10px;
            font-size: 15px;
            font-weight: 700;
            font-family: inherit;
            cursor: pointer;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 10px;
            transition: all 0.3s;
            box-shadow: 0 4px 12px rgba(0,51,102,0.25);
            text-transform: uppercase;
            letter-spacing: 0.5px;
        }

        .gov-btn-consultar:hover {
            background: var(--azul-oscuro);
            transform: translateY(-2px);
            box-shadow: 0 6px 20px rgba(0,51,102,0.35);
        }

        .gov-btn-consultar:active {
            transform: translateY(0);
        }

        /* ========== SECURITY BADGE ========== */
        .gov-security-badge {
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 8px;
            margin-top: 20px;
            color: #059669;
            font-size: 12px;
            font-weight: 700;
            text-transform: uppercase;
            letter-spacing: 0.5px;
        }

        .gov-security-badge i {
            font-size: 14px;
        }

        /* ========== RESULTADO ========== */
        .gov-resultado {
            margin-top: 24px;
            padding: 24px;
            background: var(--gris-fondo);
            border-radius: 10px;
            border-left: 4px solid var(--azul-institucional);
            animation: fadeIn 0.4s ease;
        }

        .gov-resultado-titulo {
            font-size: 14px;
            font-weight: 800;
            color: var(--azul-institucional);
            text-transform: uppercase;
            letter-spacing: 0.5px;
            margin-bottom: 16px;
            display: flex;
            align-items: center;
            gap: 8px;
        }

        .gov-resultado-dato {
            display: flex;
            align-items: center;
            gap: 10px;
            margin-bottom: 12px;
            font-size: 14px;
            color: var(--gris-oscuro);
            font-weight: 600;
        }

        .gov-resultado-dato i {
            color: var(--azul-institucional);
            width: 20px;
            text-align: center;
        }

        .gov-resultado-dato strong {
            color: var(--texto-principal);
        }

        /* ========== FOOTER ========== */
        .gov-consulta-footer {
            text-align: center;
            padding: 20px;
            color: var(--gris-medio);
            font-size: 12px;
            font-weight: 600;
            background: var(--blanco);
            border-top: 1px solid var(--gris-claro);
        }

        .gov-consulta-footer strong {
            color: var(--azul-institucional);
        }

        .gov-consulta-footer i {
            color: var(--rojo);
            margin: 0 4px;
        }

        /* ========== RESPONSIVE ========== */
        @media (max-width: 480px) {
            .gov-consulta-header,
            .gov-consulta-body {
                padding-left: 24px;
                padding-right: 24px;
            }
            
            .gov-consulta-header h1 {
                font-size: 18px;
            }
        }
    </style>
</head>
<body>
    <%
        String recaptchaSiteKey = (String) request.getAttribute("recaptchaSiteKey");
        if (recaptchaSiteKey == null) recaptchaSiteKey = "";
        
        Ciudadano ciudadano = (Ciudadano) request.getAttribute("ciudadano");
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
            <div class="gov-header-actions">
                <a href="<%= request.getContextPath() %>/admin" class="gov-btn-admin">
                    <i class="fas fa-lock"></i> Acceso Admin
                </a>
            </div>
        </div>
    </header>

    <!-- ========== MAIN CONSULTA ========== -->
    <main class="gov-consulta-main">
        
        <div class="gov-consulta-card">
            <!-- Card Header -->
            <div class="gov-consulta-header">
                <div class="gov-consulta-icon">
                    <i class="fas fa-search-location"></i>
                </div>
                <h1>Consulta de Mesa de Votación</h1>
                <p>Ingrese su número de documento para verificar su puesto de votación</p>
            </div>

            <!-- Card Body -->
            <div class="gov-consulta-body">
                <% if (request.getAttribute("error") != null) { %>
                    <div class="gov-alert gov-alert-error">
                        <i class="fas fa-exclamation-circle"></i>
                        <%= request.getAttribute("error") %>
                    </div>
                <% } %>
                
                <% if (request.getAttribute("mensaje") != null) { %>
                    <div class="gov-alert gov-alert-info">
                        <i class="fas fa-info-circle"></i>
                        <%= request.getAttribute("mensaje") %>
                    </div>
                <% } %>

                <% if (ciudadano != null) { %>
                    <div class="gov-resultado">
                        <div class="gov-resultado-titulo">
                            <i class="fas fa-check-circle"></i> Información Encontrada
                        </div>
                        <div class="gov-resultado-dato">
                            <i class="fas fa-user"></i>
                            <span><strong>Nombre:</strong> <%= ciudadano.getNombreCompleto() %></span>
                        </div>
                        <div class="gov-resultado-dato">
                            <i class="fas fa-id-card"></i>
                            <span><strong>Documento:</strong> <%= ciudadano.getNumeroDocumento() %></span>
                        </div>
                        <div class="gov-resultado-dato">
                            <i class="fas fa-map-marker-alt"></i>
                            <span><strong>Zona:</strong> <%= ciudadano.getVeredaBarrio()!= null ? ciudadano.getVeredaBarrio(): "Sin asignar" %></span>
                        </div>
                        <div class="gov-resultado-dato">
                            <i class="fas fa-vote-yea"></i>
                            <span><strong>Mesa:</strong> <%= ciudadano.getIdMesa() != null ? "Mesa " + ciudadano.getIdMesa() : "Sin asignar" %></span>
                        </div>
                    </div>
                <% } else { %>
                    <form action="consulta" method="post">
                        <div class="gov-form-group">
                            <label for="cedula">Número de Documento</label>
                            <div class="gov-input-wrapper">
                                <input type="text" id="cedula" name="cedula" 
                                       placeholder="Ingrese su cédula sin puntos ni espacios" 
                                       required autocomplete="off" autofocus>
                                <i class="fas fa-id-card"></i>
                            </div>
                        </div>
                        
                        <div class="gov-recaptcha-container">
                            <div class="g-recaptcha" data-sitekey="<%= recaptchaSiteKey %>"></div>
                        </div>
                        
                        <div class="gov-divider"></div>
                        
                        <button type="submit" class="gov-btn-consultar">
                            <i class="fas fa-search"></i> Consultar Mesa de Votación
                        </button>
                        
                        <div class="gov-security-badge">
                            <i class="fas fa-shield-alt"></i> Protegido por Google reCAPTCHA
                        </div>
                    </form>
                <% } %>
            </div>
        </div>

    </main>

    <!-- ========== FOOTER ========== -->
    <footer class="gov-consulta-footer">
        <strong>Registraduría Nacional del Estado Civil</strong> <i class="fas fa-heart"></i> Municipio de Nobsa, Boyacá
    </footer>

</body>
</html>