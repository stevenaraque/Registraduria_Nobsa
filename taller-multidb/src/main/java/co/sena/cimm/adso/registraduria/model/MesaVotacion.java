package co.sena.cimm.adso.registraduria.model;

public class MesaVotacion {

    private int id;
    private int idZona;          // FK a zonas_votacion
    private int numeroMesa;
    private int capacidad;

    // Constructor vacío
    public MesaVotacion() {
    }

    // Constructor con parámetros
    public MesaVotacion(int id, int idZona, int numeroMesa, int capacidad) {
        this.id = id;
        this.idZona = idZona;
        this.numeroMesa = numeroMesa;
        this.capacidad = capacidad;
    }
    // Campo auxiliar para mostrar nombre de zona
    private transient String nombreZona;

    public String getNombreZona() {
        return nombreZona;
    }

    public void setNombreZona(String nombreZona) {
        this.nombreZona = nombreZona;
    }

    // Getters y Setters
    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public int getIdZona() {
        return idZona;
    }

    public void setIdZona(int idZona) {
        this.idZona = idZona;
    }

    public int getNumeroMesa() {
        return numeroMesa;
    }

    public void setNumeroMesa(int numeroMesa) {
        this.numeroMesa = numeroMesa;
    }

    public int getCapacidad() {
        return capacidad;
    }

    public void setCapacidad(int capacidad) {
        this.capacidad = capacidad;
    }

    @Override
    public String toString() {
        return "MesaVotacion{id=" + id + ", numeroMesa=" + numeroMesa + ", capacidad=" + capacidad + "}";
    }
}
