package model.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;
import model.ConPool;
import model.bean.OrdineBean;
import model.bean.VoceOrdineBean;

public class OrdineDAO {
    
    public List<OrdineBean> doRetrieveByUtente(int idUtente) {
        List<OrdineBean> lista = new ArrayList<>();
        String sql = "SELECT * FROM ordini WHERE id_utente = ?";
        try (Connection connessione = ConPool.getConnection();
             PreparedStatement dichiarazione = connessione.prepareStatement(sql)) {
            dichiarazione.setInt(1, idUtente);
            try (ResultSet risultato = dichiarazione.executeQuery()) {
                while (risultato.next()) {
                    OrdineBean bean = new OrdineBean();
                    bean.setId(risultato.getInt("id"));
                    bean.setIdUtente(risultato.getInt("id_utente"));
                    bean.setStato(risultato.getString("stato"));
                    bean.setImportoTotale(risultato.getDouble("importo_totale"));
                    bean.setCostoSpedizione(risultato.getDouble("costo_spedizione"));
                    bean.setIdIndirizzoSpedizione(risultato.getInt("id_indirizzo_spedizione"));
                    bean.setDataOrdine(risultato.getTimestamp("data_ordine"));
                    bean.setNoteOrdine(risultato.getString("note_ordine"));
                    
                    // Recupero anche le voci per questo ordine
                    bean.setVoci(doRetrieveVociByOrdine(bean.getId(), connessione));
                    
                    lista.add(bean);
                }
            }
        } catch (SQLException e) {
            throw new RuntimeException("Errore recupero ordini", e);
        }
        return lista;
    }

    private List<VoceOrdineBean> doRetrieveVociByOrdine(int idOrdine, Connection connessione) throws SQLException {
        List<VoceOrdineBean> voci = new ArrayList<>();
        String sql = "SELECT vo.*, p.nome, p.foto_principale, fp.formato_ml " +
                     "FROM voci_ordine vo " +
                     "JOIN formati_prodotto fp ON vo.id_formato = fp.id " +
                     "JOIN profumi p ON fp.id_profumo = p.id_profumo " +
                     "WHERE vo.id_ordine = ?";
        try (PreparedStatement dichiarazione = connessione.prepareStatement(sql)) {
            dichiarazione.setInt(1, idOrdine);
            try (ResultSet risultato = dichiarazione.executeQuery()) {
                while (risultato.next()) {
                    VoceOrdineBean voce = new VoceOrdineBean();
                    voce.setId(risultato.getInt("id"));
                    voce.setIdOrdine(risultato.getInt("id_ordine"));
                    voce.setIdFormato(risultato.getInt("id_formato"));
                    voce.setQuantita(risultato.getInt("quantita"));
                    voce.setPrezzoUnitario(risultato.getDouble("prezzo_unitario"));
                    voce.setNomeProfumo(risultato.getString("nome"));
                    voce.setFotoPrincipale(risultato.getString("foto_principale"));
                    voce.setFormatoMl(risultato.getInt("formato_ml"));
                    voci.add(voce);
                }
            }
        }
        return voci;
    }
    public List<OrdineBean> doRetrieveAll() {
        List<OrdineBean> lista = new ArrayList<>();
        String sql = "SELECT * FROM ordini";
        try (Connection connessione = ConPool.getConnection();
             PreparedStatement dichiarazione = connessione.prepareStatement(sql);
             ResultSet risultato = dichiarazione.executeQuery()) {
            while (risultato.next()) {
                OrdineBean bean = new OrdineBean();
                bean.setId(risultato.getInt("id"));
                bean.setIdUtente(risultato.getInt("id_utente"));
                bean.setStato(risultato.getString("stato"));
                bean.setImportoTotale(risultato.getDouble("importo_totale"));
                bean.setCostoSpedizione(risultato.getDouble("costo_spedizione"));
                bean.setIdIndirizzoSpedizione(risultato.getInt("id_indirizzo_spedizione"));
                bean.setDataOrdine(risultato.getTimestamp("data_ordine"));
                bean.setNoteOrdine(risultato.getString("note_ordine"));
                
                bean.setVoci(doRetrieveVociByOrdine(bean.getId(), connessione));
                lista.add(bean);
            }
        } catch (SQLException e) {
            throw new RuntimeException("Errore recupero tutti gli ordini", e);
        }
        return lista;
    }

