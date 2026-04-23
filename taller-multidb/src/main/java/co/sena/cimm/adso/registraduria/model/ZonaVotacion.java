package co.sena.cimm.adso.registraduria.model;

public class ZonaVotacion {
    private int id;
    private int idCiudad;        // FK a ciudades
    private String nombreZona;
    private String puestoVotacion;
    private String direccion;
    
    // Constructor vacío
    public ZonaVotacion() {
    }
    
    // Constructor con parámetros
    public ZonaVotacion(int id, int idCiudad, String nombreZona, String puestoVotacion, String direccion) {
        this.id = id;
        this.idCiudad = idCiudad;
        this.nombreZona = nombreZona;
        this.puestoVotacion = puestoVotacion;
        this.direccion = direccion;
    }
    
    // Getters y Setters
    public int getId() {
        return id;
    }
    
    public void setId(int id) {
        this.id = id;
    }
    
    public int getIdCiudad() {
        return idCiudad;
    }
    
    public void setIdCiudad(int idCiudad) {
        this.idCiudad = idCiudad;
    }
    
    public String getNombreZona() {
        return nombreZona;
    }
    
    public void setNombreZona(String nombreZona) {
        this.nombreZona = nombreZona;
    }
    
    public String getPuestoVotacion() {
        return puestoVotacion;
    }
    
    public void setPuestoVotacion(String puestoVotacion) {
        this.puestoVotacion = puestoVotacion;
    }
    
    public String getDireccion() {
        return direccion;
    }
    
    public void setDireccion(String direccion) {
        this.direccion = direccion;
    }
    
    @Override
    public String toString() {
        return "ZonaVotacion{id=" + id + ", nombreZona='" + nombreZona + "', puesto='" + puestoVotacion + "'}";
    }
}