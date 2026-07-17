package model.bean;

import java.util.List;
import java.util.ArrayList;

public class ProfumoBean {
    private String idProfumo;
    private String nome;
    private String idMarchio;
    private String annoUscita;
    private String genere;
    private String concentrazione;
    private String collezione;
    private String fotoPrincipale;
    private String schedaInfo;
    private String descrizione;
    private String citazione;
    private double mediaVoti;
    private int numeroVoti;
    private String statisticheCommunity;
    private String proEContro;
    private String immaginiProdotto;
    
    // Campi aggiuntivi per le join
    private String nomeBrand;
    private double prezzoMinimo;
    private Double prezzoScontato;
    private Integer formatoMl;
    private List<FormatoProdottoBean> formati = new ArrayList<>();
    private List<AccordoBean> accordi = new ArrayList<>();
    private List<NotaOlfattivaBean> noteTesta = new ArrayList<>();
    private List<NotaOlfattivaBean> noteCuore = new ArrayList<>();
    private List<NotaOlfattivaBean> noteFondo = new ArrayList<>();
    private List<ProfumiereBean> profumieri = new ArrayList<>();
    private List<NotaOlfattivaBean> noteGeneriche = new ArrayList<>();
    private String famigliaPrincipale;

    public ProfumoBean() {}

    public String getFamigliaPrincipaleStr() { return famigliaPrincipale; }
    public void setFamigliaPrincipaleStr(String famigliaPrincipale) { this.famigliaPrincipale = famigliaPrincipale; }

    public List<AccordoBean> getAccordi() { return accordi; }
    public void setAccordi(List<AccordoBean> accordi) { this.accordi = accordi; }
    public List<NotaOlfattivaBean> getNoteTesta() { return noteTesta; }
    public void setNoteTesta(List<NotaOlfattivaBean> noteTesta) { this.noteTesta = noteTesta; }
    public List<NotaOlfattivaBean> getNoteCuore() { return noteCuore; }
    public void setNoteCuore(List<NotaOlfattivaBean> noteCuore) { this.noteCuore = noteCuore; }
    public List<NotaOlfattivaBean> getNoteGeneriche() { return noteGeneriche; }
    public void setNoteGeneriche(List<NotaOlfattivaBean> noteGeneriche) { this.noteGeneriche = noteGeneriche; }

    public List<NotaOlfattivaBean> getNoteFondo() { return noteFondo; }
    public void setNoteFondo(List<NotaOlfattivaBean> noteFondo) { this.noteFondo = noteFondo; }
    public List<ProfumiereBean> getProfumieri() { return profumieri; }
    public void setProfumieri(List<ProfumiereBean> profumieri) { this.profumieri = profumieri; }
    public List<FormatoProdottoBean> getFormati() { return formati; }
    public void setFormati(List<FormatoProdottoBean> formati) { this.formati = formati; }
    public String getNomeBrand() { return nomeBrand; }
    public void setNomeBrand(String nomeBrand) { this.nomeBrand = nomeBrand; }
    public double getPrezzoMinimo() { 
        if (prezzoMinimo == 0 && formati != null && !formati.isEmpty()) {
            return formati.stream()
                .mapToDouble(f -> {
                    if (f.getPrezzoScontato() != null && f.getPrezzoScontato() > 0) {
                        return f.getPrezzoScontato();
                    }
                    return f.getPrezzo();
                })
                .min()
                .orElse(0);
        }
        return prezzoMinimo; 
    }
    public void setPrezzoMinimo(double prezzoMinimo) { this.prezzoMinimo = prezzoMinimo; }

    public String getIdProfumo() { return idProfumo; }
    public void setIdProfumo(String idProfumo) { this.idProfumo = idProfumo; }
    public String getNome() { return nome; }
    public void setNome(String nome) { this.nome = nome; }
    public String getIdMarchio() { return idMarchio; }
    public void setIdMarchio(String idMarchio) { this.idMarchio = idMarchio; }
    public String getAnnoUscita() { return annoUscita; }
    public void setAnnoUscita(String annoUscita) { this.annoUscita = annoUscita; }
    public String getGenere() { return genere; }
    public void setGenere(String genere) { this.genere = genere; }
    public String getConcentrazione() { return concentrazione; }
    public void setConcentrazione(String concentrazione) { this.concentrazione = concentrazione; }
    public String getCollezione() { return collezione; }
    public void setCollezione(String collezione) { this.collezione = collezione; }
    public String getFotoPrincipale() { return fotoPrincipale; }
    public void setFotoPrincipale(String fotoPrincipale) { this.fotoPrincipale = fotoPrincipale; }
    public String getSchedaInfo() { return schedaInfo; }
    public void setSchedaInfo(String schedaInfo) { this.schedaInfo = schedaInfo; }
    public String getDescrizione() { return descrizione; }
    public void setDescrizione(String descrizione) { this.descrizione = descrizione; }
    public String getCitazione() { return citazione; }
    public void setCitazione(String citazione) { this.citazione = citazione; }
    public double getMediaVoti() { return mediaVoti; }
    public void setMediaVoti(double mediaVoti) { this.mediaVoti = mediaVoti; }
    public int getNumeroVoti() { return numeroVoti; }
    public void setNumeroVoti(int numeroVoti) { this.numeroVoti = numeroVoti; }
    public String getStatisticheCommunity() { return statisticheCommunity; }
    public void setStatisticheCommunity(String statisticheCommunity) { this.statisticheCommunity = statisticheCommunity; }
    public String getProEContro() { return proEContro; }
    public void setProEContro(String proEContro) { this.proEContro = proEContro; }
    public String getImmaginiProdotto() { return immaginiProdotto; }
    public void setImmaginiProdotto(String immaginiProdotto) { this.immaginiProdotto = immaginiProdotto; }
    public Double getPrezzoScontato() { return prezzoScontato; }
    public void setPrezzoScontato(Double prezzoScontato) { this.prezzoScontato = prezzoScontato; }
    public Integer getFormatoMl() { return formatoMl; }
    public void setFormatoMl(Integer formatoMl) { this.formatoMl = formatoMl; }

