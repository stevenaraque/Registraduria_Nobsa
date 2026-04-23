package co.sena.cimm.adso.registraduria.config;

import java.sql.Connection;
import java.sql.SQLException;

/**
 * Estrategia de conexion a base de datos.
 * Patron Strategy: permite cambiar entre PostgreSQL, Supabase, SQLite
 * sin modificar el codigo de los DAOs.
 */
public interface DatabaseConnection {
    
    /**
     * Obtiene una conexion activa al motor configurado.
     * @return Connection lista para usar
     * @throws SQLException si hay error de conexion
     */
    Connection getConnection() throws SQLException;
    
    /**
     * Nombre del motor para logs y auditoria.
     * @return String identificando el motor (ej: "PostgreSQL", "Supabase")
     */
    String getEngineName();
    
    /**
     * Valida si la conexion sigue activa.
     */
    default boolean isValid(Connection conn) throws SQLException {
        return conn != null && !conn.isClosed();
    }
}