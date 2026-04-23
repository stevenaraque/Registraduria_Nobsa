package co.sena.cimm.adso.registraduria.dao;

import co.sena.cimm.adso.registraduria.config.ConnectionFactory;
import co.sena.cimm.adso.registraduria.model.Ciudadano;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class CiudadanoDAOImpl implements CiudadanoDAO {

    @Override
    public int insertar(Ciudadano c) throws Exception {
        String sql = "INSERT INTO ciudadanos (numero_documento, nombres, apellidos, "
                + "fecha_nacimiento, vereda_barrio, telefono, correo, id_mesa) "
                + "VALUES (?, ?, ?, ?, ?, ?, ?, ?)";

        try (Connection conn = ConnectionFactory.getConnection(); 
             PreparedStatement ps = conn.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {

            ps.setString(1, c.getNumeroDocumento());
            ps.setString(2, c.getNombres());
            ps.setString(3, c.getApellidos());
            ps.setDate(4, Date.valueOf(c.getFechaNacimiento()));
            ps.setString(5, c.getVeredaBarrio());
            ps.setString(6, c.getTelefono());
            ps.setString(7, c.getCorreo());

            if (c.getIdMesa() != null) {
                ps.setInt(8, c.getIdMesa());
            } else {
                ps.setNull(8, Types.INTEGER);
            }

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
    public void actualizar(Ciudadano c) throws Exception {
        String sql = "UPDATE ciudadanos SET nombres=?, apellidos=?, fecha_nacimiento=?, "
                + "vereda_barrio=?, telefono=?, correo=?, id_mesa=? "
                + "WHERE id=?";

        try (Connection conn = ConnectionFactory.getConnection(); 
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, c.getNombres());
            ps.setString(2, c.getApellidos());
            ps.setDate(3, Date.valueOf(c.getFechaNacimiento()));
            ps.setString(4, c.getVeredaBarrio());
            ps.setString(5, c.getTelefono());
            ps.setString(6, c.getCorreo());

            if (c.getIdMesa() != null) {
                ps.setInt(7, c.getIdMesa());
            } else {
                ps.setNull(7, Types.INTEGER);
            }

            ps.setInt(8, c.getId());
            ps.executeUpdate();
        }
    }

    @Override
    public void eliminar(int id) throws Exception {
        // ✅ Verificar primero que no tenga documentos (integridad referencial)
        if (tieneDocumentos(id)) {
            throw new SQLException("No se puede eliminar: el ciudadano tiene documentos expedidos");
        }

        String sql = "DELETE FROM ciudadanos WHERE id=?";
        try (Connection conn = ConnectionFactory.getConnection(); 
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, id);
            ps.executeUpdate();
        }
    }

    @Override
    public Ciudadano buscarPorId(int id) throws Exception {
        String sql = "SELECT * FROM ciudadanos WHERE id=?";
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
    public List<Ciudadano> listarTodos() throws Exception {
        List<Ciudadano> lista = new ArrayList<>();
        String sql = "SELECT * FROM ciudadanos ORDER BY apellidos, nombres";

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
    public Ciudadano buscarPorDocumento(String numeroDocumento) throws Exception {
        String sql = "SELECT * FROM ciudadanos WHERE numero_documento=?";
        try (Connection conn = ConnectionFactory.getConnection(); 
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, numeroDocumento);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return mapearResultSet(rs);
                }
            }
        }
        return null;
    }

    @Override
    public boolean tieneDocumentos(int idCiudadano) throws Exception {
        String sql = "SELECT COUNT(*) FROM documentos_expedidos WHERE id_ciudadano=?";
        try (Connection conn = ConnectionFactory.getConnection(); 
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setInt(1, idCiudadano);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return rs.getInt(1) > 0;
                }
            }
        }
        return false;
    }

    @Override
    public List<Ciudadano> buscarPorNombre(String criterio) throws Exception {
        List<Ciudadano> lista = new ArrayList<>();
        String sql = "SELECT * FROM ciudadanos WHERE nombres ILIKE ? OR apellidos ILIKE ? "
                + "ORDER BY apellidos, nombres";

        try (Connection conn = ConnectionFactory.getConnection(); 
             PreparedStatement ps = conn.prepareStatement(sql)) {

            String like = "%" + criterio + "%";
            ps.setString(1, like);
            ps.setString(2, like);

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
        String sql = "SELECT COUNT(*) FROM ciudadanos";
        try (Connection conn = ConnectionFactory.getConnection(); 
             PreparedStatement ps = conn.prepareStatement(sql); 
             ResultSet rs = ps.executeQuery()) {
            if (rs.next()) {
                return rs.getInt(1);
            }
        }
        return 0;
    }

    private Ciudadano mapearResultSet(ResultSet rs) throws SQLException {
        Ciudadano c = new Ciudadano();
        c.setId(rs.getInt("id"));
        c.setNumeroDocumento(rs.getString("numero_documento"));
        c.setNombres(rs.getString("nombres"));
        c.setApellidos(rs.getString("apellidos"));
        c.setFechaNacimiento(rs.getDate("fecha_nacimiento").toLocalDate());
        c.setVeredaBarrio(rs.getString("vereda_barrio"));
        c.setTelefono(rs.getString("telefono"));
        c.setCorreo(rs.getString("correo"));

        int idMesa = rs.getInt("id_mesa");
        if (!rs.wasNull()) {
            c.setIdMesa(idMesa);
        }

        Timestamp ts = rs.getTimestamp("fecha_registro");
        if (ts != null) {
            c.setFechaRegistro(ts.toLocalDateTime());
        }

        return c;
    }
}