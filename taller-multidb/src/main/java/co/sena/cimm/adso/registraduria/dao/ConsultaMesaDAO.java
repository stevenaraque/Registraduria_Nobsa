package co.sena.cimm.adso.registraduria.dao;

import co.sena.cimm.adso.registraduria.model.Ciudadano;
import co.sena.cimm.adso.registraduria.model.MesaVotacion;
import co.sena.cimm.adso.registraduria.model.ZonaVotacion;
import co.sena.cimm.adso.registraduria.model.Ciudad;
import java.util.List;
import java.util.Optional;

/**
 * DAO para consultas electorales (solo lectura).
 * Maneja JOINs complejos entre ciudadanos, mesas, zonas y ciudades.
 */
public interface ConsultaMesaDAO {
    
    /**
     * Busca la informacion completa de votacion de un ciudadano por su cedula.
     * JOIN de 4 tablas: ciudadanos → mesas_votacion → zonas_votacion → ciudades
     * 
     * @param numeroDocumento cedula del ciudadano
     * @return Optional con datos completos o vacio si no tiene mesa asignada
     */
    Optional<InformacionVotacionDTO> buscarPorDocumento(String numeroDocumento) throws Exception;
    
    /**
     * Lista todas las mesas de una zona especifica.
     * @param idZona ID de la zona
     * @return lista de mesas ordenadas por numero
     */
    List<MesaVotacion> listarMesasPorZona(int idZona) throws Exception;
    
    /**
     * Lista todas las zonas de una ciudad especifica.
     * @param idCiudad ID de la ciudad
     * @return lista de zonas con sus puestos de votacion
     */
    List<ZonaVotacion> listarZonasPorCiudad(int idCiudad) throws Exception;
    
    /**
     * Lista todas las ciudades disponibles.
     */
    List<Ciudad> listarCiudades() throws Exception;
    
    /**
     * DTO interno para resultado del JOIN de 4 tablas.
     * Contiene toda la info que necesita el votante.
     */
    class InformacionVotacionDTO {
        private Ciudadano ciudadano;
        private Ciudad ciudad;
        private ZonaVotacion zona;
        private MesaVotacion mesa;
        
        // Getters y Setters
        public Ciudadano getCiudadano() { return ciudadano; }
        public void setCiudadano(Ciudadano ciudadano) { this.ciudadano = ciudadano; }
        
        public Ciudad getCiudad() { return ciudad; }
        public void setCiudad(Ciudad ciudad) { this.ciudad = ciudad; }
        
        public ZonaVotacion getZona() { return zona; }
        public void setZona(ZonaVotacion zona) { this.zona = zona; }
        
        public MesaVotacion getMesa() { return mesa; }
        public void setMesa(MesaVotacion mesa) { this.mesa = mesa; }
        
        /**
         * Metodo util para la vista: verifica si el ciudadano tiene mesa asignada.
         */
        public boolean tieneMesaAsignada() {
            return mesa != null && zona != null && ciudad != null;
        }
    }
}