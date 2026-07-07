package model.bean;

public class IndirizzoUtenteBean {
    private int id;
    private int idUtente;
    private String via;
    private String citta;
    private String cap;
    private String paese;
    private boolean predefinito;

    public IndirizzoUtenteBean() {}

    public int getId() { return id; }
    public void setId(int id) { this.id = id; }
    public int getIdUtente() { return idUtente; }
    public void setIdUtente(int idUtente) { this.idUtente = idUtente; }
    public String getVia() { return via; }
    public void setVia(String via) { this.via = via; }
    public String getCitta() { return citta; }
    public void setCitta(String citta) { this.citta = citta; }
    public String getCap() { return cap; }
    public void setCap(String cap) { this.cap = cap; }
    public String getPaese() { return paese; }
    public void setPaese(String paese) { this.paese = paese; }
    public boolean isPredefinito() { return predefinito; }
    public void setPredefinito(boolean predefinito) { this.predefinito = predefinito; }
}
