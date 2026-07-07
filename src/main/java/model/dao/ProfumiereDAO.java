package model.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;
import model.ConPool;
import model.bean.ProfumiereBean;

public class ProfumiereDAO {

    public List<ProfumiereBean> doRetrieveAll() {
        List<ProfumiereBean> lista = new ArrayList<>();
        String sql = "SELECT * FROM profumieri";
        try (Connection connessione = ConPool.getConnection();
             PreparedStatement dichiarazione = connessione.prepareStatement(sql);
             ResultSet risultato = dichiarazione.executeQuery()) {
            while (risultato.next()) {
                ProfumiereBean bean = new ProfumiereBean();
                bean.setId(risultato.getString("id"));
                bean.setNome(risultato.getString("nome"));
                bean.setUrlFoto(risultato.getString("url_foto"));
                bean.setConteggioCreazioni(risultato.getInt("conteggio_creazioni"));
                lista.add(bean);
            }
        } catch (SQLException e) {
            throw new RuntimeException("Errore nel recupero profumieri", e);
        }
        return lista;
    }

    public ProfumiereBean doRetrieveById(String id) {
        String sql = "SELECT * FROM profumieri WHERE id = ?";
        try (Connection connessione = ConPool.getConnection();
             PreparedStatement dichiarazione = connessione.prepareStatement(sql)) {
            dichiarazione.setString(1, id);
            try (ResultSet risultato = dichiarazione.executeQuery()) {
                if (risultato.next()) {
                    ProfumiereBean bean = new ProfumiereBean();
                    bean.setId(risultato.getString("id"));
                    bean.setNome(risultato.getString("nome"));
                    bean.setUrlFoto(risultato.getString("url_foto"));
                    bean.setConteggioCreazioni(risultato.getInt("conteggio_creazioni"));
                    return bean;
                }
            }
        } catch (SQLException e) {
            throw new RuntimeException("Errore nel recupero profumiere by ID", e);
        }
        return null;
    }
}
