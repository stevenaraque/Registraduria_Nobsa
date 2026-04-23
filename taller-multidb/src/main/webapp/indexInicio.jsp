<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Registraduría Municipal de Nobsa — Portal Ciudadano</title>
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

        /* ========== MAIN CONTENT ========== */
        .gov-landing-main {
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

        /* ========== LANDING CARD ========== */
        .gov-landing-card {
            background: var(--blanco);
            width: 100%;
            max-width: 480px;
            border-radius: 12px;
            box-shadow: 0 10px 40px rgba(0,0,0,0.08);
            overflow: hidden;
            text-align: center;
            animation: slideUp 0.6s ease;
            position: relative;
        }

        @keyframes slideUp {
            from { opacity: 0; transform: translateY(30px); }
            to { opacity: 1; transform: translateY(0); }
        }

        .gov-landing-header {
            background: var(--azul-institucional);
            padding: 40px 40px 30px;
            position: relative;
            overflow: hidden;
        }

        .gov-landing-header::after {
            content: '';
            position: absolute;
            bottom: 0;
            left: 0;
            right: 0;
            height: 3px;
            background: linear-gradient(to right, var(--amarillo) 33%, var(--azul-bandeja) 33%, var(--azul-bandeja) 66%, var(--rojo) 66%);
        }

        .gov-landing-escudo {
            width: 80px;
            height: 80px;
            background: rgba(255,255,255,0.15);
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            margin: 0 auto 20px;
            font-size: 32px;
            color: var(--blanco);
            border: 3px solid var(--amarillo);
            backdrop-filter: blur(4px);
            animation: pulse 2s infinite;
        }

        @keyframes pulse {
            0%, 100% { transform: scale(1); }
            50% { transform: scale(1.05); }
        }

        .gov-landing-header h1 {
            color: var(--blanco);
            font-size: 22px;
            font-weight: 800;
            margin-bottom: 8px;
        }

        .gov-landing-header p {
            color: rgba(255,255,255,0.85);
            font-size: 14px;
            font-weight: 600;
        }

        .gov-landing-body {
            padding: 35px 40px;
        }

        .gov-landing-divider {
            display: flex;
            align-items: center;
            gap: 16px;
            margin-bottom: 28px;
            color: var(--gris-medio);
            font-size: 12px;
            font-weight: 700;
            text-transform: uppercase;
            letter-spacing: 1px;
        }

        .gov-landing-divider::before,
        .gov-landing-divider::after {
            content: '';
            flex: 1;
            height: 1px;
            background: var(--gris-claro);
        }

        .gov-btn {
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 12px;
            width: 100%;
            padding: 16px;
            margin-bottom: 14px;
            text-decoration: none;
            border-radius: 10px;
            font-weight: 700;
            font-size: 15px;
            transition: all 0.3s;
            border: none;
            cursor: pointer;
            font-family: inherit;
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

        .gov-btn-primary i {
            font-size: 18px;
        }

        .gov-btn-secondary {
            background: var(--blanco);
            color: var(--gris-oscuro);
            border: 2px solid var(--gris-claro);
        }

        .gov-btn-secondary:hover {
            border-color: var(--azul-institucional);
            color: var(--azul-institucional);
            background: #EEF2FF;
            transform: translateY(-2px);
        }

        .gov-btn-secondary i {
            font-size: 16px;
        }

        .gov-landing-info {
            margin-top: 24px;
            padding: 16px;
            background: var(--gris-fondo);
            border-radius: 8px;
            display: flex;
            align-items: center;
            gap: 12px;
            text-align: left;
        }

        .gov-landing-info i {
            color: var(--azul-institucional);
            font-size: 20px;
        }

        .gov-landing-info-text {
            font-size: 13px;
            color: var(--gris-oscuro);
            font-weight: 600;
            line-height: 1.5;
        }

        /* ========== FOOTER ========== */
        .gov-landing-footer {
            text-align: center;
            padding: 20px;
            color: var(--gris-medio);
            font-size: 12px;
            font-weight: 600;
            background: var(--blanco);
            border-top: 1px solid var(--gris-claro);
        }

        .gov-landing-footer strong {
            color: var(--azul-institucional);
        }

        .gov-landing-footer i {
            color: var(--rojo);
            margin: 0 4px;
        }

        /* ========== RESPONSIVE ========== */
        @media (max-width: 480px) {
            .gov-landing-header,
            .gov-landing-body {
                padding-left: 24px;
                padding-right: 24px;
            }
            
            .gov-landing-escudo {
                width: 64px;
                height: 64px;
                font-size: 26px;
            }
            
            .gov-landing-header h1 {
                font-size: 18px;
            }
        }
    </style>
</head>
<body>

    <!-- ========== HEADER INSTITUCIONAL ========== -->
    <header class="gov-header">
        <div class="gov-header-top"></div>
        <div class="gov-header-content">
            <div class="gov-logo">
                <div class="gov-escudo">
                    <i class="fas fa-landmark"></i>
                </div>
                <div class="gov-brand">
                    <span class="gov-brand-title">Registraduría Municipal de Nobsa</span>
                    <span class="gov-brand-subtitle">Gobierno de Colombia</span>
                </div>
            </div>
        </div>
    </header>

    <!-- ========== MAIN LANDING ========== -->
    <main class="gov-landing-main">
        
        <div class="gov-landing-card">
            <!-- Card Header -->
            <div class="gov-landing-header">
                <div class="gov-landing-escudo">
                    <i class="fas fa-landmark"></i>
                </div>
                <h1>Registraduría Municipal de Nobsa</h1>
                <p>Sistema de Gestión de Votantes y Documentos</p>
            </div>

            <!-- Card Body -->
            <div class="gov-landing-body">
                <div class="gov-landing-divider">Seleccione una opción</div>
                
                <a href="consulta" class="gov-btn gov-btn-primary">
                    <i class="fas fa-search"></i> Consultar mi Mesa de Votación
                </a>
                
                <a href="admin" class="gov-btn gov-btn-secondary">
                    <i class="fas fa-lock"></i> Acceso Administrativo
                </a>

                <div class="gov-landing-info">
                    <i class="fas fa-info-circle"></i>
                    <span class="gov-landing-info-text">
                        Los ciudadanos pueden consultar su mesa de votación sin necesidad de iniciar sesión.
                    </span>
                </div>
            </div>
        </div>

    </main>

    <!-- ========== FOOTER ========== -->
    <footer class="gov-landing-footer">
        <strong>Registraduría Nacional del Estado Civil</strong> <i class="fas fa-heart"></i> Municipio de Nobsa, Boyacá
    </footer>

</body>
</html>