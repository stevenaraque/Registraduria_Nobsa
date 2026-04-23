package co.sena.cimm.adso.registraduria.dao;

import co.sena.cimm.adso.registraduria.config.ConnectionFactory;
import co.sena.cimm.adso.registraduria.model.DocumentoExpedido;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class DocumentoExpedidoDAOImpl implements DocumentoExpedidoDAO {
    
    @Override
    public int insertar(DocumentoExpedido d) throws Exception {
        String sql = "INSERT INTO documentos_expedidos (id_ciudadano, tipo_documento, " +
                     "numero_serie, fecha_expedicion, fecha_vencimiento, estado, observaciones) " +
                     "VALUES (?, ?, ?, ?, ?, ?, ?)";
        
        try (Connection conn = ConnectionFactory.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {
            
            ps.setInt(1, d.getIdCiudadano());
            ps.setString(2, d.getTipoDocumento());
            ps.setString(3, d.getNumeroSerie());
            ps.setDate(4, Date.valueOf(d.getFechaExpedicion()));
            
            // Fecha vencimiento puede ser null
            if (d.getFechaVencimiento() != null) {
                ps.setDate(5, Date.valueOf(d.getFechaVencimiento()));
            } else {
                ps.setNull(5, Types.DATE);
            }
            
            ps.setString(6, d.getEstado());
            ps.setString(7, d.getObservaciones());
            
            ps.executeUpdate();
            
            try (ResultSet rs = ps.getGeneratedKeys()) {
                if (rs.next()) {
                    return rs.getInt(1);
                }
            }
        }
        return -1;
    }
    
    @Override
    public void actualizar(DocumentoExpedido d) throws Exception {
        String sql = "UPDATE documentos_expedidos SET tipo_documento=?, numero_serie=?, " +
                     "fecha_expedicion=?, fecha_vencimiento=?, estado=?, observaciones=? " +
                     "WHERE id=?";
        
        try (Connection conn = ConnectionFactory.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            
            ps.setString(1, d.getTipoDocumento());
            ps.setString(2, d.getNumeroSerie());
            ps.setDate(3, Date.valueOf(d.getFechaExpedicion()));
            
            if (d.getFechaVencimiento() != null) {
                ps.setDate(4, Date.valueOf(d.getFechaVencimiento()));
            } else {
                ps.setNull(4, Types.DATE);
            }
            
            ps.setString(5, d.getEstado());
            ps.setString(6, d.getObservaciones());
            ps.setInt(7, d.getId());
            
            ps.executeUpdate();
        }
    }
    
    @Override
    public void eliminar(int id) throws Exception {
        String sql = "DELETE FROM documentos_expedidos WHERE id=?";
        try (Connection conn = ConnectionFactory.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, id);
            ps.executeUpdate();
        }
    }
    
    @Override
    public DocumentoExpedido buscarPorId(int id) throws Exception {
        String sql = "SELECT * FROM documentos_expedidos WHERE id=?";
        try (Connection conn = ConnectionFactory.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            
            ps.setInt(1, id);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return mapearResultSet(rs);
                }
            }
        }
        return null;
    }
    
@Override
public int contarTotal() throws Exception {
    String sql = "SELECT COUNT(*) FROM documentos_expedidos";
    try (Connection conn = ConnectionFactory.getConnection();
         PreparedStatement ps = conn.prepareStatement(sql);
         ResultSet rs = ps.executeQuery()) {
        if (rs.next()) {
            return rs.getInt(1);
        }
    }
    return 0;
}
    
    @Override
    public List<DocumentoExpedido> listarTodos() throws Exception {
        List<DocumentoExpedido> lista = new ArrayList<>();
        String sql = "SELECT * FROM documentos_expedidos ORDER BY fecha_expedicion DESC";
        
        try (Connection conn = ConnectionFactory.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            
            while (rs.next()) {
                lista.add(mapearResultSet(rs));
            }
        }
        return lista;
    }
    
    @Override
    public List<DocumentoExpedido> listarPorCiudadano(int idCiudadano) throws Exception {
        List<DocumentoExpedido> lista = new ArrayList<>();
        String sql = "SELECT * FROM documentos_expedidos WHERE id_ciudadano=? " +
                     "ORDER BY fecha_expedicion DESC";
        
        try (Connection conn = ConnectionFactory.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            
            ps.setInt(1, idCiudadano);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    lista.add(mapearResultSet(rs));
                }
            }
        }
        return lista;
    }
    
    @Override
    public List<DocumentoExpedido> listarTodosConNombreCiudadano() throws Exception {
        List<DocumentoExpedido> lista = new ArrayList<>();
        String sql = "SELECT d.*, c.nombres, c.apellidos, c.numero_documento " +
                     "FROM documentos_expedidos d " +
                     "INNER JOIN ciudadanos c ON d.id_ciudadano = c.id " +
                     "ORDER BY d.fecha_expedicion DESC";
        
        try (Connection conn = ConnectionFactory.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            
            while (rs.next()) {
                DocumentoExpedido doc = mapearResultSet(rs);
                // Campos extras del JOIN
                doc.setNombreCiudadano(rs.getString("nombres") + " " + rs.getString("apellidos"));
                lista.add(doc);
            }
        }
        return lista;
    }
    
    @Override
    public void cambiarEstado(int idDocumento, String nuevoEstado) throws Exception {
        String sql = "UPDATE documentos_expedidos SET estado=? WHERE id=?";
        try (Connection conn = ConnectionFactory.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, nuevoEstado);
            ps.setInt(2, idDocumento);
            ps.executeUpdate();
        }
    }
    
    @Override
    public boolean existeNumeroSerie(String numeroSerie) throws Exception {
        String sql = "SELECT COUNT(*) FROM documentos_expedidos WHERE numero_serie=?";
        try (Connection conn = ConnectionFactory.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            
            ps.setString(1, numeroSerie);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return rs.getInt(1) > 0;
                }
            }
        }
        return false;
    }
    
    private DocumentoExpedido mapearResultSet(ResultSet rs) throws SQLException {
        DocumentoExpedido d = new DocumentoExpedido();
        d.setId(rs.getInt("id"));
        d.setIdCiudadano(rs.getInt("id_ciudadano"));
        d.setTipoDocumento(rs.getString("tipo_documento"));
        d.setNumeroSerie(rs.getString("numero_serie"));
        d.setFechaExpedicion(rs.getDate("fecha_expedicion").toLocalDate());
        
        Date fechaVen = rs.getDate("fecha_vencimiento");
        if (fechaVen != null) {
            d.setFechaVencimiento(fechaVen.toLocalDate());
        }
        
        d.setEstado(rs.getString("estado"));
        d.setObservaciones(rs.getString("observaciones"));
        
        return d;
    }
}