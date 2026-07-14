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

    private String nomeProfumo;
    private String fotoPrincipale;
    private int formatoMl;

    public String getNomeProfumo() { return nomeProfumo; }
    public void setNomeProfumo(String nomeProfumo) { this.nomeProfumo = nomeProfumo; }
    public String getFotoPrincipale() { return fotoPrincipale; }
    public void setFotoPrincipale(String fotoPrincipale) { this.fotoPrincipale = fotoPrincipale; }
    public int getFormatoMl() { return formatoMl; }
    public void setFormatoMl(int formatoMl) { this.formatoMl = formatoMl; }
}
