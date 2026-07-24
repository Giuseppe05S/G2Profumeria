package model.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;
import model.ConPool;
import model.bean.ProfumoBean;
import model.bean.AccordoBean;
import model.dao.FormatoProdottoDAO;
import model.bean.NotaOlfattivaBean;
import model.bean.ProfumiereBean;
import model.bean.FormatoProdottoBean;

public class ProfumoDAO {
    /*La variabile salva la nota olfattiva principale, quella mostrata in alto a sinistra nella card*/
    private static final String FAM_PRINCIPALE_SUBQUERY = "(SELECT a.famiglia_olfattiva FROM profumi_accordi pa JOIN accordi a ON pa.id_accordo = a.id WHERE pa.id_profumo = p.id_profumo ORDER BY pa.intensita DESC LIMIT 1) AS famigliaPrincipale";

    private ProfumoBean mappaRisultato(ResultSet risultato) throws SQLException {
        ProfumoBean bean = new ProfumoBean();
        bean.setIdProfumo(risultato.getString("id_profumo"));
        bean.setNome(risultato.getString("nome"));
        bean.setIdMarchio(risultato.getString("id_marchio"));
        bean.setAnnoUscita(risultato.getString("anno_uscita"));
        bean.setGenere(risultato.getString("genere"));
        bean.setConcentrazione(risultato.getString("concentrazione"));
        bean.setCollezione(risultato.getString("collezione"));
        bean.setFotoPrincipale(risultato.getString("foto_principale"));
        bean.setSchedaInfo(risultato.getString("scheda_info"));
        bean.setDescrizione(risultato.getString("descrizione"));
        bean.setCitazione(risultato.getString("citazione"));
        bean.setMediaVoti(risultato.getDouble("media_voti"));
        bean.setNumeroVoti(risultato.getInt("numero_voti"));
        bean.setStatisticheCommunity(risultato.getString("statistiche_community"));
        bean.setProEContro(risultato.getString("pro_e_contro"));
        bean.setImmaginiProdotto(risultato.getString("immagini_prodotto"));
        try {
            bean.setFamigliaPrincipaleStr(risultato.getString("famigliaPrincipale"));
        } catch (SQLException ignore) {}
        return bean;
    }