    public Double getPrezzoMassimo() {
        if (formati == null || formati.isEmpty()) return null;
        return formati.stream()
            .mapToDouble(f -> {
                if (f.getPrezzoScontato() != null && f.getPrezzoScontato() > 0) {
                    return f.getPrezzoScontato();
                }
                return f.getPrezzo();
            })
            .max()
            .orElse(0);
    }

    public String getHoverImage() {
        if (immaginiProdotto != null && !immaginiProdotto.trim().isEmpty() && !immaginiProdotto.equals("[]")) {
            // Un semplice parsing rudimentale del JSON array ["path"]
            String path = immaginiProdotto.replace("[", "").replace("]", "").replace("\"", "").split(",")[0].trim();
            if (!path.isEmpty()) {
                return path;
            }
        }
        return null;
    }


    public FormatoProdottoBean getDefaultFormato() {
        if (formati == null || formati.isEmpty()) return null;

        // Trova il miglior formato disponibile (con stock > 0)
        FormatoProdottoBean best = findBestFormat(true);
        if (best != null) return best;
        
        // Se tutti i formati sono a stock 0, ripiega sul miglior formato ignorando lo stock
        return findBestFormat(false);
    }
    
    private FormatoProdottoBean findBestFormat(boolean requireStock) {
        // 1. 100 ML
        for (FormatoProdottoBean f : formati) {
            if (f.getFormatoMl() == 100 && (!requireStock || f.getQuantitaMagazzino() > 0)) return f;
        }
        // 2. 50 ML
        for (FormatoProdottoBean f : formati) {
            if (f.getFormatoMl() == 50 && (!requireStock || f.getQuantitaMagazzino() > 0)) return f;
        }
        // 3. Tra 100 e 50 (escluso 100, escluso 50) - preferibilmente il più vicino a 100
        FormatoProdottoBean best = null;
        for (FormatoProdottoBean f : formati) {
            if (f.getFormatoMl() > 50 && f.getFormatoMl() < 100 && (!requireStock || f.getQuantitaMagazzino() > 0)) {
                if (best == null || f.getFormatoMl() > best.getFormatoMl()) {
                    best = f;
                }
            }
        }
        if (best != null) return best;

        // 4. Tra 50 e 30 (incluso 30, escluso 50)
        for (FormatoProdottoBean f : formati) {
            if (f.getFormatoMl() >= 30 && f.getFormatoMl() < 50 && (!requireStock || f.getQuantitaMagazzino() > 0)) {
                if (best == null || f.getFormatoMl() > best.getFormatoMl()) {
                    best = f;
                }
            }
        }
        if (best != null) return best;

        // 5. 2 ML
        for (FormatoProdottoBean f : formati) {
            if (f.getFormatoMl() == 2 && (!requireStock || f.getQuantitaMagazzino() > 0)) return f;
        }

        // 6. Fallback al primo disponibile
        for (FormatoProdottoBean f : formati) {
            if (!requireStock || f.getQuantitaMagazzino() > 0) return f;
        }
        
        return null;
    }



    public List<String> getTutteLeImmagini() {
        List<String> tutte = new ArrayList<>();
        if (fotoPrincipale != null && !fotoPrincipale.trim().isEmpty()) {
            tutte.add(fotoPrincipale.trim());
        }
        for(String img : getListaImmagini()) {
            if (!tutte.contains(img)) {
                tutte.add(img);
            }
        }
        if (schedaInfo != null && !schedaInfo.trim().isEmpty()) {
            if (!tutte.contains(schedaInfo.trim())) {
                tutte.add(schedaInfo.trim());
            }
        }
        return tutte;
    }

    public List<String> getListaImmagini() {
        List<String> result = new ArrayList<>();
        if (immaginiProdotto != null && !immaginiProdotto.trim().isEmpty() && !immaginiProdotto.equals("[]")) {
            String[] arr = immaginiProdotto.replace("[", "").replace("]", "").split(",");
            for (String s : arr) {
                String clean = s.replace("\"", "").trim();
                if (!clean.isEmpty()) result.add(clean);
            }
        }
        return result;
    }

    public String getFamigliaPrincipale() {
        if (famigliaPrincipale != null && !famigliaPrincipale.trim().isEmpty()) {
            return famigliaPrincipale;
        }
        if (accordi != null && !accordi.isEmpty()) {
            for (AccordoBean accordo : accordi) {
                if (accordo.getFamigliaOlfattiva() != null && !accordo.getFamigliaOlfattiva().trim().isEmpty()) {
                    return accordo.getFamigliaOlfattiva();
                }
            }
            if (accordi.get(0).getNome() != null) {
                return accordi.get(0).getNome();
            }
        }
        return "Legnoso";
    }
}








