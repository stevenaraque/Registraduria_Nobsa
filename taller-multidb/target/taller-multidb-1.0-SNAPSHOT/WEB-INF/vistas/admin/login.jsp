<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Registraduría Municipal de Nobsa — Acceso Administrativo</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <link href="https://fonts.googleapis.com/css2?family=Nunito+Sans:wght@400;600;700;800&display=swap" rel="stylesheet">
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

        /* ========== MAIN LOGIN ========== */
        .gov-login-main {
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

        /* ========== LOGIN CARD ========== */
        .gov-login-card {
            background: var(--blanco);
            width: 100%;
            max-width: 440px;
            border-radius: 12px;
            box-shadow: 0 10px 40px rgba(0,0,0,0.08);
            overflow: hidden;
            animation: slideUp 0.5s ease;
            position: relative;
        }

        @keyframes slideUp {
            from { opacity: 0; transform: translateY(30px); }
            to { opacity: 1; transform: translateY(0); }
        }

        .gov-login-header {
            background: var(--azul-institucional);
            padding: 35px 40px 30px;
            text-align: center;
            position: relative;
            overflow: hidden;
        }

        .gov-login-header::after {
            content: '';
            position: absolute;
            bottom: 0;
            left: 0;
            right: 0;
            height: 3px;
            background: linear-gradient(to right, var(--amarillo) 33%, var(--azul-bandeja) 33%, var(--azul-bandeja) 66%, var(--rojo) 66%);
        }

        .gov-login-avatar {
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

        .gov-login-header h2 {
            color: var(--blanco);
            font-size: 20px;
            font-weight: 800;
            margin-bottom: 6px;
        }

        .gov-login-header p {
            color: rgba(255,255,255,0.8);
            font-size: 13px;
            font-weight: 600;
        }

        .gov-login-body {
            padding: 35px 40px;
        }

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
            font-size: 16px;
            transition: color 0.3s;
        }

        .gov-form-group input {
            width: 100%;
            padding: 14px 16px 14px 46px;
            border: 2px solid var(--gris-claro);
            border-radius: 10px;
            font-size: 14px;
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

        .gov-btn-login {
            width: 100%;
            background: var(--azul-institucional);
            color: var(--blanco);
            border: none;
            padding: 14px;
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
            margin-top: 10px;
        }

        .gov-btn-login:hover {
            background: var(--azul-oscuro);
            transform: translateY(-2px);
            box-shadow: 0 6px 20px rgba(0,51,102,0.35);
        }

        .gov-btn-login:active {
            transform: translateY(0);
        }

        .gov-login-footer {
            text-align: center;
            padding: 0 40px 30px;
        }

        .gov-login-divider {
            display: flex;
            align-items: center;
            gap: 12px;
            margin-bottom: 20px;
            color: var(--gris-medio);
            font-size: 12px;
            font-weight: 700;
            text-transform: uppercase;
            letter-spacing: 0.5px;
        }

        .gov-login-divider::before,
        .gov-login-divider::after {
            content: '';
            flex: 1;
            height: 1px;
            background: var(--gris-claro);
        }

        .gov-btn-public {
            display: inline-flex;
            align-items: center;
            gap: 8px;
            color: var(--azul-institucional);
            text-decoration: none;
            font-size: 14px;
            font-weight: 700;
            padding: 10px 20px;
            border-radius: 25px;
            border: 2px solid var(--gris-claro);
            transition: all 0.3s;
        }

        .gov-btn-public:hover {
            border-color: var(--azul-institucional);
            background: #EEF2FF;
        }

        /* ========== FOOTER INSTITUCIONAL ========== */
        .gov-login-page-footer {
            text-align: center;
            padding: 20px;
            color: var(--gris-medio);
            font-size: 12px;
            font-weight: 600;
        }

        .gov-login-page-footer i {
            color: var(--rojo);
            margin: 0 4px;
        }

        /* ========== RESPONSIVE ========== */
        @media (max-width: 480px) {
            .gov-login-body,
            .gov-login-header,
            .gov-login-footer {
                padding-left: 24px;
                padding-right: 24px;
            }
            
            .gov-login-header h2 {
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
            <a href="<%= request.getContextPath() %>/" class="gov-logo">
                <div class="gov-escudo">
                    <i class="fas fa-landmark"></i>
                </div>
                <div class="gov-brand">
                    <span class="gov-brand-title">Registraduría Municipal de Nobsa</span>
                    <span class="gov-brand-subtitle">Sistema Administrativo — Gobierno de Colombia</span>
                </div>
            </a>
        </div>
    </header>

    <!-- ========== MAIN LOGIN ========== -->
    <main class="gov-login-main">
        
        <div class="gov-login-card">
            <!-- Card Header -->
            <div class="gov-login-header">
                <div class="gov-login-avatar">
                    <i class="fas fa-user-shield"></i>
                </div>
                <h2>Acceso Administrativo</h2>
                <p>Ingrese sus credenciales para continuar</p>
            </div>

            <!-- Card Body -->
            <div class="gov-login-body">
                <!-- 
                    CORREGIDO: action apunta a la misma URL del Servlet (/admin/login)
                    y los name de los inputs coinciden con lo que espera el Servlet
                -->
                <form action="login" method="post">
                    
                    <!-- Campo Usuario -->
                    <div class="gov-form-group">
                        <label for="username">Usuario</label>
                        <div class="gov-input-wrapper">
                            <input type="text" id="username" name="username" 
                                   required placeholder="Nombre de usuario" 
                                   autofocus autocomplete="username">
                            <i class="fas fa-user"></i>
                        </div>
                    </div>

                    <!-- Campo Contraseña -->
                    <div class="gov-form-group">
                        <label for="password">Contraseña</label>
                        <div class="gov-input-wrapper">
                            <input type="password" id="password" name="password" 
                                   required placeholder="••••••••"
                                   autocomplete="current-password">
                            <i class="fas fa-lock"></i>
                        </div>
                    </div>

                    <!-- Botón Submit -->
                    <button type="submit" class="gov-btn-login">
                        <i class="fas fa-sign-in-alt"></i> Ingresar al Sistema
                    </button>
                </form>
            </div>

            <!-- Card Footer -->
            <div class="gov-login-footer">
                <div class="gov-login-divider">o</div>
                <a href="<%= request.getContextPath() %>/consulta" class="gov-btn-public">
                    <i class="fas fa-globe"></i> Ir a Consulta Pública
                </a>
            </div>
        </div>

    </main>

    <!-- ========== FOOTER ========== -->
    <footer class="gov-login-page-footer">
        Registraduría Municipal de Nobsa <i class="fas fa-heart"></i> Gobierno de Colombia
    </footer>

    <!-- SweetAlert para errores -->
    <script>
        <% 
            String errorMsg = (String) request.getAttribute("error");
            if (errorMsg != null) { 
        %>
        Swal.fire({
            title: 'Acceso Denegado',
            text: '<%= errorMsg.replace("'", "\\'") %>',
            icon: 'error',
            confirmButtonColor: '#DC2626',
            confirmButtonText: 'Entendido'
        });
        <% } %>
    </script>

</body>
</html>