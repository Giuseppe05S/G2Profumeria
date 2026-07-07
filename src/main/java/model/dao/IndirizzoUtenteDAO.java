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
}
