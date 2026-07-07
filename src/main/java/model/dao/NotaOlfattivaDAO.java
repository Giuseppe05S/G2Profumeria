package model.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;
import model.ConPool;
import model.bean.NotaOlfattivaBean;

public class NotaOlfattivaDAO {
    public List<NotaOlfattivaBean> doRetrieveAll() {
        List<NotaOlfattivaBean> lista = new ArrayList<>();
        String sql = "SELECT * FROM note_olfattive";
        try (Connection connessione = ConPool.getConnection();
             PreparedStatement dichiarazione = connessione.prepareStatement(sql);
             ResultSet risultato = dichiarazione.executeQuery()) {
            while (risultato.next()) {
                NotaOlfattivaBean bean = new NotaOlfattivaBean();
                bean.setId(risultato.getString("id"));
                bean.setNome(risultato.getString("nome"));
                bean.setFamigliaOlfattiva(risultato.getString("famiglia_olfattiva"));
                bean.setIconaPrincipale(risultato.getString("icona_principale"));
                bean.setConteggioFragranze(risultato.getInt("conteggio_fragranze"));
                lista.add(bean);
            }
        } catch (SQLException e) {
            throw new RuntimeException("Errore", e);
        }
        return lista;
    }
}
