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
        String sql = "SELECT * FROM voci_ordine WHERE id_ordine = ?";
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
                    voci.add(voce);
                }
            }
        }
        return voci;
    }
}
