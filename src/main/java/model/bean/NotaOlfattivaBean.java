package model.bean;

public class NotaOlfattivaBean {
    private String id;
    private String nome;
    private String famigliaOlfattiva;
    private String iconaPrincipale;
    private int conteggioFragranze;

    public NotaOlfattivaBean() {}

    public String getId() { return id; }
    public void setId(String id) { this.id = id; }
    public String getNome() { return nome; }
    public void setNome(String nome) { this.nome = nome; }
    public String getFamigliaOlfattiva() { return famigliaOlfattiva; }
    public void setFamigliaOlfattiva(String famigliaOlfattiva) { this.famigliaOlfattiva = famigliaOlfattiva; }
    public String getIconaPrincipale() { return iconaPrincipale; }
    public void setIconaPrincipale(String iconaPrincipale) { this.iconaPrincipale = iconaPrincipale; }
    public int getConteggioFragranze() { return conteggioFragranze; }
    public void setConteggioFragranze(int conteggioFragranze) { this.conteggioFragranze = conteggioFragranze; }
}
