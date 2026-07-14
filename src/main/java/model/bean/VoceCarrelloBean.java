package model.bean;

public class VoceCarrelloBean {
    private int id;
    private int idCarrello;
    private int idFormato;
    private int quantita;

    // Campi "estesi" per la visualizzazione rapida nel front-end
    private String nomeProfumo;
    private String nomeFormato; // es. "50 ML"
    private double prezzo;
    private String immagine;
    private String idProfumo;
    private int stock;

    public VoceCarrelloBean() {}

    public int getId() { return id; }
    public void setId(int id) { this.id = id; }
    public int getIdCarrello() { return idCarrello; }
    public void setIdCarrello(int idCarrello) { this.idCarrello = idCarrello; }
    public int getIdFormato() { return idFormato; }
    public void setIdFormato(int idFormato) { this.idFormato = idFormato; }
    public int getQuantita() { return quantita; }
    public void setQuantita(int quantita) { this.quantita = quantita; }

    public String getNomeProfumo() { return nomeProfumo; }
    public void setNomeProfumo(String nomeProfumo) { this.nomeProfumo = nomeProfumo; }
    public String getNomeFormato() { return nomeFormato; }
    public void setNomeFormato(String nomeFormato) { this.nomeFormato = nomeFormato; }
    public double getPrezzo() { return prezzo; }
    public void setPrezzo(double prezzo) { this.prezzo = prezzo; }
    public String getImmagine() { return immagine; }
    public void setImmagine(String immagine) { this.immagine = immagine; }
    
    public String getIdProfumo() { return idProfumo; }
    public void setIdProfumo(String idProfumo) { this.idProfumo = idProfumo; }
    public int getStock() { return stock; }
    public void setStock(int stock) { this.stock = stock; }
    
    // Utilità per calcolare il subtotale
    public double getSubtotale() {
        return prezzo * quantita;
    }
}
