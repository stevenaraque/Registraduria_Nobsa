package co.sena.cimm.adso.registraduria.dao;

import co.sena.cimm.adso.registraduria.model.DocumentoExpedido;
import java.util.List;

/**
 * DAO especifico para Documentos Expedidos.
 */
public interface DocumentoExpedidoDAO extends GenericDAO<DocumentoExpedido> {
    
    /**
     * Lista todos los documentos de un ciudadano especifico.
     * @param idCiudadano ID del ciudadano
     * @return lista de documentos ordenados por fecha
     */
    List<DocumentoExpedido> listarPorCiudadano(int idCiudadano) throws Exception;
    
    /**
     * Lista todos los documentos con JOIN para mostrar nombre del ciudadano.
     * Usado en el listado global del administrador.
     * @return lista con datos completos incluyendo nombreCiudadano
     */
    List<DocumentoExpedido> listarTodosConNombreCiudadano() throws Exception;
    
    /**
     * Cambia el estado de un documento (vigente → vencido → cancelado).
     * @param idDocumento ID del documento
     * @param nuevoEstado nuevo estado a asignar
     */
    void cambiarEstado(int idDocumento, String nuevoEstado) throws Exception;
    
    /**
     * Verifica si ya existe un numero de serie (para validar unicidad).
     * @param numeroSerie numero de serie a verificar
     * @return true si ya existe, false si esta disponible
     */
    boolean existeNumeroSerie(String numeroSerie) throws Exception;
    
    int contarTotal() throws Exception;
}