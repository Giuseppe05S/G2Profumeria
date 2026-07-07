package model.bean;

public class FormatoProdottoBean {
    private int id;
    private String idProfumo;
    private String sku;
    private int formatoMl;
    private double prezzo;
    private Double prezzoScontato; // Oggetto per gestire null
    private int quantitaMagazzino;
    private boolean attivo;

    public FormatoProdottoBean() {}

    public int getId() { return id; }
    public void setId(int id) { this.id = id; }
    public String getIdProfumo() { return idProfumo; }
    public void setIdProfumo(String idProfumo) { this.idProfumo = idProfumo; }
    public String getSku() { return sku; }
    public void setSku(String sku) { this.sku = sku; }
    public int getFormatoMl() { return formatoMl; }
    public void setFormatoMl(int formatoMl) { this.formatoMl = formatoMl; }
    public double getPrezzo() { return prezzo; }
    public void setPrezzo(double prezzo) { this.prezzo = prezzo; }
    public Double getPrezzoScontato() { return prezzoScontato; }
    public void setPrezzoScontato(Double prezzoScontato) { this.prezzoScontato = prezzoScontato; }
    public int getQuantitaMagazzino() { return quantitaMagazzino; }
    public void setQuantitaMagazzino(int quantitaMagazzino) { this.quantitaMagazzino = quantitaMagazzino; }
    public boolean isAttivo() { return attivo; }
    public void setAttivo(boolean attivo) { this.attivo = attivo; }
}
