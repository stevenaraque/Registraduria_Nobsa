package co.sena.cimm.adso.registraduria.dao;

import co.sena.cimm.adso.registraduria.config.ConnectionFactory;
import co.sena.cimm.adso.registraduria.model.ZonaVotacion;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class ZonaVotacionDAOImpl implements ZonaVotacionDAO {

    @Override
    public int insertar(ZonaVotacion z) throws Exception {
        String sql = "INSERT INTO zonas_votacion (id_ciudad, nombre_zona, puesto_votacion, direccion) "
                + "VALUES (?, ?, ?, ?)";

        try (Connection conn = ConnectionFactory.getConnection(); PreparedStatement ps = conn.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {

            ps.setInt(1, z.getIdCiudad());
            ps.setString(2, z.getNombreZona());
            ps.setString(3, z.getPuestoVotacion());
            ps.setString(4, z.getDireccion());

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
    public void actualizar(ZonaVotacion z) throws Exception {
        String sql = "UPDATE zonas_votacion SET id_ciudad=?, nombre_zona=?, "
                + "puesto_votacion=?, direccion=? WHERE id=?";

        try (Connection conn = ConnectionFactory.getConnection(); PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setInt(1, z.getIdCiudad());
            ps.setString(2, z.getNombreZona());
            ps.setString(3, z.getPuestoVotacion());
            ps.setString(4, z.getDireccion());
            ps.setInt(5, z.getId());

            ps.executeUpdate();
        }
    }

    @Override
    public void eliminar(int id) throws Exception {
        // Verificar que no tenga mesas asociadas
        if (tieneMesas(id)) {
            throw new SQLException("No se puede eliminar: la zona tiene mesas de votación asociadas");
        }

        String sql = "DELETE FROM zonas_votacion WHERE id=?";
        try (Connection conn = ConnectionFactory.getConnection(); PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, id);
            ps.executeUpdate();
        }
    }

    private boolean tieneMesas(int idZona) throws Exception {
        String sql = "SELECT COUNT(*) FROM mesas_votacion WHERE id_zona=?";
        try (Connection conn = ConnectionFactory.getConnection(); PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, idZona);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return rs.getInt(1) > 0;
                }
            }
        }
        return false;
    }

    @Override
    public ZonaVotacion buscarPorId(int id) throws Exception {
        String sql = "SELECT * FROM zonas_votacion WHERE id=?";
        try (Connection conn = ConnectionFactory.getConnection(); PreparedStatement ps = conn.prepareStatement(sql)) {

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
    public List<ZonaVotacion> listarTodos() throws Exception {
        List<ZonaVotacion> lista = new ArrayList<>();
        String sql = "SELECT * FROM zonas_votacion ORDER BY nombre_zona";

        try (Connection conn = ConnectionFactory.getConnection(); PreparedStatement ps = conn.prepareStatement(sql); ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                lista.add(mapearResultSet(rs));
            }
        }
        return lista;
    }

    @Override
    public List<ZonaVotacion> listarPorCiudad(int idCiudad) throws Exception {
        List<ZonaVotacion> lista = new ArrayList<>();
        String sql = "SELECT * FROM zonas_votacion WHERE id_ciudad=? ORDER BY nombre_zona";

        try (Connection conn = ConnectionFactory.getConnection(); PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setInt(1, idCiudad);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    lista.add(mapearResultSet(rs));
                }
            }
        }
        return lista;
    }

    @Override
    public List<ZonaVotacion> buscarPorNombre(String nombre) throws Exception {
        List<ZonaVotacion> lista = new ArrayList<>();
        String sql = "SELECT * FROM zonas_votacion WHERE nombre_zona ILIKE ? ORDER BY nombre_zona";

        try (Connection conn = ConnectionFactory.getConnection(); PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, "%" + nombre + "%");
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    lista.add(mapearResultSet(rs));
                }
            }
        }
        return lista;
    }

    @Override
    public boolean tieneMesasAsignadas(int idZona) throws Exception {
        String sql = "SELECT COUNT(*) FROM mesas_votacion WHERE id_zona = ?";
        try (Connection conn = ConnectionFactory.getConnection(); PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, idZona);
            try (ResultSet rs = ps.executeQuery()) {
                return rs.next() && rs.getInt(1) > 0;
            }
        }
    }

    @Override
    public int contarTotal() throws Exception {
        String sql = "SELECT COUNT(*) FROM zonas_votacion";
        try (Connection conn = ConnectionFactory.getConnection(); PreparedStatement ps = conn.prepareStatement(sql); ResultSet rs = ps.executeQuery()) {
            if (rs.next()) {
                return rs.getInt(1);
            }
        }
        return 0;
    }

    private ZonaVotacion mapearResultSet(ResultSet rs) throws SQLException {
        ZonaVotacion z = new ZonaVotacion();
        z.setId(rs.getInt("id"));
        z.setIdCiudad(rs.getInt("id_ciudad"));
        z.setNombreZona(rs.getString("nombre_zona"));
        z.setPuestoVotacion(rs.getString("puesto_votacion"));
        z.setDireccion(rs.getString("direccion"));
        return z;
    }
}
