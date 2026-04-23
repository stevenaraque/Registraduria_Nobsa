package co.sena.cimm.adso.registraduria.dao;

import co.sena.cimm.adso.registraduria.config.ConnectionFactory;
import co.sena.cimm.adso.registraduria.model.MesaVotacion;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class MesaVotacionDAOImpl implements MesaVotacionDAO {

    @Override
    public int insertar(MesaVotacion m) throws Exception {
        String sql = "INSERT INTO mesas_votacion (id_zona, numero_mesa, capacidad) VALUES (?, ?, ?)";

        try (Connection conn = ConnectionFactory.getConnection(); PreparedStatement ps = conn.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {

            ps.setInt(1, m.getIdZona());
            ps.setInt(2, m.getNumeroMesa());
            ps.setInt(3, m.getCapacidad());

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
    public void actualizar(MesaVotacion m) throws Exception {
        String sql = "UPDATE mesas_votacion SET id_zona=?, numero_mesa=?, capacidad=? WHERE id=?";

        try (Connection conn = ConnectionFactory.getConnection(); PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setInt(1, m.getIdZona());
            ps.setInt(2, m.getNumeroMesa());
            ps.setInt(3, m.getCapacidad());
            ps.setInt(4, m.getId());

            ps.executeUpdate();
        }
    }

    @Override
    public void eliminar(int id) throws Exception {
        // Validar que no tenga ciudadanos asignados
        if (contarCiudadanosEnMesa(id) > 0) {
            throw new SQLException("No se puede eliminar: la mesa tiene ciudadanos asignados");
        }

        String sql = "DELETE FROM mesas_votacion WHERE id=?";
        try (Connection conn = ConnectionFactory.getConnection(); PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, id);
            ps.executeUpdate();
        }
    }

    @Override
    public MesaVotacion buscarPorId(int id) throws Exception {
        String sql = "SELECT * FROM mesas_votacion WHERE id=?";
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

    public List<MesaVotacion> listarTodos() throws Exception {
        List<MesaVotacion> lista = new ArrayList<>();
        String sql = "SELECT m.*, z.nombre_zona "
                + "FROM mesas_votacion m "
                + "INNER JOIN zonas_votacion z ON m.id_zona = z.id "
                + "ORDER BY z.nombre_zona, m.numero_mesa";

        try (Connection conn = ConnectionFactory.getConnection(); PreparedStatement ps = conn.prepareStatement(sql); ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                MesaVotacion m = mapearResultSet(rs);
                m.setNombreZona(rs.getString("nombre_zona")); // Campo del JOIN
                lista.add(m);
            }
        }
        return lista;
    }

    @Override
    public List<MesaVotacion> listarPorZona(int idZona) throws Exception {
        List<MesaVotacion> lista = new ArrayList<>();
        String sql = "SELECT * FROM mesas_votacion WHERE id_zona=? ORDER BY numero_mesa";

        try (Connection conn = ConnectionFactory.getConnection(); PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setInt(1, idZona);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    lista.add(mapearResultSet(rs));
                }
            }
        }
        return lista;
    }

    @Override
    public int contarCiudadanosEnMesa(int idMesa) throws Exception {
        String sql = "SELECT COUNT(*) FROM ciudadanos WHERE id_mesa=?";
        try (Connection conn = ConnectionFactory.getConnection(); PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setInt(1, idMesa);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return rs.getInt(1);
                }
            }
        }
        return 0;
    }

    @Override
    public List<MesaVotacion> listarMesasDisponiblesPorZona(int idZona) throws Exception {
        List<MesaVotacion> lista = new ArrayList<>();
        // Subconsulta: mesas donde capacidad > ciudadanos asignados
        String sql = "SELECT m.* FROM mesas_votacion m "
                + "WHERE m.id_zona=? AND m.capacidad > ("
                + "  SELECT COUNT(*) FROM ciudadanos c WHERE c.id_mesa = m.id"
                + ") ORDER BY m.numero_mesa";

        try (Connection conn = ConnectionFactory.getConnection(); PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setInt(1, idZona);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    lista.add(mapearResultSet(rs));
                }
            }
        }
        return lista;
    }

    @Override
    public int contarTotal() throws Exception {
        String sql = "SELECT COUNT(*) FROM mesas_votacion";
        try (Connection conn = ConnectionFactory.getConnection(); PreparedStatement ps = conn.prepareStatement(sql); ResultSet rs = ps.executeQuery()) {
            if (rs.next()) {
                return rs.getInt(1);
            }
        }
        return 0;
    }

    @Override
    public int contarMesasDisponibles() throws Exception {
        // Mesas que tienen capacidad disponible (capacidad > ciudadanos asignados)
        String sql = "SELECT COUNT(*) FROM mesas_votacion m WHERE m.capacidad > ("
                + "SELECT COUNT(*) FROM ciudadanos c WHERE c.id_mesa = m.id"
                + ")";
        try (Connection conn = ConnectionFactory.getConnection(); PreparedStatement ps = conn.prepareStatement(sql); ResultSet rs = ps.executeQuery()) {
            if (rs.next()) {
                return rs.getInt(1);
            }
        }
        return 0;
    }
    @Override
public boolean tieneCiudadanosAsignados(int idMesa) throws Exception {
    String sql = "SELECT COUNT(*) FROM ciudadanos WHERE id_mesa = ?";
    try (Connection conn = ConnectionFactory.getConnection();
         PreparedStatement ps = conn.prepareStatement(sql)) {
        ps.setInt(1, idMesa);
        try (ResultSet rs = ps.executeQuery()) {
            return rs.next() && rs.getInt(1) > 0;
        }
    }
}

    private MesaVotacion mapearResultSet(ResultSet rs) throws SQLException {
        MesaVotacion m = new MesaVotacion();
        m.setId(rs.getInt("id"));
        m.setIdZona(rs.getInt("id_zona"));
        m.setNumeroMesa(rs.getInt("numero_mesa"));
        m.setCapacidad(rs.getInt("capacidad"));
        return m;
    }
}
