package co.sena.cimm.adso.registraduria.dao;

import co.sena.cimm.adso.registraduria.model.MesaVotacion;
import java.util.List;

public interface MesaVotacionDAO extends GenericDAO<MesaVotacion> {

    /**
     * Lista mesas de una zona específica.
     */
    List<MesaVotacion> listarPorZona(int idZona) throws Exception;

    /**
     * Cuenta cuántos ciudadanos están asignados a una mesa. Útil para verificar
     * capacidad.
     */
    int contarCiudadanosEnMesa(int idMesa) throws Exception;

    /**
     * Busca mesas disponibles (con capacidad > ciudadanos asignados).
     */
    List<MesaVotacion> listarMesasDisponiblesPorZona(int idZona) throws Exception;

    int contarTotal() throws Exception;

    int contarMesasDisponibles() throws Exception; // Con capacidad > 0
    boolean tieneCiudadanosAsignados(int idMesa) throws Exception;
}
