package model.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;
import model.ConPool;
import model.bean.AccordoBean;

public class AccordoDAO {
    public List<AccordoBean> doRetrieveAll() {
        List<AccordoBean> lista = new ArrayList<>();
        String sql = "SELECT * FROM accordi";
        try (Connection connessione = ConPool.getConnection();
             PreparedStatement dichiarazione = connessione.prepareStatement(sql);
             ResultSet risultato = dichiarazione.executeQuery()) {
            while (risultato.next()) {
                AccordoBean bean = new AccordoBean();
                bean.setId(risultato.getString("id"));
                bean.setNome(risultato.getString("nome"));
                bean.setColoreBarra(risultato.getString("colore_barra"));
                bean.setColoreTesto(risultato.getString("colore_testo"));
                bean.setConteggioFragranze(risultato.getInt("conteggio_fragranze"));
                lista.add(bean);
            }
        } catch (SQLException e) {
            throw new RuntimeException("Errore", e);
        }
        return lista;
    }
}
