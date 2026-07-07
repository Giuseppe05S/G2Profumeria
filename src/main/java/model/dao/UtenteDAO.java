package model.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import model.ConPool;
import model.bean.UtenteBean;

public class UtenteDAO {
    
    public UtenteBean doRetrieveByEmail(String email) {
        String sql = "SELECT * FROM utenti WHERE email = ?";
        try (Connection connessione = ConPool.getConnection();
             PreparedStatement dichiarazione = connessione.prepareStatement(sql)) {
            dichiarazione.setString(1, email);
            try (ResultSet risultato = dichiarazione.executeQuery()) {
                if (risultato.next()) {
                    UtenteBean utente = new UtenteBean();
                    utente.setId(risultato.getInt("id"));
                    utente.setEmail(risultato.getString("email"));
                    utente.setPasswordHash(risultato.getString("password_hash"));
                    utente.setNome(risultato.getString("nome"));
                    utente.setCognome(risultato.getString("cognome"));
                    utente.setTelefono(risultato.getString("telefono"));
                    utente.setRuolo(risultato.getString("ruolo"));
                    utente.setDataCreazione(risultato.getTimestamp("data_creazione"));
                    return utente;
                }
            }
        } catch (SQLException e) {
            throw new RuntimeException("Errore recupero utente", e);
        }
        return null;
    }

    public void doSave(UtenteBean utente) {
        String sql = "INSERT INTO utenti (email, password_hash, nome, cognome, telefono, ruolo) VALUES (?, ?, ?, ?, ?, ?)";
        try (Connection connessione = ConPool.getConnection();
             PreparedStatement dichiarazione = connessione.prepareStatement(sql)) {
            dichiarazione.setString(1, utente.getEmail());
            dichiarazione.setString(2, utente.getPasswordHash());
            dichiarazione.setString(3, utente.getNome());
            dichiarazione.setString(4, utente.getCognome());
            dichiarazione.setString(5, utente.getTelefono());
            dichiarazione.setString(6, utente.getRuolo() != null ? utente.getRuolo() : "cliente");
            dichiarazione.executeUpdate();
        } catch (SQLException e) {
            throw new RuntimeException("Errore salvataggio utente", e);
        }
    }
}
