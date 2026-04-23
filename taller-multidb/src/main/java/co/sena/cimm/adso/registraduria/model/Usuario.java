package co.sena.cimm.adso.registraduria.model;

public class Usuario {
    private int id;
    private String username;
    private String password;
    private String rol; // "ADMIN" o "VOTANTE"
    private String nombreCompleto;
    
    public Usuario() {}
    
    public Usuario(int id, String username, String password, String rol, String nombreCompleto) {
        this.id = id;
        this.username = username;
        this.password = password;
        this.rol = rol;
        this.nombreCompleto = nombreCompleto;
    }
    
    // Getters y Setters
    public int getId() { return id; }
    public void setId(int id) { this.id = id; }
    
    public String getUsername() { return username; }
    public void setUsername(String username) { this.username = username; }
    
    public String getPassword() { return password; }
    public void setPassword(String password) { this.password = password; }
    
    public String getRol() { return rol; }
    public void setRol(String rol) { this.rol = rol; }
    
    public String getNombreCompleto() { return nombreCompleto; }
    public void setNombreCompleto(String nombreCompleto) { this.nombreCompleto = nombreCompleto; }
    
    public boolean esAdmin() {
        return "ADMIN".equals(rol);
    }
}