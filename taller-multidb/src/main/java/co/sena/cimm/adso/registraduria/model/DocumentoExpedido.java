package co.sena.cimm.adso.registraduria.model;

import java.time.LocalDate;

public class DocumentoExpedido {
    private int id;
    private int idCiudadano;           // FK a ciudadanos
    private String tipoDocumento;      // Cédula, TI, Registro Civil, Contraseña
    private String numeroSerie;        // Único
    private LocalDate fechaExpedicion;
    private LocalDate fechaVencimiento; // Puede ser null
    private String estado;             // vigente, vencido, cancelado
    private String observaciones;      // Puede ser null
    
    // Campos auxiliares para JOIN (no van a la BD directamente)
    private String nombreCiudadano;    // transient: solo para mostrar en vistas
    
    // Constructor vacío
    public DocumentoExpedido() {
    }
    
    // Constructor sin id (para insertar nuevos)
    public DocumentoExpedido(int idCiudadano, String tipoDocumento, String numeroSerie,
                             LocalDate fechaExpedicion, LocalDate fechaVencimiento, 
                             String estado, String observaciones) {
        this.idCiudadano = idCiudadano;
        this.tipoDocumento = tipoDocumento;
        this.numeroSerie = numeroSerie;
        this.fechaExpedicion = fechaExpedicion;
        this.fechaVencimiento = fechaVencimiento;
        this.estado = estado;
        this.observaciones = observaciones;
    }
    
    // Constructor completo
    public DocumentoExpedido(int id, int idCiudadano, String tipoDocumento, String numeroSerie,
                             LocalDate fechaExpedicion, LocalDate fechaVencimiento, 
                             String estado, String observaciones) {
        this.id = id;
        this.idCiudadano = idCiudadano;
        this.tipoDocumento = tipoDocumento;
        this.numeroSerie = numeroSerie;
        this.fechaExpedicion = fechaExpedicion;
        this.fechaVencimiento = fechaVencimiento;
        this.estado = estado;
        this.observaciones = observaciones;
    }
    
    // Getters y Setters
    public int getId() {
        return id;
    }
    
    public void setId(int id) {
        this.id = id;
    }
    
    public int getIdCiudadano() {
        return idCiudadano;
    }
    
    public void setIdCiudadano(int idCiudadano) {
        this.idCiudadano = idCiudadano;
    }
    
    public String getTipoDocumento() {
        return tipoDocumento;
    }
    
    public void setTipoDocumento(String tipoDocumento) {
        this.tipoDocumento = tipoDocumento;
    }
    
    public String getNumeroSerie() {
        return numeroSerie;
    }
    
    public void setNumeroSerie(String numeroSerie) {
        this.numeroSerie = numeroSerie;
    }
    
    public LocalDate getFechaExpedicion() {
        return fechaExpedicion;
    }
    
    public void setFechaExpedicion(LocalDate fechaExpedicion) {
        this.fechaExpedicion = fechaExpedicion;
    }
    
    public LocalDate getFechaVencimiento() {
        return fechaVencimiento;
    }
    
    public void setFechaVencimiento(LocalDate fechaVencimiento) {
        this.fechaVencimiento = fechaVencimiento;
    }
    
    public String getEstado() {
        return estado;
    }
    
    public void setEstado(String estado) {
        this.estado = estado;
    }
    
    public String getObservaciones() {
        return observaciones;
    }
    
    public void setObservaciones(String observaciones) {
        this.observaciones = observaciones;
    }
    
    // Getter/Setter auxiliar para JOIN
    public String getNombreCiudadano() {
        return nombreCiudadano;
    }
    
    public void setNombreCiudadano(String nombreCiudadano) {
        this.nombreCiudadano = nombreCiudadano;
    }
    
    @Override
    public String toString() {
        return "DocumentoExpedido{id=" + id + ", serie='" + numeroSerie + 
               "', tipo='" + tipoDocumento + "', estado='" + estado + "'}";
    }
}