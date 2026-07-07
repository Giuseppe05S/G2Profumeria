package model.bean;

public class BrandBean {
    private String id;
    private String nome;
    private String url;
    private String urlLogo;
    private String paese;
    private String attivitaPrincipale;
    private String sitoWeb;
    private String societaControllante;
    private String descrizione;
    private int conteggioProfumi;

    public BrandBean() {
    }

    public String getId() {
        return id;
    }

    public void setId(String id) {
        this.id = id;
    }

    public String getNome() {
        return nome;
    }

    public void setNome(String nome) {
        this.nome = nome;
    }

    public String getUrl() {
        return url;
    }

    public void setUrl(String url) {
        this.url = url;
    }

    public String getUrlLogo() {
        return urlLogo;
    }

    public void setUrlLogo(String urlLogo) {
        this.urlLogo = urlLogo;
    }

    public String getPaese() {
        return paese;
    }

    public void setPaese(String paese) {
        this.paese = paese;
    }

    public String getAttivitaPrincipale() {
        return attivitaPrincipale;
    }

    public void setAttivitaPrincipale(String attivitaPrincipale) {
        this.attivitaPrincipale = attivitaPrincipale;
    }

    public String getSitoWeb() {
        return sitoWeb;
    }

    public void setSitoWeb(String sitoWeb) {
        this.sitoWeb = sitoWeb;
    }

    public String getSocietaControllante() {
        return societaControllante;
    }

    public void setSocietaControllante(String societaControllante) {
        this.societaControllante = societaControllante;
    }

    public String getDescrizione() {
        return descrizione;
    }

    public void setDescrizione(String descrizione) {
        this.descrizione = descrizione;
    }

    public int getConteggioProfumi() {
        return conteggioProfumi;
    }

    public void setConteggioProfumi(int conteggioProfumi) {
        this.conteggioProfumi = conteggioProfumi;
    }
}
