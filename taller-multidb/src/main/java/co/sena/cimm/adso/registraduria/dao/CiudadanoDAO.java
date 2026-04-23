package co.sena.cimm.adso.registraduria.dao;

import co.sena.cimm.adso.registraduria.model.Ciudadano;
import java.util.List;

/**
 * DAO especifico para Ciudadano.
 * Extiende CRUD generico y agrega busquedas especificas.
 */
public interface CiudadanoDAO extends GenericDAO<Ciudadano> {
    
    /**
     * Busca ciudadano por numero de documento (cédula).
     * Usado en la consulta publica de votante.
     * @param numeroDocumento la cedula a buscar
     * @return Ciudadano o null si no existe
     */
    Ciudadano buscarPorDocumento(String numeroDocumento) throws Exception;
    
    /**
     * Verifica si un ciudadano tiene documentos expedidos asociados.
     * Importante para validar antes de eliminar (integridad referencial).
     * @param idCiudadano ID del ciudadano
     * @return true si tiene documentos, false si no
     */
    boolean tieneDocumentos(int idCiudadano) throws Exception;
    
    /**
     * Busca ciudadanos por nombre o apellido (para busqueda en admin).
     * @param criterio texto a buscar
     * @return lista de ciudadanos coincidentes
     */
    List<Ciudadano> buscarPorNombre(String criterio) throws Exception;
    
    int contarTotal() throws Exception;
    
   
}