package model.bean;
import java.sql.Timestamp;
import java.util.ArrayList;
import java.util.List;

public class OrdineBean {
    private int id;
    private int idUtente;
    private String stato;
    private double importoTotale;
    private double costoSpedizione;
    private int idIndirizzoSpedizione;
    private Timestamp dataOrdine;
    private String noteOrdine;
    private List<VoceOrdineBean> voci;

    public OrdineBean() {
        this.voci = new ArrayList<>();
    }

    public int getId() { return id; }
    public void setId(int id) { this.id = id; }
    public int getIdUtente() { return idUtente; }
    public void setIdUtente(int idUtente) { this.idUtente = idUtente; }
    public String getStato() { return stato; }
    public void setStato(String stato) { this.stato = stato; }
    public double getImportoTotale() { return importoTotale; }
    public void setImportoTotale(double importoTotale) { this.importoTotale = importoTotale; }
    public double getCostoSpedizione() { return costoSpedizione; }
    public void setCostoSpedizione(double costoSpedizione) { this.costoSpedizione = costoSpedizione; }
    public int getIdIndirizzoSpedizione() { return idIndirizzoSpedizione; }
    public void setIdIndirizzoSpedizione(int idIndirizzoSpedizione) { this.idIndirizzoSpedizione = idIndirizzoSpedizione; }
    public Timestamp getDataOrdine() { return dataOrdine; }
    public void setDataOrdine(Timestamp dataOrdine) { this.dataOrdine = dataOrdine; }
    public String getNoteOrdine() { return noteOrdine; }
    public void setNoteOrdine(String noteOrdine) { this.noteOrdine = noteOrdine; }
    public List<VoceOrdineBean> getVoci() { return voci; }
    public void setVoci(List<VoceOrdineBean> voci) { this.voci = voci; }
}
