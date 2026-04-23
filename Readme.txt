================================================================================
REGISTRADURÍA MUNICIPAL DE NOBSA
Sistema de Gestión de Votantes y Documentos
================================================================================

AUTOR
--------------------------------------------------------------------------------
Nombre: Steven Alejandro Araque Castro
Programa: Tecnólogo en Análisis y Desarrollo de Sistemas de Información
Ficha: 3171062
Centro de Formación: SENA CIMM - Duitama, Boyacá
Fecha: Abril 2026

MOTORES DE BASE DE DATOS SOPORTADOS
--------------------------------------------------------------------------------
1. PostgreSQL (PRINCIPAL) - Recomendado para producción
2. Supabase (SECUNDARIO) - Despliegue en nube
3. SQLite (LOCAL) - Demostraciones sin servidor

JUSTIFICACIÓN TÉCNICA DEL MOTOR PRINCIPAL
--------------------------------------------------------------------------------
Elegí PostgreSQL como motor principal por las siguientes razones técnicas:

• Robustez y cumplimiento ACID: Garantiza integridad de datos civiles críticos
• Estándar institucional: Ampliamente adoptado en entidades gubernamentales 
  colombianas (Registraduría, DIAN, etc.)
• Concurrencia: Maneja múltiples operaciones simultáneas sin corrupción de datos
• Escalabilidad: Permite migrar a arquitecturas más grandes sin cambiar motor
• Soporte nativo JSON: Facilita extensiones futuras del sistema

Los motores alternativos (Supabase y SQLite) demuestran la arquitectura 
multi-base implementada mediante el patrón Strategy en ConnectionFactory,
permitiendo cambiar de motor editando únicamente db.properties sin 
modificar código Java.

REQUISITOS DEL SISTEMA
--------------------------------------------------------------------------------
• Java JDK 17 o superior
• Apache Tomcat 9.0 o superior
• Maven 3.8+ (para compilación)
• PostgreSQL 14+ (si usa motor principal)
• Navegador web moderno (Chrome, Firefox, Edge)

INSTRUCCIONES DE INSTALACIÓN Y EJECUCIÓN
--------------------------------------------------------------------------------

1. CONFIGURAR BASE DE DATOS (PostgreSQL)

   a) Crear base de datos:
      CREATE DATABASE registraduria_nobsa;
   
   b) Ejecutar script de inicialización:
      \i sql/registraduria_postgresql.sql

2. CONFIGURAR CONEXIÓN

   Editar el archivo db.properties en src/main/resources:
   
   db.engine=postgresql
   
   postgresql.url=jdbc:postgresql://localhost:5432/registraduria_nobsa
   postgresql.user=tu_usuario
   postgresql.password=tu_contraseña

   O usar archivo externo en: C:\Users\[usuario]\registraduria\db.properties

3. COMPILAR Y DESPLEGAR

   mvn clean package
   
   Copiar target/registraduria.war a webapps/ de Tomcat
   
   O usar Manager de Tomcat para despliegue

4. ACCESO AL SISTEMA

   Panel Admin: http://localhost:8080/registraduria/admin
   Usuario: admin
   Contraseña: admin123
   
   Consulta Pública: http://localhost:8080/registraduria/consulta

CAMBIO DE MOTOR DE BASE DE DATOS
--------------------------------------------------------------------------------
Para cambiar a otro motor sin reiniciar Tomcat:

1. Editar db.properties y cambiar db.engine=[sqlite|supabase|postgresql]
2. Guardar archivo
3. Recargar aplicación desde Tomcat Manager (Undeploy/Deploy)
   O esperar auto-detección si usa archivo externo

ESTRUCTURA DEL PROYECTO
--------------------------------------------------------------------------------
src/main/
├── java/co/sena/cimm/adso/registraduria/
│   ├── config/         # ConnectionFactory y estrategias de conexión
│   ├── controller/     # Servlets (MVC - Controladores)
│   ├── dao/            # Interfaces e implementaciones DAO
│   ├── filter/         # Filtros de seguridad (AdminFilter)
│   ├── model/          # POJOs (Ciudadano, Documento, Zona, Mesa, Ciudad)
│   └── util/           # Utilidades (Validaciones, etc.)
├── resources/
│   ├── db.properties   # Configuración de conexión
│   └── sql/            # Scripts de base de datos
└── webapp/
    ├── WEB-INF/vistas/ # JSPs (admin, consulta, includes)
    ├── resources/        # CSS, JS, imágenes
    └── WEB-INF/web.xml   # Configuración de servlets

CARACTERÍSTICAS IMPLEMENTADAS
--------------------------------------------------------------------------------
✓ Arquitectura MVC con DAO pattern
✓ Multi-base de datos (PostgreSQL, Supabase, SQLite)
✓ Seguridad por roles (Administrador y Votante)
✓ Integridad referencial (no eliminar con dependencias)
✓ Diseño institucional gov.co (azul #003366, sin gradientes)
✓ Transacciones POST/Redirect/GET
✓ UTF-8 en todas las operaciones
✓ reCAPTCHA en consulta pública
✓ Reporte de documentos con estados (Vigente, Vencido, Cancelado)

NOTAS PARA EL EVALUADOR
--------------------------------------------------------------------------------
• El sistema incluye datos de prueba del ejercicio (5 ciudadanos de Nobsa)
• Para demostración de multi-DB: cambiar db.engine y recargar aplicación
• El InitServlet crea automáticamente tablas y datos en SQLite
• Todos los DAOs usan PreparedStatement (cero concatenación SQL)

================================================================================