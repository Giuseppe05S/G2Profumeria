package model.bean;

import java.sql.Timestamp;
import java.util.ArrayList;
import java.util.List;

public class CarrelloBean {
    private int id;
    private int idUtente;
    private Timestamp dataCreazione;
    private Timestamp ultimoAggiornamento;
    private String note;

    private List<VoceCarrelloBean> voci = new ArrayList<>();

    public CarrelloBean() {}

    public int getId() { return id; }
    public void setId(int id) { this.id = id; }
    public int getIdUtente() { return idUtente; }
    public void setIdUtente(int idUtente) { this.idUtente = idUtente; }
    public Timestamp getDataCreazione() { return dataCreazione; }
    public void setDataCreazione(Timestamp dataCreazione) { this.dataCreazione = dataCreazione; }
    public Timestamp getUltimoAggiornamento() { return ultimoAggiornamento; }
    public void setUltimoAggiornamento(Timestamp ultimoAggiornamento) { this.ultimoAggiornamento = ultimoAggiornamento; }
    public String getNote() { return note; }
    public void setNote(String note) { this.note = note; }
    
    public List<VoceCarrelloBean> getVoci() { return voci; }
    public void setVoci(List<VoceCarrelloBean> voci) { this.voci = voci; }
    
    public void addVoce(VoceCarrelloBean voce) {
        // Cerca se esiste già lo stesso formato
        for (VoceCarrelloBean v : voci) {
            if (v.getIdFormato() == voce.getIdFormato()) {
                v.setQuantita(v.getQuantita() + voce.getQuantita());
                return;
            }
        }
        voci.add(voce);
    }
    
    public void removeVoce(int idFormato) {
        voci.removeIf(v -> v.getIdFormato() == idFormato);
    }
    
    public void updateQuantita(int idFormato, int quantita) {
        for (VoceCarrelloBean v : voci) {
            if (v.getIdFormato() == idFormato) {
                if (quantita <= 0) {
                    removeVoce(idFormato);
                } else {
                    v.setQuantita(quantita);
                }
                return;
            }
        }
    }
    
    public double getTotale() {
        double tot = 0;
        for (VoceCarrelloBean v : voci) {
            tot += v.getSubtotale();
        }
        return tot;
    }

    public int getTotaleQuantita() {
        int qty = 0;
        for (VoceCarrelloBean v : voci) {
            qty += v.getQuantita();
        }
        return qty;
    }
}
