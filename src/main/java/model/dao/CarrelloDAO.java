package model.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import model.ConPool;
import model.bean.CarrelloBean;
import model.bean.VoceCarrelloBean;

public class CarrelloDAO {

    public CarrelloBean getCarrelloByUtente(int idUtente) {
        CarrelloBean carrello = new CarrelloBean();
        String sqlCarrello = "SELECT id, data_creazione, ultimo_aggiornamento, note FROM carrelli WHERE id_utente = ?";
        
        try (Connection con = ConPool.getConnection();
             PreparedStatement ps = con.prepareStatement(sqlCarrello)) {
             
            ps.setInt(1, idUtente);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    carrello.setId(rs.getInt("id"));
                    carrello.setIdUtente(idUtente);
                    carrello.setDataCreazione(rs.getTimestamp("data_creazione"));
                    carrello.setUltimoAggiornamento(rs.getTimestamp("ultimo_aggiornamento"));
                    carrello.setNote(rs.getString("note"));
                } else {
                    // Crea un nuovo carrello se non esiste
                    return creaCarrello(idUtente);
                }
            }
            
            // Ora carica le voci del carrello in JOIN con formati e profumi
            String sqlVoci = "SELECT vc.id, vc.id_formato, vc.quantita, " +
                             "fp.formato_ml, fp.prezzo, fp.prezzo_scontato, fp.quantita_magazzino, fp.id_profumo, " +
                             "p.nome AS nome_profumo, p.collezione, p.concentrazione, p.foto_principale " +
                             "FROM voci_carrello vc " +
                             "JOIN formati_prodotto fp ON vc.id_formato = fp.id " +
                             "JOIN profumi p ON fp.id_profumo = p.id_profumo " +
                             "WHERE vc.id_carrello = ?";
                             
