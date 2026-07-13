package model.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;
import model.ConPool;
import model.bean.IndirizzoUtenteBean;

public class IndirizzoUtenteDAO {
    public List<IndirizzoUtenteBean> doRetrieveByUtente(int idUtente) {
        List<IndirizzoUtenteBean> lista = new ArrayList<>();
        String sql = "SELECT * FROM indirizzi_utenti WHERE id_utente = ?";
        try (Connection connessione = ConPool.getConnection();
             PreparedStatement dichiarazione = connessione.prepareStatement(sql)) {
            dichiarazione.setInt(1, idUtente);
            try (ResultSet risultato = dichiarazione.executeQuery()) {
                while (risultato.next()) {
                    IndirizzoUtenteBean bean = new IndirizzoUtenteBean();
                    bean.setId(risultato.getInt("id"));
                    bean.setIdUtente(risultato.getInt("id_utente"));
                    bean.setVia(risultato.getString("via"));
                    bean.setCitta(risultato.getString("citta"));
                    bean.setCap(risultato.getString("cap"));
                    bean.setPaese(risultato.getString("paese"));
                    bean.setPredefinito(risultato.getBoolean("predefinito"));
                    lista.add(bean);
                }
            }
        } catch (SQLException e) {
            throw new RuntimeException("Errore recupero indirizzi", e);
        }
        return lista;
    }

    public void doSave(IndirizzoUtenteBean indirizzo) {
        String sql = "INSERT INTO indirizzi_utenti (id_utente, via, citta, cap, paese, predefinito) VALUES (?, ?, ?, ?, ?, ?)";
        try (Connection connessione = ConPool.getConnection();
             PreparedStatement dichiarazione = connessione.prepareStatement(sql)) {
            dichiarazione.setInt(1, indirizzo.getIdUtente());
            dichiarazione.setString(2, indirizzo.getVia());
            dichiarazione.setString(3, indirizzo.getCitta());
            dichiarazione.setString(4, indirizzo.getCap());
            dichiarazione.setString(5, indirizzo.getPaese());
            dichiarazione.setBoolean(6, indirizzo.isPredefinito());
            dichiarazione.executeUpdate();
        } catch (SQLException e) {
            throw new RuntimeException("Errore salvataggio indirizzo", e);
        }
    }

    public void doUpdate(IndirizzoUtenteBean indirizzo) {
        String sql = "UPDATE indirizzi_utenti SET via = ?, citta = ?, cap = ?, paese = ?, predefinito = ? WHERE id = ? AND id_utente = ?";
        try (Connection connessione = ConPool.getConnection();
             PreparedStatement dichiarazione = connessione.prepareStatement(sql)) {
            dichiarazione.setString(1, indirizzo.getVia());
            dichiarazione.setString(2, indirizzo.getCitta());
            dichiarazione.setString(3, indirizzo.getCap());
            dichiarazione.setString(4, indirizzo.getPaese());
            dichiarazione.setBoolean(5, indirizzo.isPredefinito());
            dichiarazione.setInt(6, indirizzo.getId());
            dichiarazione.setInt(7, indirizzo.getIdUtente());
            dichiarazione.executeUpdate();
        } catch (SQLException e) {
            throw new RuntimeException("Errore aggiornamento indirizzo", e);
        }
    }

    public void doDelete(int id, int idUtente) {
        String sql = "DELETE FROM indirizzi_utenti WHERE id = ? AND id_utente = ?";
        try (Connection connessione = ConPool.getConnection();
             PreparedStatement dichiarazione = connessione.prepareStatement(sql)) {
            dichiarazione.setInt(1, id);
            dichiarazione.setInt(2, idUtente);
            dichiarazione.executeUpdate();
        } catch (SQLException e) {
            throw new RuntimeException("Errore cancellazione indirizzo", e);
        }
    }
}
