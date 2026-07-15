package model.bean;

public class AccordoBean {
    private String id;
    private String nome;
    private String famigliaOlfattiva;
    private String coloreBarra;
    private String coloreTesto;
    private int conteggioFragranze;

    public AccordoBean() {}

    public String getFamigliaOlfattiva() { return famigliaOlfattiva; }
    public void setFamigliaOlfattiva(String famigliaOlfattiva) { this.famigliaOlfattiva = famigliaOlfattiva; }

    public String getId() { return id; }
    public void setId(String id) { this.id = id; }
    public String getNome() { return nome; }
    public void setNome(String nome) { this.nome = nome; }
    public String getColoreBarra() { return coloreBarra; }
    public void setColoreBarra(String coloreBarra) { this.coloreBarra = coloreBarra; }
    public String getColoreTesto() { return coloreTesto; }
    public void setColoreTesto(String coloreTesto) { this.coloreTesto = coloreTesto; }
    public int getConteggioFragranze() { return conteggioFragranze; }
    public void setConteggioFragranze(int conteggioFragranze) { this.conteggioFragranze = conteggioFragranze; }
}
