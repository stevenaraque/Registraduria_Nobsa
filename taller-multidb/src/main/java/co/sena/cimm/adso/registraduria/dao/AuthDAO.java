package co.sena.cimm.adso.registraduria.dao;

import co.sena.cimm.adso.registraduria.model.Usuario;

public class AuthDAO {
    
    // Usuario admin quemado para desarrollo rápido
    // Luego puedes cambiar esto para consultar en BD
    private static final String ADMIN_USER = "admin";
    private static final String ADMIN_PASS = "admin123";
    
    public Usuario autenticar(String username, String password) {
        if (ADMIN_USER.equals(username) && ADMIN_PASS.equals(password)) {
            return new Usuario(1, username, password, "ADMIN", "Administrador del Sistema");
        }
        return null;
    }
}