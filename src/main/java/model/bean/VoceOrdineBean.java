package model.bean;

public class VoceOrdineBean {
    private int id;
    private int idOrdine;
    private int idFormato;
    private int quantita;
    private double prezzoUnitario;

    public VoceOrdineBean() {}

    public int getId() { return id; }
    public void setId(int id) { this.id = id; }
    public int getIdOrdine() { return idOrdine; }
    public void setIdOrdine(int idOrdine) { this.idOrdine = idOrdine; }
    public int getIdFormato() { return idFormato; }
    public void setIdFormato(int idFormato) { this.idFormato = idFormato; }
    public int getQuantita() { return quantita; }
    public void setQuantita(int quantita) { this.quantita = quantita; }
    public double getPrezzoUnitario() { return prezzoUnitario; }
    public void setPrezzoUnitario(double prezzoUnitario) { this.prezzoUnitario = prezzoUnitario; }
}