    public List<ProfumoBean> doRetrieveAll() {
        List<ProfumoBean> lista = new ArrayList<>();
        String sql = "SELECT p.*, b.nome as brand_name, " + FAM_PRINCIPALE_SUBQUERY + " FROM profumi p LEFT JOIN brand b ON p.id_marchio = b.id LIMIT 100";
        try (Connection connessione = ConPool.getConnection();
             PreparedStatement dichiarazione = connessione.prepareStatement(sql);
             ResultSet risultato = dichiarazione.executeQuery()) {
             
            FormatoProdottoDAO fDao = new FormatoProdottoDAO();
            while (risultato.next()) {
                ProfumoBean bean = mappaRisultato(risultato);
                bean.setNomeBrand(risultato.getString("brand_name"));
                
                List<FormatoProdottoBean> formati = fDao.doRetrieveByProfumo(bean.getIdProfumo());
                bean.setFormati(formati);
                
                if (formati != null && !formati.isEmpty()) {
                    FormatoProdottoBean def = bean.getDefaultFormato();
                    if (def != null) {
                        bean.setPrezzoMinimo(def.getPrezzo());
                        bean.setPrezzoScontato(def.getPrezzoScontato());
                        bean.setFormatoMl(def.getFormatoMl());
                    }
                }
                lista.add(bean);
            }
        } catch (SQLException e) {
            throw new RuntimeException("Errore recupero profumi", e);
        }
        return lista;
    }

    
    public List<ProfumoBean> doRetrieveByBrand(String idMarchio, String idProfumoEscluso, String collezioneEsclusa, int limit) {
        List<ProfumoBean> lista = new ArrayList<>();
        String query = "SELECT p.*, b.nome as brand_name, " + FAM_PRINCIPALE_SUBQUERY + " " +
                       "FROM profumi p " +
                       "LEFT JOIN brand b ON p.id_marchio = b.id " +
                       "WHERE p.id_marchio = ? AND p.id_profumo != ?";
        
        if (collezioneEsclusa != null && !collezioneEsclusa.trim().isEmpty()) {
            query += " AND (p.collezione IS NULL OR p.collezione != ?) ";
        }
        
        query += " ORDER BY p.numero_voti DESC, p.media_voti DESC LIMIT ?";

        try (Connection connessione = ConPool.getConnection();
             PreparedStatement dichiarazione = connessione.prepareStatement(query)) {
            
            dichiarazione.setString(1, idMarchio);
            dichiarazione.setString(2, idProfumoEscluso);
            
            int paramIndex = 3;
            if (collezioneEsclusa != null && !collezioneEsclusa.trim().isEmpty()) {
                dichiarazione.setString(paramIndex++, collezioneEsclusa);
            }
            dichiarazione.setInt(paramIndex, limit);
            
            try (ResultSet risultato = dichiarazione.executeQuery()) {
                FormatoProdottoDAO fDao = new FormatoProdottoDAO();
                while (risultato.next()) {
                    ProfumoBean bean = mappaRisultato(risultato);
                    bean.setNomeBrand(risultato.getString("brand_name"));
                    
                    bean.setFormati(fDao.doRetrieveByProfumo(bean.getIdProfumo()));
                    FormatoProdottoBean def = bean.getDefaultFormato();
                    if (def != null) {
                        bean.setPrezzoMinimo(def.getPrezzo());
                        bean.setPrezzoScontato(def.getPrezzoScontato());
                        bean.setFormatoMl(def.getFormatoMl());
                    }
                    lista.add(bean);
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
            throw new RuntimeException(e);
        }
        return lista;
    }

    public ProfumoBean doRetrieveById(String id) {
        String sql = "SELECT * FROM profumi WHERE id_profumo = ?";
        try (Connection connessione = ConPool.getConnection();
             PreparedStatement dichiarazione = connessione.prepareStatement(sql)) {
            dichiarazione.setString(1, id);
            try (ResultSet risultato = dichiarazione.executeQuery()) {
                if (risultato.next()) {
                    return mappaRisultato(risultato);
                }
            }
        } catch (SQLException e) {
            throw new RuntimeException("Errore recupero profumo per ID", e);
        }
        return null;
    }

    public List<ProfumoBean> doRetrieveCollezione(String collezione, String idMarchio, String idProfumoEscluso, int limit) {
        List<ProfumoBean> lista = new ArrayList<>();
        String query = "SELECT p.*, b.nome as brand_name, " + FAM_PRINCIPALE_SUBQUERY + " " +
                       "FROM profumi p " +
                       "LEFT JOIN brand b ON p.id_marchio = b.id " +
                       "WHERE p.collezione = ? AND p.id_marchio = ? AND p.id_profumo != ? " +
                       "LIMIT ?";
        try (Connection con = ConPool.getConnection();
             PreparedStatement ps_stmt = con.prepareStatement(query)) {
            ps_stmt.setString(1, collezione);
            ps_stmt.setString(2, idMarchio);
            ps_stmt.setString(3, idProfumoEscluso);
            ps_stmt.setInt(4, limit);
            try (ResultSet rs = ps_stmt.executeQuery()) {
                FormatoProdottoDAO fDao = new FormatoProdottoDAO();
                while (rs.next()){
                    ProfumoBean bean = mappaRisultato(rs);
                    bean.setNomeBrand(rs.getString("brand_name"));
                    bean.setFormati(fDao.doRetrieveByProfumo(bean.getIdProfumo()));
                    FormatoProdottoBean def = bean.getDefaultFormato();
                    if (def != null) {
                        bean.setPrezzoMinimo(def.getPrezzo());
                        bean.setPrezzoScontato(def.getPrezzoScontato());
                        bean.setFormatoMl(def.getFormatoMl());
                    }
                    lista.add(bean);
                }
            }
        } catch (SQLException e) {
            throw new RuntimeException("Errore recupero profumi collezione", e);
        }
        return lista;
    }

    public List<ProfumoBean> doRetrieveSimili(String idProfumo, int limit) {
        List<ProfumoBean> lista = new ArrayList<>();
        String query = "SELECT p.*, b.nome as brand_name, " + FAM_PRINCIPALE_SUBQUERY + " " +
                       "FROM profumi_simili ps " +
                       "JOIN profumi p ON ps.id_profumo_simile = p.id_profumo " +
                       "LEFT JOIN brand b ON p.id_marchio = b.id " +
                       "WHERE ps.id_profumo = ? " +
                       "ORDER BY ps.net_votes DESC LIMIT ?";
        try (Connection con = ConPool.getConnection();
             PreparedStatement ps_stmt = con.prepareStatement(query)) {
            ps_stmt.setString(1, idProfumo);
            ps_stmt.setInt(2, limit);
            try (ResultSet rs = ps_stmt.executeQuery()) {
                FormatoProdottoDAO fDao = new FormatoProdottoDAO();
                while (rs.next()) {
                    ProfumoBean bean = mappaRisultato(rs);
                    bean.setNomeBrand(rs.getString("brand_name"));
                    bean.setFormati(fDao.doRetrieveByProfumo(bean.getIdProfumo()));
                    FormatoProdottoBean def = bean.getDefaultFormato();
                    if (def != null) {
                        bean.setPrezzoMinimo(def.getPrezzo());
                        bean.setPrezzoScontato(def.getPrezzoScontato());
                        bean.setFormatoMl(def.getFormatoMl());
                    }
                    lista.add(bean);
                }
            }
        } catch (SQLException e) {
            throw new RuntimeException("Errore recupero profumi simili", e);
        }
        return lista;
    }

    
    
    
    private void appendFilters(StringBuilder sql, List<String> brandIds, List<String> generi, List<String> concentrazioni, List<String> famiglieOlfattive, Double prezzoMinimo, Double prezzoMassimo) {
        if (brandIds != null && !brandIds.isEmpty()) {
            sql.append(" AND p.id_marchio IN (");
            for (int i = 0; i < brandIds.size(); i++) {
                sql.append("?");
                if (i < brandIds.size() - 1) sql.append(",");
            }
            sql.append(") ");
        }
        if (generi != null && !generi.isEmpty()) {
            sql.append(" AND p.genere IN (");
            for (int i = 0; i < generi.size(); i++) {
                sql.append("?");
                if (i < generi.size() - 1) sql.append(",");
            }
            sql.append(") ");
        }
        if (concentrazioni != null && !concentrazioni.isEmpty()) {
            sql.append(" AND p.concentrazione IN (");
            for (int i = 0; i < concentrazioni.size(); i++) {
                sql.append("?");
                if (i < concentrazioni.size() - 1) sql.append(",");
            }
            sql.append(") ");
        }
        if (famiglieOlfattive != null && !famiglieOlfattive.isEmpty()) {
            sql.append(" AND p.id_profumo IN (");
            sql.append("   SELECT pa.id_profumo FROM profumi_accordi pa ");
            sql.append("   JOIN accordi a ON pa.id_accordo = a.id ");
            sql.append("   WHERE (SELECT COUNT(*) FROM profumi_accordi pa2 WHERE pa2.id_profumo = pa.id_profumo AND pa2.intensita >= pa.intensita) <= 3 ");
            sql.append("   AND a.famiglia_olfattiva IN (");
            for (int i = 0; i < famiglieOlfattive.size(); i++) {
                sql.append("?");
                if (i < famiglieOlfattive.size() - 1) sql.append(",");
            }
            sql.append(") ) ");
        }
        // Filtro prezzo tramite subquery su formati_prodotto
        if (prezzoMinimo != null || prezzoMassimo != null) {
            sql.append(" AND EXISTS (SELECT 1 FROM formati_prodotto fp WHERE fp.id_profumo = p.id_profumo AND fp.formato_ml > 5 ");
            if (prezzoMinimo != null) sql.append(" AND COALESCE(fp.prezzo_scontato, fp.prezzo) >= ? ");
            if (prezzoMassimo != null) sql.append(" AND COALESCE(fp.prezzo_scontato, fp.prezzo) <= ? ");
            sql.append(") ");
        }
    }

    private int setFilterParameters(PreparedStatement stmt, int startIndex, List<String> brandIds, List<String> generi, List<String> concentrazioni, List<String> famiglieOlfattive, Double prezzoMinimo, Double prezzoMassimo) throws java.sql.SQLException {
        int index = startIndex;
        if (brandIds != null && !brandIds.isEmpty()) {
            for (String b : brandIds) {
                stmt.setString(index++, b);
            }
        }
        if (generi != null && !generi.isEmpty()) {
            for (String g : generi) {
                stmt.setString(index++, g);
            }
        }
        if (concentrazioni != null && !concentrazioni.isEmpty()) {
            for (String c : concentrazioni) {
                stmt.setString(index++, c);
            }
        }
        if (famiglieOlfattive != null && !famiglieOlfattive.isEmpty()) {
            for (String f : famiglieOlfattive) {
                stmt.setString(index++, f);
            }
        }
        if (prezzoMinimo != null || prezzoMassimo != null) {
            if (prezzoMinimo != null) stmt.setDouble(index++, prezzoMinimo);
            if (prezzoMassimo != null) stmt.setDouble(index++, prezzoMassimo);
        }
        return index;
    }

    public int doRetrieveCatalogoCount(List<String> brandIds, List<String> generi, List<String> concentrazioni, List<String> famiglieOlfattive, Double prezzoMinimo, Double prezzoMassimo) {
        StringBuilder sql = new StringBuilder("SELECT COUNT(*) FROM profumi p WHERE 1=1 ");
        appendFilters(sql, brandIds, generi, concentrazioni, famiglieOlfattive, prezzoMinimo, prezzoMassimo);
        
        try (Connection connessione = ConPool.getConnection();
             PreparedStatement dichiarazione = connessione.prepareStatement(sql.toString())) {
            
            setFilterParameters(dichiarazione, 1, brandIds, generi, concentrazioni, famiglieOlfattive, prezzoMinimo, prezzoMassimo);
            
            try (ResultSet risultato = dichiarazione.executeQuery()) {
                if (risultato.next()) {
                    return risultato.getInt(1);
                }
            }
        } catch (SQLException e) {
            throw new RuntimeException("Errore recupero conteggio catalogo", e);
        }
        return 0;
    }

    public List<ProfumoBean> doRetrieveCatalogo(List<String> brandIds, List<String> generi, List<String> concentrazioni, List<String> famiglieOlfattive, Double prezzoMinimo, Double prezzoMassimo, String sort, int limit, int offset) {
        List<ProfumoBean> lista = new ArrayList<>();
        StringBuilder sql = new StringBuilder();
        
        String subquery = FAM_PRINCIPALE_SUBQUERY;
        if (famiglieOlfattive != null && !famiglieOlfattive.isEmpty()) {
            StringBuilder sb = new StringBuilder();
            sb.append("(SELECT a.famiglia_olfattiva FROM profumi_accordi pa JOIN accordi a ON pa.id_accordo = a.id WHERE pa.id_profumo = p.id_profumo ORDER BY CASE WHEN a.famiglia_olfattiva IN (");
            for (int i = 0; i < famiglieOlfattive.size(); i++) {
                sb.append("?");
                if (i < famiglieOlfattive.size() - 1) sb.append(",");
            }
            sb.append(") THEN 0 ELSE 1 END ASC, pa.intensita DESC LIMIT 1) AS famigliaPrincipale");
            subquery = sb.toString();
        }
        
        sql.append("SELECT p.*, b.nome AS nomeBrand, " + subquery + ", ");
        sql.append("(SELECT prezzo FROM formati_prodotto f WHERE f.id_profumo = p.id_profumo ORDER BY prezzo ASC LIMIT 1) AS prezzoMinimo, ");
        sql.append("(SELECT prezzo_scontato FROM formati_prodotto f WHERE f.id_profumo = p.id_profumo ORDER BY prezzo ASC LIMIT 1) AS prezzoScontato, ");
        sql.append("(SELECT MAX(formato_ml) FROM formati_prodotto f WHERE f.id_profumo = p.id_profumo) AS formatoMl ");
        sql.append("FROM profumi p ");
        sql.append("LEFT JOIN brand b ON p.id_marchio = b.id ");
        sql.append("WHERE 1=1 ");
        
        appendFilters(sql, brandIds, generi, concentrazioni, famiglieOlfattive, prezzoMinimo, prezzoMassimo);
        
        // Ordinamento
        if ("price_asc".equals(sort)) {
            sql.append("ORDER BY prezzoMinimo ASC ");
        } else if ("price_desc".equals(sort)) {
            sql.append("ORDER BY prezzoMinimo DESC ");
        } else if ("name_asc".equals(sort)) {
            sql.append("ORDER BY p.nome ASC ");
        } else {
            // Predefinito
            sql.append("ORDER BY p.numero_voti DESC, p.media_voti DESC ");
        }
        
        sql.append("LIMIT ? OFFSET ?");
        
        try (Connection connessione = ConPool.getConnection();
             PreparedStatement dichiarazione = connessione.prepareStatement(sql.toString())) {
            
            int index = 1;
            if (famiglieOlfattive != null && !famiglieOlfattive.isEmpty()) {
                for (String f : famiglieOlfattive) {
                    dichiarazione.setString(index++, f);
                }
            }
            
            index = setFilterParameters(dichiarazione, index, brandIds, generi, concentrazioni, famiglieOlfattive, prezzoMinimo, prezzoMassimo);
            dichiarazione.setInt(index++, limit);
            dichiarazione.setInt(index++, offset);
            
            try (ResultSet risultato = dichiarazione.executeQuery()) {
                FormatoProdottoDAO fDao = new FormatoProdottoDAO();
                while (risultato.next()) {
                    ProfumoBean bean = mappaRisultato(risultato);
                    bean.setNomeBrand(risultato.getString("nomeBrand"));
                    bean.setPrezzoMinimo(risultato.getDouble("prezzoMinimo"));
                    double ps = risultato.getDouble("prezzoScontato");
                    if (!risultato.wasNull())
                        bean.setPrezzoScontato(ps);
                    int fml = risultato.getInt("formatoMl");
                    if (!risultato.wasNull())
                        bean.setFormatoMl(fml);
                    
                    bean.setFormati(fDao.doRetrieveByProfumo(bean.getIdProfumo()));
                    FormatoProdottoBean def = bean.getDefaultFormato();
                    if (def != null) {
                        bean.setPrezzoMinimo(def.getPrezzo());
                        bean.setPrezzoScontato(def.getPrezzoScontato());
                        bean.setFormatoMl(def.getFormatoMl());
                    }
                    lista.add(bean);
                }
            }
        } catch (SQLException e) {
            throw new RuntimeException("Errore recupero catalogo", e);
        }
        return lista;
    }

    public List<ProfumoBean> doRetrieveNovita(int limit) {
        List<ProfumoBean> lista = new ArrayList<>();
        String sql = "SELECT p.*, b.nome AS nomeBrand, " + FAM_PRINCIPALE_SUBQUERY + ", " +
                     "(SELECT prezzo FROM formati_prodotto f WHERE f.id_profumo = p.id_profumo ORDER BY prezzo ASC LIMIT 1) AS prezzoMinimo, " +
                     "(SELECT prezzo_scontato FROM formati_prodotto f WHERE f.id_profumo = p.id_profumo ORDER BY prezzo ASC LIMIT 1) AS prezzoScontato, " +
                     "(SELECT MAX(formato_ml) FROM formati_prodotto f WHERE f.id_profumo = p.id_profumo) AS formatoMl " +
                     "FROM profumi p " +
                     "JOIN brand b ON p.id_marchio = b.id " +
                     "WHERE p.numero_voti >= 150 " +
                     "ORDER BY p.anno_uscita DESC, p.media_voti DESC " +
                     "LIMIT ?";
        try (Connection connessione = ConPool.getConnection();
             PreparedStatement dichiarazione = connessione.prepareStatement(sql)) {
            dichiarazione.setInt(1, limit);
            try (ResultSet risultato = dichiarazione.executeQuery()) {
                FormatoProdottoDAO fDao = new FormatoProdottoDAO();
                while (risultato.next()) {
                    ProfumoBean bean = mappaRisultato(risultato);
                    bean.setNomeBrand(risultato.getString("nomeBrand"));
                    bean.setPrezzoMinimo(risultato.getDouble("prezzoMinimo"));
                    double ps = risultato.getDouble("prezzoScontato");
                    if (!risultato.wasNull()) bean.setPrezzoScontato(ps);
                    int fml = risultato.getInt("formatoMl");
                    if (!risultato.wasNull()) bean.setFormatoMl(fml);
                    
                    bean.setFormati(fDao.doRetrieveByProfumo(bean.getIdProfumo()));
                    FormatoProdottoBean def = bean.getDefaultFormato();
                    if (def != null) {
                        bean.setPrezzoMinimo(def.getPrezzo());
                        bean.setPrezzoScontato(def.getPrezzoScontato());
                        bean.setFormatoMl(def.getFormatoMl());
                    }
                    lista.add(bean);
                }
            }
        } catch (SQLException e) {
            throw new RuntimeException("Errore recupero novita", e);
        }
        return lista;
    }

    public List<NotaOlfattivaBean> doRetrieveNotePerLivello(String idProfumo, String livello) {
        List<NotaOlfattivaBean> listaNote = new ArrayList<>();
        String sql = "SELECT n.* FROM note_olfattive n JOIN profumi_note pn ON n.id = pn.id_nota WHERE pn.id_profumo = ? AND pn.livello = ?";
        try (Connection connessione = ConPool.getConnection();
             PreparedStatement dichiarazione = connessione.prepareStatement(sql)) {
            dichiarazione.setString(1, idProfumo);
            dichiarazione.setString(2, livello);
            try (ResultSet risultato = dichiarazione.executeQuery()) {
                while (risultato.next()) {
                    NotaOlfattivaBean nota = new NotaOlfattivaBean();
                    nota.setId(risultato.getString("id"));
                    nota.setNome(risultato.getString("nome"));
                    nota.setIconaPrincipale(risultato.getString("icona_principale"));
                    listaNote.add(nota);
                }
            }
        } catch (SQLException e) {
            throw new RuntimeException("Errore recupero note profumo", e);
        }
        return listaNote;
    }

    public ProfumoBean doRetrieveCompletoById(String id) {
        String sql = "SELECT p.*, b.nome AS nomeBrand, " + FAM_PRINCIPALE_SUBQUERY + " " +
                     "FROM profumi p " +
                     "JOIN brand b ON p.id_marchio = b.id " +
                     "WHERE p.id_profumo = ?";
        try (Connection connessione = ConPool.getConnection();
             PreparedStatement dichiarazione = connessione.prepareStatement(sql)) {
            dichiarazione.setString(1, id);
            try (ResultSet risultato = dichiarazione.executeQuery()) {
                if (risultato.next()) {
                    ProfumoBean bean = mappaRisultato(risultato);
                    // Mappa nomeBrand
                    bean.setNomeBrand(risultato.getString("nomeBrand"));
                    
                    // Recupera formati
                    FormatoProdottoDAO fDao = new FormatoProdottoDAO();
                    bean.setFormati(fDao.doRetrieveByProfumo(bean.getIdProfumo()));
                    
                    FormatoProdottoBean def = bean.getDefaultFormato();
                    if (def != null) {
                        bean.setPrezzoMinimo(def.getPrezzo());
                        bean.setPrezzoScontato(def.getPrezzoScontato());
                        bean.setFormatoMl(def.getFormatoMl());
                    }

                    // Recupera Note Olfattive
                    bean.setNoteTesta(doRetrieveNotePerLivello(id, "testa"));
                    bean.setNoteCuore(doRetrieveNotePerLivello(id, "cuore"));
                    bean.setNoteFondo(doRetrieveNotePerLivello(id, "fondo"));
                    bean.setNoteGeneriche(doRetrieveNotePerLivello(id, "generic"));
                    
                    // Recupera Accordi
                    bean.setAccordi(doRetrieveAccordi(id, connessione));
                    
                    // Recupera Profumieri
                    bean.setProfumieri(doRetrieveProfumieri(id, connessione));
                    
                    return bean;
                }
            }
        } catch (SQLException e) {
            throw new RuntimeException("Errore recupero profumo completo", e);
        }
        return null;
    }

    private List<AccordoBean> doRetrieveAccordi(String idProfumo, Connection connessione) throws SQLException {
        List<AccordoBean> lista = new ArrayList<>();
        String sql = "SELECT a.*, pa.intensita FROM accordi a JOIN profumi_accordi pa ON a.id = pa.id_accordo WHERE pa.id_profumo = ? ORDER BY pa.intensita DESC";
        try (PreparedStatement stmt = connessione.prepareStatement(sql)) {
            stmt.setString(1, idProfumo);
            try (ResultSet rs = stmt.executeQuery()) {
                while(rs.next()) {
                    AccordoBean b = new AccordoBean();
                    b.setId(rs.getString("id"));
                    b.setNome(rs.getString("nome"));
                    b.setFamigliaOlfattiva(rs.getString("famiglia_olfattiva"));
                    b.setColoreBarra(rs.getString("colore_barra"));
                    b.setColoreTesto(rs.getString("colore_testo"));
                    b.setConteggioFragranze(rs.getInt("intensita")); 
                    lista.add(b);
                }
            }
        }
        return lista;
    }

    private List<ProfumiereBean> doRetrieveProfumieri(String idProfumo, Connection connessione) throws SQLException {
        List<ProfumiereBean> lista = new ArrayList<>();
        String sql = "SELECT p.* FROM profumieri p JOIN profumi_profumieri pp ON p.id = pp.id_profumiere WHERE pp.id_profumo = ?";
        try (PreparedStatement stmt = connessione.prepareStatement(sql)) {
            stmt.setString(1, idProfumo);
            try (ResultSet rs = stmt.executeQuery()) {
                while(rs.next()) {
                    ProfumiereBean b = new ProfumiereBean();
                    b.setId(rs.getString("id"));
                    b.setNome(rs.getString("nome"));
                    b.setUrlFoto(rs.getString("url_foto"));
                    lista.add(b);
                }
            }
        }
        return lista;
    }


    public List<ProfumoBean> doRetrieveBySearchQuery(String query, int limit) {
        List<ProfumoBean> lista = new ArrayList<>();
        String sql = "SELECT p.*, b.nome AS nomeBrand, " + FAM_PRINCIPALE_SUBQUERY + " " +
                     "FROM profumi p " +
                     "LEFT JOIN brand b ON p.id_marchio = b.id " +
                     "WHERE p.nome LIKE ? OR b.nome LIKE ? " +
                     "ORDER BY p.numero_voti DESC " +
                     "LIMIT ?";
                     
        try (Connection connessione = ConPool.getConnection();
             PreparedStatement dichiarazione = connessione.prepareStatement(sql)) {
             
            String likeQuery = "%" + query + "%";
            dichiarazione.setString(1, likeQuery);
            dichiarazione.setString(2, likeQuery);
            dichiarazione.setInt(3, limit);
            
            try (ResultSet risultato = dichiarazione.executeQuery()) {
                FormatoProdottoDAO fDao = new FormatoProdottoDAO();
                while (risultato.next()) {
                    ProfumoBean bean = mappaRisultato(risultato);
                    bean.setNomeBrand(risultato.getString("nomeBrand"));
                    
                    // Recupera formati per calcolare prezzo min/max
                    List<FormatoProdottoBean> formati = fDao.doRetrieveByProfumo(bean.getIdProfumo());
                    bean.setFormati(formati);
                    
                    if (formati != null && !formati.isEmpty()) {
                        FormatoProdottoBean def = bean.getDefaultFormato();
                        if (def != null) {
                            bean.setPrezzoMinimo(def.getPrezzo());
                            bean.setPrezzoScontato(def.getPrezzoScontato());
                            bean.setFormatoMl(def.getFormatoMl());
                        } else {
                            double prezzoMinimo = Double.MAX_VALUE;
                            double prezzoMassimo = 0.0;
                            for (FormatoProdottoBean f : formati) {
                                double price = f.getPrezzoScontato() != null ? f.getPrezzoScontato() : f.getPrezzo();
                                if (price < prezzoMinimo) prezzoMinimo = price;
                                if (price > prezzoMassimo) prezzoMassimo = price;
                            }
                            bean.setPrezzoMinimo(prezzoMinimo);
                        }
                    }
                    lista.add(bean);
                }
            }
        } catch (SQLException e) {
            throw new RuntimeException("Errore ricerca ajax", e);
        }
        return lista;
    }

    public void doSave(ProfumoBean profumo) {
        try (Connection con = ConPool.getConnection()) {
            PreparedStatement ps = con.prepareStatement(
                    "INSERT INTO profumi (id_profumo, nome, id_marchio, anno_uscita, genere, concentrazione, collezione, foto_principale, scheda_info, descrizione, citazione, media_voti, numero_voti, statistiche_community, pro_e_contro, immagini_prodotto) VALUES (?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?)");
            
            // Generate a random ID if it's missing (assuming the format PR-xxx)
            if (profumo.getIdProfumo() == null || profumo.getIdProfumo().trim().isEmpty()) {
                profumo.setIdProfumo("PR" + java.util.UUID.randomUUID().toString().substring(0, 8).toUpperCase());
            }

            ps.setString(1, profumo.getIdProfumo());
            ps.setString(2, profumo.getNome());
            ps.setString(3, profumo.getIdMarchio());
            ps.setString(4, profumo.getAnnoUscita());
            ps.setString(5, profumo.getGenere());
            ps.setString(6, profumo.getConcentrazione());
            ps.setString(7, profumo.getCollezione());
            ps.setString(8, profumo.getFotoPrincipale());
            ps.setString(9, profumo.getSchedaInfo());
            ps.setString(10, profumo.getDescrizione());
            ps.setString(11, profumo.getCitazione());
            ps.setDouble(12, profumo.getMediaVoti());
            ps.setInt(13, profumo.getNumeroVoti());
            ps.setString(14, profumo.getStatisticheCommunity());
            ps.setString(15, profumo.getProEContro());
            ps.setString(16, profumo.getImmaginiProdotto());

            ps.executeUpdate();
        } catch (SQLException e) {
            throw new RuntimeException("Errore inserimento profumo", e);
        }
    }

    public void doUpdate(ProfumoBean profumo) {
        try (Connection con = ConPool.getConnection()) {
            PreparedStatement ps = con.prepareStatement(
                    "UPDATE profumi SET nome=?, id_marchio=?, anno_uscita=?, genere=?, concentrazione=?, collezione=?, foto_principale=?, scheda_info=?, descrizione=?, citazione=?, media_voti=?, numero_voti=?, statistiche_community=?, pro_e_contro=?, immagini_prodotto=? WHERE id_profumo=?");
            
            ps.setString(1, profumo.getNome());
            ps.setString(2, profumo.getIdMarchio());
            ps.setString(3, profumo.getAnnoUscita());
            ps.setString(4, profumo.getGenere());
            ps.setString(5, profumo.getConcentrazione());
            ps.setString(6, profumo.getCollezione());
            ps.setString(7, profumo.getFotoPrincipale());
            ps.setString(8, profumo.getSchedaInfo());
            ps.setString(9, profumo.getDescrizione());
            ps.setString(10, profumo.getCitazione());
            ps.setDouble(11, profumo.getMediaVoti());
            ps.setInt(12, profumo.getNumeroVoti());
            ps.setString(13, profumo.getStatisticheCommunity());
            ps.setString(14, profumo.getProEContro());
            ps.setString(15, profumo.getImmaginiProdotto());
            ps.setString(16, profumo.getIdProfumo());

            ps.executeUpdate();
        } catch (SQLException e) {
            throw new RuntimeException("Errore aggiornamento profumo", e);
        }
    }

    public void doDelete(String idProfumo) {
        try (Connection con = ConPool.getConnection()) {
            // Eliminiamo anche le dipendenze nella tabella ponte
            PreparedStatement psNotes = con.prepareStatement("DELETE FROM profumi_note WHERE id_profumo=?");
            psNotes.setString(1, idProfumo);
            psNotes.executeUpdate();

            PreparedStatement psAccords = con.prepareStatement("DELETE FROM profumi_accordi WHERE id_profumo=?");
            psAccords.setString(1, idProfumo);
            psAccords.executeUpdate();
            
            PreparedStatement psProfumieri = con.prepareStatement("DELETE FROM profumi_profumieri WHERE id_profumo=?");
            psProfumieri.setString(1, idProfumo);
            psProfumieri.executeUpdate();
            
            PreparedStatement psFormati = con.prepareStatement("DELETE FROM formati_prodotto WHERE id_profumo=?");
            psFormati.setString(1, idProfumo);
            psFormati.executeUpdate();

            PreparedStatement ps = con.prepareStatement("DELETE FROM profumi WHERE id_profumo=?");
            ps.setString(1, idProfumo);
            ps.executeUpdate();
        } catch (SQLException e) {
            throw new RuntimeException("Errore eliminazione profumo", e);
        }
    }
}





