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

    public void doSave(BrandBean marchio) {
        String querySql = "INSERT INTO brand (id, nome, url, url_logo, paese, attivita_principale, sito_web, societa_controllante, descrizione, conteggio_profumi) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?)";
        try (Connection connessione = ConPool.getConnection();
             PreparedStatement dichiarazione = connessione.prepareStatement(querySql)) {
             
            if (marchio.getId() == null || marchio.getId().trim().isEmpty()) {
                marchio.setId("BR" + java.util.UUID.randomUUID().toString().substring(0, 8).toUpperCase());
            }

            dichiarazione.setString(1, marchio.getId());
            dichiarazione.setString(2, marchio.getNome());
            dichiarazione.setString(3, marchio.getUrl());
            dichiarazione.setString(4, marchio.getUrlLogo());
            dichiarazione.setString(5, marchio.getPaese());
            dichiarazione.setString(6, marchio.getAttivitaPrincipale());
            dichiarazione.setString(7, marchio.getSitoWeb());
            dichiarazione.setString(8, marchio.getSocietaControllante());
            dichiarazione.setString(9, marchio.getDescrizione());
            dichiarazione.setInt(10, marchio.getConteggioProfumi());

            dichiarazione.executeUpdate();
        } catch (SQLException eccezione) {
            eccezione.printStackTrace();
            throw new RuntimeException("Errore durante l'inserimento del brand.", eccezione);
        }
    }

    public void doUpdate(BrandBean marchio) {
        String querySql = "UPDATE brand SET nome=?, url=?, url_logo=?, paese=?, attivita_principale=?, sito_web=?, societa_controllante=?, descrizione=?, conteggio_profumi=? WHERE id=?";
        try (Connection connessione = ConPool.getConnection();
             PreparedStatement dichiarazione = connessione.prepareStatement(querySql)) {

            dichiarazione.setString(1, marchio.getNome());
            dichiarazione.setString(2, marchio.getUrl());
            dichiarazione.setString(3, marchio.getUrlLogo());
            dichiarazione.setString(4, marchio.getPaese());
            dichiarazione.setString(5, marchio.getAttivitaPrincipale());
            dichiarazione.setString(6, marchio.getSitoWeb());
            dichiarazione.setString(7, marchio.getSocietaControllante());
            dichiarazione.setString(8, marchio.getDescrizione());
            dichiarazione.setInt(9, marchio.getConteggioProfumi());
            dichiarazione.setString(10, marchio.getId());

            dichiarazione.executeUpdate();
        } catch (SQLException eccezione) {
            eccezione.printStackTrace();
            throw new RuntimeException("Errore durante l'aggiornamento del brand.", eccezione);
        }
    }

    public void doDelete(String id) {
        String querySql = "DELETE FROM brand WHERE id=?";
        try (Connection connessione = ConPool.getConnection();
             PreparedStatement dichiarazione = connessione.prepareStatement(querySql)) {
            
            dichiarazione.setString(1, id);
            dichiarazione.executeUpdate();
        } catch (SQLException eccezione) {
            eccezione.printStackTrace();
            throw new RuntimeException("Errore durante l'eliminazione del brand.", eccezione);
        }
    }
}
