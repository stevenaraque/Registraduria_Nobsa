package co.sena.cimm.adso.registraduria.model;

public class Ciudad {
    private int id;
    private String nombre;
    private String departamento;
    private String codigoDane;
    
    // Constructor vacío (obligatorio para JavaBeans)
    public Ciudad() {
    }
    
    // Constructor con parámetros (útil para crear objetos rápido)
    public Ciudad(int id, String nombre, String departamento, String codigoDane) {
        this.id = id;
        this.nombre = nombre;
        this.departamento = departamento;
        this.codigoDane = codigoDane;
    }
    
    // Getters y Setters
    public int getId() {
        return id;
    }
    
    public void setId(int id) {
        this.id = id;
    }
    
    public String getNombre() {
        return nombre;
    }
    
    public void setNombre(String nombre) {
        this.nombre = nombre;
    }
    
    public String getDepartamento() {
        return departamento;
    }
    
    public void setDepartamento(String departamento) {
        this.departamento = departamento;
    }
    
    public String getCodigoDane() {
        return codigoDane;
    }
    
    public void setCodigoDane(String codigoDane) {
        this.codigoDane = codigoDane;
    }
    
    @Override
    public String toString() {
        return "Ciudad{id=" + id + ", nombre='" + nombre + "', departamento='" + departamento + "'}";
    }
}