    public OrdineBean doRetrieveById(int id) {
        String sql = "SELECT * FROM ordini WHERE id = ?";
        try (Connection connessione = ConPool.getConnection();
             PreparedStatement dichiarazione = connessione.prepareStatement(sql)) {
            dichiarazione.setInt(1, id);
            try (ResultSet risultato = dichiarazione.executeQuery()) {
                if (risultato.next()) {
                    OrdineBean bean = new OrdineBean();
                    bean.setId(risultato.getInt("id"));
                    bean.setIdUtente(risultato.getInt("id_utente"));
                    bean.setStato(risultato.getString("stato"));
                    bean.setImportoTotale(risultato.getDouble("importo_totale"));
                    bean.setCostoSpedizione(risultato.getDouble("costo_spedizione"));
                    bean.setIdIndirizzoSpedizione(risultato.getInt("id_indirizzo_spedizione"));
                    bean.setDataOrdine(risultato.getTimestamp("data_ordine"));
                    bean.setNoteOrdine(risultato.getString("note_ordine"));
                    bean.setVoci(doRetrieveVociByOrdine(bean.getId(), connessione));
                    return bean;
                }
            }
        } catch (SQLException e) {
            throw new RuntimeException("Errore recupero ordine per ID", e);
        }
        return null;
    }

    public int doSave(OrdineBean ordine) {
        String sql = "INSERT INTO ordini (id_utente, stato, importo_totale, costo_spedizione, id_indirizzo_spedizione, note_ordine) VALUES (?, ?, ?, ?, ?, ?)";
        try (Connection connessione = ConPool.getConnection();
             PreparedStatement dichiarazione = connessione.prepareStatement(sql, java.sql.Statement.RETURN_GENERATED_KEYS)) {
            dichiarazione.setInt(1, ordine.getIdUtente());
            dichiarazione.setString(2, ordine.getStato());
            dichiarazione.setDouble(3, ordine.getImportoTotale());
            dichiarazione.setDouble(4, ordine.getCostoSpedizione());
            dichiarazione.setInt(5, ordine.getIdIndirizzoSpedizione());
            dichiarazione.setString(6, ordine.getNoteOrdine());
            dichiarazione.executeUpdate();
            
            int idOrdine = -1;
            try (ResultSet rs = dichiarazione.getGeneratedKeys()) {
                if (rs.next()) {
                    idOrdine = rs.getInt(1);
                    ordine.setId(idOrdine);
                }
            }
            
            if (idOrdine != -1 && ordine.getVoci() != null && !ordine.getVoci().isEmpty()) {
                String sqlVoce = "INSERT INTO voci_ordine (id_ordine, id_formato, quantita, prezzo_unitario) VALUES (?, ?, ?, ?)";
                try (PreparedStatement psVoce = connessione.prepareStatement(sqlVoce)) {
                    for (VoceOrdineBean voce : ordine.getVoci()) {
                        psVoce.setInt(1, idOrdine);
                        psVoce.setInt(2, voce.getIdFormato());
                        psVoce.setInt(3, voce.getQuantita());
                        psVoce.setDouble(4, voce.getPrezzoUnitario());
                        /*questo metodo permette di aggiungere tutte comprimere tutte le insert
                        * in un unico blocco, per evitare di inviare più insert, le carichiamo
                        * prima tutte e poi le eseguiamo con executeBatch*/
                        psVoce.addBatch();
                    }
                    psVoce.executeBatch();
                }
            }
            
            return idOrdine;
        } catch (SQLException e) {
            throw new RuntimeException("Errore salvataggio ordine", e);
        }
    }

    public void doUpdate(OrdineBean ordine) {
        String sql = "UPDATE ordini SET id_utente=?, stato=?, importo_totale=?, costo_spedizione=?, id_indirizzo_spedizione=?, note_ordine=? WHERE id=?";
        try (Connection connessione = ConPool.getConnection();
             PreparedStatement dichiarazione = connessione.prepareStatement(sql)) {
            dichiarazione.setInt(1, ordine.getIdUtente());
            dichiarazione.setString(2, ordine.getStato());
            dichiarazione.setDouble(3, ordine.getImportoTotale());
            dichiarazione.setDouble(4, ordine.getCostoSpedizione());
            dichiarazione.setInt(5, ordine.getIdIndirizzoSpedizione());
            dichiarazione.setString(6, ordine.getNoteOrdine());
            dichiarazione.setInt(7, ordine.getId());
            dichiarazione.executeUpdate();
        } catch (SQLException e) {
            throw new RuntimeException("Errore aggiornamento ordine", e);
        }
    }

    public void doDelete(int id) {
        try (Connection connessione = ConPool.getConnection()) {
            PreparedStatement psVoci = connessione.prepareStatement("DELETE FROM voci_ordine WHERE id_ordine=?");
            psVoci.setInt(1, id);
            psVoci.executeUpdate();

            PreparedStatement psOrdine = connessione.prepareStatement("DELETE FROM ordini WHERE id=?");
            psOrdine.setInt(1, id);
            psOrdine.executeUpdate();
        } catch (SQLException e) {
            throw new RuntimeException("Errore eliminazione ordine", e);
        }
    }
}
