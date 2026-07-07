package model.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import model.ConPool;
import model.bean.BrandBean;

public class BrandDAO {

    public List<BrandBean> doRetrieveAll() {
        List<BrandBean> listaBrand = new ArrayList<>();
        String querySql = "SELECT * FROM brand ORDER BY nome ASC";

        try (Connection connessione = ConPool.getConnection();
             PreparedStatement dichiarazione = connessione.prepareStatement(querySql)) {

            try (ResultSet risultato = dichiarazione.executeQuery()) {
                while (risultato.next()) {
                    BrandBean marchio = new BrandBean();
                    marchio.setId(risultato.getString("id"));
                    marchio.setNome(risultato.getString("nome"));
                    marchio.setUrl(risultato.getString("url"));
                    marchio.setUrlLogo(risultato.getString("url_logo"));
                    marchio.setPaese(risultato.getString("paese"));
                    marchio.setAttivitaPrincipale(risultato.getString("attivita_principale"));
                    marchio.setSitoWeb(risultato.getString("sito_web"));
                    marchio.setSocietaControllante(risultato.getString("societa_controllante"));
                    marchio.setDescrizione(risultato.getString("descrizione"));
                    marchio.setConteggioProfumi(risultato.getInt("conteggio_profumi"));

                    listaBrand.add(marchio);
                }
            }
        } catch (SQLException eccezione) {
            eccezione.printStackTrace();
            throw new RuntimeException("Errore durante il recupero dei brand dal database.", eccezione);
        }

        return listaBrand;
    }

    public BrandBean doRetrieveById(String id) {
        BrandBean marchio = null;
        String querySql = "SELECT * FROM brand WHERE id = ?";

        try (Connection connessione = ConPool.getConnection();
             PreparedStatement dichiarazione = connessione.prepareStatement(querySql)) {
            
            dichiarazione.setString(1, id);

            try (ResultSet risultato = dichiarazione.executeQuery()) {
                if (risultato.next()) {
                    marchio = new BrandBean();
                    marchio.setId(risultato.getString("id"));
                    marchio.setNome(risultato.getString("nome"));
                    marchio.setUrl(risultato.getString("url"));
                    marchio.setUrlLogo(risultato.getString("url_logo"));
                    marchio.setPaese(risultato.getString("paese"));
                    marchio.setAttivitaPrincipale(risultato.getString("attivita_principale"));
                    marchio.setSitoWeb(risultato.getString("sito_web"));
                    marchio.setSocietaControllante(risultato.getString("societa_controllante"));
                    marchio.setDescrizione(risultato.getString("descrizione"));
                    marchio.setConteggioProfumi(risultato.getInt("conteggio_profumi"));
                }
            }
        } catch (SQLException eccezione) {
            eccezione.printStackTrace();
            throw new RuntimeException("Errore durante il recupero del brand dal database.", eccezione);
        }

        return marchio;
    }
}