            try (PreparedStatement psVoci = con.prepareStatement(sqlVoci)) {
                psVoci.setInt(1, carrello.getId());
                try (ResultSet rsVoci = psVoci.executeQuery()) {
                    while (rsVoci.next()) {
                        VoceCarrelloBean voce = new VoceCarrelloBean();
                        voce.setId(rsVoci.getInt("id"));
                        voce.setIdCarrello(carrello.getId());
                        voce.setIdFormato(rsVoci.getInt("id_formato"));
                        voce.setQuantita(rsVoci.getInt("quantita"));
                        
                        voce.setNomeProfumo(rsVoci.getString("nome_profumo"));
                        voce.setCollezione(rsVoci.getString("collezione"));
                        voce.setConcentrazione(rsVoci.getString("concentrazione"));
                        voce.setNomeFormato(rsVoci.getInt("formato_ml") + " ML");
                        voce.setImmagine(rsVoci.getString("foto_principale"));
                        voce.setIdProfumo(rsVoci.getString("id_profumo"));
                        voce.setStock(rsVoci.getInt("quantita_magazzino"));
                        
                        double prezzoScontato = rsVoci.getDouble("prezzo_scontato");
                        if (!rsVoci.wasNull() && prezzoScontato > 0) {
                            voce.setPrezzo(prezzoScontato);
                            voce.setPrezzoOriginale(rsVoci.getDouble("prezzo"));
                        } else {
                            voce.setPrezzo(rsVoci.getDouble("prezzo"));
                        }
                        
                        carrello.getVoci().add(voce);
                    }
                }
            }
            
        } catch (SQLException e) {
            throw new RuntimeException("Errore nel recupero del carrello", e);
        }
        return carrello;
    }
    
    public CarrelloBean creaCarrello(int idUtente) {
        String sql = "INSERT INTO carrelli (id_utente) VALUES (?)";
        try (Connection con = ConPool.getConnection();
             PreparedStatement ps = con.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {
            ps.setInt(1, idUtente);
            ps.executeUpdate();
            try (ResultSet rs = ps.getGeneratedKeys()) {
                if (rs.next()) {
                    CarrelloBean c = new CarrelloBean();
                    c.setId(rs.getInt(1));
                    c.setIdUtente(idUtente);
                    return c;
                }
            }
        } catch (SQLException e) {
            throw new RuntimeException("Errore creazione carrello", e);
        }
        return null;
    }
    
    public void salvaVoce(int idCarrello, VoceCarrelloBean voce) {
        // Verifica se esiste già
        String checkSql = "SELECT id, quantita FROM voci_carrello WHERE id_carrello = ? AND id_formato = ?";
        try (Connection con = ConPool.getConnection();
             PreparedStatement psCheck = con.prepareStatement(checkSql)) {
             
            psCheck.setInt(1, idCarrello);
            psCheck.setInt(2, voce.getIdFormato());
            
            try (ResultSet rs = psCheck.executeQuery()) {
                if (rs.next()) {
                    // Update
                    int newQty = rs.getInt("quantita") + voce.getQuantita();
                    String upSql = "UPDATE voci_carrello SET quantita = ? WHERE id = ?";
                    try (PreparedStatement psUp = con.prepareStatement(upSql)) {
                        psUp.setInt(1, newQty);
                        psUp.setInt(2, rs.getInt("id"));
                        psUp.executeUpdate();
                    }
                } else {
                    // Insert
                    String inSql = "INSERT INTO voci_carrello (id_carrello, id_formato, quantita) VALUES (?, ?, ?)";
                    try (PreparedStatement psIn = con.prepareStatement(inSql)) {
                        psIn.setInt(1, idCarrello);
                        psIn.setInt(2, voce.getIdFormato());
                        psIn.setInt(3, voce.getQuantita());
                        psIn.executeUpdate();
                    }
                }
            }
        } catch (SQLException e) {
            throw new RuntimeException("Errore salvataggio voce carrello", e);
        }
    }
    
    public void rimuoviVoce(int idCarrello, int idFormato) {
        String sql = "DELETE FROM voci_carrello WHERE id_carrello = ? AND id_formato = ?";
        try (Connection con = ConPool.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, idCarrello);
            ps.setInt(2, idFormato);
            ps.executeUpdate();
        } catch (SQLException e) {
            throw new RuntimeException("Errore rimozione voce carrello", e);
        }
    }
    
    public void aggiornaQuantita(int idCarrello, int idFormato, int quantita) {
        if (quantita <= 0) {
            rimuoviVoce(idCarrello, idFormato);
            return;
        }
        String sql = "UPDATE voci_carrello SET quantita = ? WHERE id_carrello = ? AND id_formato = ?";
        try (Connection con = ConPool.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, quantita);
            ps.setInt(2, idCarrello);
            ps.setInt(3, idFormato);
            ps.executeUpdate();
        } catch (SQLException e) {
            throw new RuntimeException("Errore aggiornamento quantita", e);
        }
    }
    
    public void svuotaCarrello(int idCarrello) {
        String sqlVoci = "DELETE FROM voci_carrello WHERE id_carrello = ?";
        String sqlNote = "UPDATE carrelli SET note = NULL WHERE id = ?";
        try (Connection con = ConPool.getConnection();
             PreparedStatement psVoci = con.prepareStatement(sqlVoci);
             PreparedStatement psNote = con.prepareStatement(sqlNote)) {
             
            // Svuota i prodotti
            psVoci.setInt(1, idCarrello);
            psVoci.executeUpdate();
            
            // Svuota le note (previene duplicati permanenti post-checkout)
            psNote.setInt(1, idCarrello);
            psNote.executeUpdate();
        } catch (SQLException e) {
            throw new RuntimeException("Errore svuotamento carrello", e);
        }
    }
    
    public void salvaNote(int idCarrello, String note) {
        String sql = "UPDATE carrelli SET note = ? WHERE id = ?";
        try (Connection con = ConPool.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, note);
            ps.setInt(2, idCarrello);
            ps.executeUpdate();
        } catch (SQLException e) {
            throw new RuntimeException("Errore salvataggio note carrello", e);
        }
    }
    
    public void svuotaNote(int idCarrello) {
        String sql = "UPDATE carrelli SET note = NULL WHERE id = ?";
        try (Connection con = ConPool.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, idCarrello);
            ps.executeUpdate();
        } catch (SQLException e) {
            throw new RuntimeException("Errore svuotamento note carrello", e);
        }
    }
}
