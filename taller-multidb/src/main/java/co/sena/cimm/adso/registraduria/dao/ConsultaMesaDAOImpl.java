package co.sena.cimm.adso.registraduria.dao;

import co.sena.cimm.adso.registraduria.config.ConnectionFactory;
import co.sena.cimm.adso.registraduria.model.Ciudad;
import co.sena.cimm.adso.registraduria.model.Ciudadano;
import co.sena.cimm.adso.registraduria.model.MesaVotacion;
import co.sena.cimm.adso.registraduria.model.ZonaVotacion;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;
import java.util.Optional;

public class ConsultaMesaDAOImpl implements ConsultaMesaDAO {
    
    @Override
    public Optional<InformacionVotacionDTO> buscarPorDocumento(String numeroDocumento) throws Exception {
        // JOIN de 4 tablas: ciudadanos → mesas_votacion → zonas_votacion → ciudades
        String sql = "SELECT " +
                     "  c.id as cid, c.numero_documento, c.nombres, c.apellidos, " +
                     "  ci.id as ciudad_id, ci.nombre as ciudad_nombre, ci.departamento, ci.codigo_dane, " +
                     "  z.id as zona_id, z.nombre_zona, z.puesto_votacion, z.direccion, " +
                     "  m.id as mesa_id, m.numero_mesa, m.capacidad " +
                     "FROM ciudadanos c " +
                     "LEFT JOIN mesas_votacion m ON c.id_mesa = m.id " +
                     "LEFT JOIN zonas_votacion z ON m.id_zona = z.id " +
                     "LEFT JOIN ciudades ci ON z.id_ciudad = ci.id " +
                     "WHERE c.numero_documento = ?";
        
        try (Connection conn = ConnectionFactory.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            
            ps.setString(1, numeroDocumento);
            
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    InformacionVotacionDTO dto = new InformacionVotacionDTO();
                    
                    // Mapear Ciudadano
                    Ciudadano ciudadano = new Ciudadano();
                    ciudadano.setId(rs.getInt("cid"));
                    ciudadano.setNumeroDocumento(rs.getString("numero_documento"));
                    ciudadano.setNombres(rs.getString("nombres"));
                    ciudadano.setApellidos(rs.getString("apellidos"));
                    dto.setCiudadano(ciudadano);
                    
                    // Verificar si tiene mesa asignada (puede ser NULL)
                    if (rs.getObject("mesa_id") != null) {
                        // Mapear Ciudad
                        Ciudad ciudad = new Ciudad();
                        ciudad.setId(rs.getInt("ciudad_id"));
                        ciudad.setNombre(rs.getString("ciudad_nombre"));
                        ciudad.setDepartamento(rs.getString("departamento"));
                        ciudad.setCodigoDane(rs.getString("codigo_dane"));
                        dto.setCiudad(ciudad);
                        
                        // Mapear Zona
                        ZonaVotacion zona = new ZonaVotacion();
                        zona.setId(rs.getInt("zona_id"));
                        zona.setNombreZona(rs.getString("nombre_zona"));
                        zona.setPuestoVotacion(rs.getString("puesto_votacion"));
                        zona.setDireccion(rs.getString("direccion"));
                        dto.setZona(zona);
                        
                        // Mapear Mesa
                        MesaVotacion mesa = new MesaVotacion();
                        mesa.setId(rs.getInt("mesa_id"));
                        mesa.setNumeroMesa(rs.getInt("numero_mesa"));
                        mesa.setCapacidad(rs.getInt("capacidad"));
                        dto.setMesa(mesa);
                    } else {
                        // No tiene mesa asignada
                        dto.setCiudad(null);
                        dto.setZona(null);
                        dto.setMesa(null);
                    }
                    
                    return Optional.of(dto);
                }
            }
        }
        // Ciudadano no existe en la base de datos
        return Optional.empty();
    }
    
    @Override
    public List<MesaVotacion> listarMesasPorZona(int idZona) throws Exception {
        List<MesaVotacion> lista = new ArrayList<>();
        String sql = "SELECT * FROM mesas_votacion WHERE id_zona = ? ORDER BY numero_mesa";
        
        try (Connection conn = ConnectionFactory.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            
            ps.setInt(1, idZona);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    MesaVotacion m = new MesaVotacion();
                    m.setId(rs.getInt("id"));
                    m.setIdZona(rs.getInt("id_zona"));
                    m.setNumeroMesa(rs.getInt("numero_mesa"));
                    m.setCapacidad(rs.getInt("capacidad"));
                    lista.add(m);
                }
            }
        }
        return lista;
    }
    
    @Override
    public List<ZonaVotacion> listarZonasPorCiudad(int idCiudad) throws Exception {
        List<ZonaVotacion> lista = new ArrayList<>();
        String sql = "SELECT * FROM zonas_votacion WHERE id_ciudad = ? ORDER BY nombre_zona";
        
        try (Connection conn = ConnectionFactory.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            
            ps.setInt(1, idCiudad);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    ZonaVotacion z = new ZonaVotacion();
                    z.setId(rs.getInt("id"));
                    z.setIdCiudad(rs.getInt("id_ciudad"));
                    z.setNombreZona(rs.getString("nombre_zona"));
                    z.setPuestoVotacion(rs.getString("puesto_votacion"));
                    z.setDireccion(rs.getString("direccion"));
                    lista.add(z);
                }
            }
        }
        return lista;
    }
    
    @Override
    public List<Ciudad> listarCiudades() throws Exception {
        List<Ciudad> lista = new ArrayList<>();
        String sql = "SELECT * FROM ciudades ORDER BY nombre";
        
        try (Connection conn = ConnectionFactory.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            
            while (rs.next()) {
                Ciudad c = new Ciudad();
                c.setId(rs.getInt("id"));
                c.setNombre(rs.getString("nombre"));
                c.setDepartamento(rs.getString("departamento"));
                c.setCodigoDane(rs.getString("codigo_dane"));
                lista.add(c);
            }
        }
        return lista;
    }
}