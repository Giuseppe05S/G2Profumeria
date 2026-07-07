package model.bean;

public class ProfumiereBean {
    private String id;
    private String nome;
    private String urlFoto;
    private int conteggioCreazioni;

    public ProfumiereBean() {}

    public String getId() { return id; }
    public void setId(String id) { this.id = id; }
    public String getNome() { return nome; }
    public void setNome(String nome) { this.nome = nome; }
    public String getUrlFoto() { return urlFoto; }
    public void setUrlFoto(String urlFoto) { this.urlFoto = urlFoto; }
    public int getConteggioCreazioni() { return conteggioCreazioni; }
    public void setConteggioCreazioni(int conteggioCreazioni) { this.conteggioCreazioni = conteggioCreazioni; }
}
