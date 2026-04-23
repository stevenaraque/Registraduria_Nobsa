package co.sena.cimm.adso.registraduria.dao;

import co.sena.cimm.adso.registraduria.model.ZonaVotacion;
import java.util.List;

public interface ZonaVotacionDAO extends GenericDAO<ZonaVotacion> {
    
    /**
     * Lista zonas de una ciudad específica.
     */
    List<ZonaVotacion> listarPorCiudad(int idCiudad) throws Exception;
    
    /**
     * Busca por nombre de zona (para filtrar en admin).
     */
    List<ZonaVotacion> buscarPorNombre(String nombre) throws Exception;
    
    int contarTotal() throws Exception;
    
    boolean tieneMesasAsignadas(int idZona) throws Exception;
}