package model.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;
import model.ConPool;
import model.bean.FormatoProdottoBean;

public class FormatoProdottoDAO {
    public List<FormatoProdottoBean> doRetrieveByProfumo(String idProfumo) {
        List<FormatoProdottoBean> lista = new ArrayList<>();
        String sql = "SELECT * FROM formati_prodotto WHERE id_profumo = ?";
        try (Connection connessione = ConPool.getConnection();
             PreparedStatement dichiarazione = connessione.prepareStatement(sql)) {
            dichiarazione.setString(1, idProfumo);
            try (ResultSet risultato = dichiarazione.executeQuery()) {
                while (risultato.next()) {
                    FormatoProdottoBean bean = new FormatoProdottoBean();
                    bean.setId(risultato.getInt("id"));
                    bean.setIdProfumo(risultato.getString("id_profumo"));
                    bean.setSku(risultato.getString("sku"));
                    bean.setFormatoMl(risultato.getInt("formato_ml"));
                    bean.setPrezzo(risultato.getDouble("prezzo"));
                    
                    double sconto = risultato.getDouble("prezzo_scontato");
                    if (!risultato.wasNull()) {
                        bean.setPrezzoScontato(sconto);
                    }
                    
                    bean.setQuantitaMagazzino(risultato.getInt("quantita_magazzino"));
                    bean.setAttivo(risultato.getBoolean("attivo"));
                    lista.add(bean);
                }
            }
        } catch (SQLException e) {
            throw new RuntimeException("Errore recupero formati", e);
        }
        return lista;
    }

    public void decrementaStock(int idFormato, int quantita) {
        String sql = "UPDATE formati_prodotto SET quantita_magazzino = quantita_magazzino - ? WHERE id = ? AND quantita_magazzino >= ?";
        try (Connection connessione = ConPool.getConnection();
             PreparedStatement dichiarazione = connessione.prepareStatement(sql)) {
            dichiarazione.setInt(1, quantita);
            dichiarazione.setInt(2, idFormato);
            dichiarazione.setInt(3, quantita);
            dichiarazione.executeUpdate();
        } catch (SQLException e) {
            throw new RuntimeException("Errore durante l'aggiornamento dello stock", e);
        }
    }
}
