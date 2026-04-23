package co.sena.cimm.adso.registraduria.dao;

import java.util.List;

/**
 * Interfaz generica CRUD para cualquier entidad.
 * Elimina codigo repetido entre los diferentes DAOs.
 */
public interface GenericDAO<T> {
    
    /**
     * Inserta una nueva entidad y retorna el ID generado.
     */
    int insertar(T entidad) throws Exception;
    
    /**
     * Actualiza una entidad existente.
     */
    void actualizar(T entidad) throws Exception;
    
    /**
     * Elimina una entidad por su ID.
     */
    void eliminar(int id) throws Exception;
    
    /**
     * Busca una entidad por su ID.
     * @return la entidad o null si no existe
     */
    T buscarPorId(int id) throws Exception;
    
    /**
     * Lista todas las entidades.
     */
    List<T> listarTodos() throws Exception;
}