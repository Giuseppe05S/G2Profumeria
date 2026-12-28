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

    public FormatoProdottoBean doRetrieveById(int idFormato) {
        String sql = "SELECT * FROM formati_prodotto WHERE id = ?";
        try (Connection connessione = ConPool.getConnection();
             PreparedStatement dichiarazione = connessione.prepareStatement(sql)) {
            dichiarazione.setInt(1, idFormato);
            try (ResultSet risultato = dichiarazione.executeQuery()) {
                if (risultato.next()) {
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
                    return bean;
                }
            }
        } catch (SQLException e) {
            throw new RuntimeException("Errore recupero formato per id", e);
        }
        return null;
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

    public void doUpdate(FormatoProdottoBean f) {
        String sql = "UPDATE formati_prodotto SET prezzo = ?, prezzo_scontato = ?, quantita_magazzino = ? WHERE id = ?";
        try (Connection connessione = ConPool.getConnection();
             PreparedStatement dichiarazione = connessione.prepareStatement(sql)) {
            dichiarazione.setDouble(1, f.getPrezzo());
            if (f.getPrezzoScontato() > 0) {
                dichiarazione.setDouble(2, f.getPrezzoScontato());
            } else {
                dichiarazione.setNull(2, java.sql.Types.DECIMAL);
            }
            dichiarazione.setInt(3, f.getQuantitaMagazzino());
            dichiarazione.setInt(4, f.getId());
            dichiarazione.executeUpdate();
        } catch (SQLException e) {
            throw new RuntimeException("Errore aggiornamento formato", e);
        }
    }
    public void doSave(FormatoProdottoBean f) {
        String sql = "INSERT INTO formati_prodotto (id_profumo, sku, formato_ml, prezzo, prezzo_scontato, quantita_magazzino, attivo) VALUES (?, ?, ?, ?, ?, ?, ?)";
        try (Connection connessione = ConPool.getConnection();
             PreparedStatement dichiarazione = connessione.prepareStatement(sql)) {
            dichiarazione.setString(1, f.getIdProfumo());
            dichiarazione.setString(2, f.getSku());
            dichiarazione.setInt(3, f.getFormatoMl());
            dichiarazione.setDouble(4, f.getPrezzo());
            if (f.getPrezzoScontato() != null && f.getPrezzoScontato() > 0) {
                dichiarazione.setDouble(5, f.getPrezzoScontato());
            } else {
                dichiarazione.setNull(5, java.sql.Types.DECIMAL);
            }
            dichiarazione.setInt(6, f.getQuantitaMagazzino());
            dichiarazione.setBoolean(7, f.isAttivo());
            dichiarazione.executeUpdate();
        } catch (SQLException e) {
            throw new RuntimeException("Errore inserimento nuovo formato", e);
        }
    }
}
