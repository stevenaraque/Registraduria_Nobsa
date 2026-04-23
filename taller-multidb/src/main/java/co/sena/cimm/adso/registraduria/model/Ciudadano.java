package co.sena.cimm.adso.registraduria.model;

import java.time.LocalDate;
import java.time.LocalDateTime;

public class Ciudadano {
    private int id;
    private String numeroDocumento;
    private String nombres;
    private String apellidos;
    private LocalDate fechaNacimiento;
    private String veredaBarrio;
    private String telefono;
    private String correo;
    private Integer idMesa;        // FK a mesas_votacion (puede ser null)
    private LocalDateTime fechaRegistro;
    
    // Constructor vacío
    public Ciudadano() {
    }
    
    // Constructor sin id ni fechaRegistro (para insertar nuevos)
    public Ciudadano(String numeroDocumento, String nombres, String apellidos, 
                     LocalDate fechaNacimiento, String veredaBarrio, 
                     String telefono, String correo, Integer idMesa) {
        this.numeroDocumento = numeroDocumento;
        this.nombres = nombres;
        this.apellidos = apellidos;
        this.fechaNacimiento = fechaNacimiento;
        this.veredaBarrio = veredaBarrio;
        this.telefono = telefono;
        this.correo = correo;
        this.idMesa = idMesa;
    }
    
    // Constructor completo
    public Ciudadano(int id, String numeroDocumento, String nombres, String apellidos,
                     LocalDate fechaNacimiento, String veredaBarrio, 
                     String telefono, String correo, Integer idMesa, 
                     LocalDateTime fechaRegistro) {
        this.id = id;
        this.numeroDocumento = numeroDocumento;
        this.nombres = nombres;
        this.apellidos = apellidos;
        this.fechaNacimiento = fechaNacimiento;
        this.veredaBarrio = veredaBarrio;
        this.telefono = telefono;
        this.correo = correo;
        this.idMesa = idMesa;
        this.fechaRegistro = fechaRegistro;
    }
    
    // Getters y Setters
    public int getId() {
        return id;
    }
    
    public void setId(int id) {
        this.id = id;
    }
    
    public String getNumeroDocumento() {
        return numeroDocumento;
    }
    
    public void setNumeroDocumento(String numeroDocumento) {
        this.numeroDocumento = numeroDocumento;
    }
    
    public String getNombres() {
        return nombres;
    }
    
    public void setNombres(String nombres) {
        this.nombres = nombres;
    }
    
    public String getApellidos() {
        return apellidos;
    }
    
    public void setApellidos(String apellidos) {
        this.apellidos = apellidos;
    }
    
    public LocalDate getFechaNacimiento() {
        return fechaNacimiento;
    }
    
    public void setFechaNacimiento(LocalDate fechaNacimiento) {
        this.fechaNacimiento = fechaNacimiento;
    }
    
    public String getVeredaBarrio() {
        return veredaBarrio;
    }
    
    public void setVeredaBarrio(String veredaBarrio) {
        this.veredaBarrio = veredaBarrio;
    }
    
    public String getTelefono() {
        return telefono;
    }
    
    public void setTelefono(String telefono) {
        this.telefono = telefono;
    }
    
    public String getCorreo() {
        return correo;
    }
    
    public void setCorreo(String correo) {
        this.correo = correo;
    }
    
    public Integer getIdMesa() {
        return idMesa;
    }
    
    public void setIdMesa(Integer idMesa) {
        this.idMesa = idMesa;
    }
    
    public LocalDateTime getFechaRegistro() {
        return fechaRegistro;
    }
    
    public void setFechaRegistro(LocalDateTime fechaRegistro) {
        this.fechaRegistro = fechaRegistro;
    }
    
    // Método útil para mostrar nombre completo
    public String getNombreCompleto() {
        return nombres + " " + apellidos;
    }
    
    @Override
    public String toString() {
        return "Ciudadano{id=" + id + ", documento='" + numeroDocumento + 
               "', nombre='" + getNombreCompleto() + "'}";
    }
}