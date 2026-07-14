package model.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.List;
import java.util.ArrayList;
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

    public UtenteBean doRetrieveById(int id) {
        String sql = "SELECT * FROM utenti WHERE id = ?";
        try (Connection connessione = ConPool.getConnection();
             PreparedStatement dichiarazione = connessione.prepareStatement(sql)) {
            dichiarazione.setInt(1, id);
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
            throw new RuntimeException("Errore recupero utente per id", e);
        }
        return null;
    }

    public void doSave(UtenteBean utente) {
        String sql = "INSERT INTO utenti (email, password_hash, nome, cognome, telefono, ruolo) VALUES (?, ?, ?, ?, ?, ?)";
        try (Connection connessione = ConPool.getConnection();
             PreparedStatement dichiarazione = connessione.prepareStatement(sql, PreparedStatement.RETURN_GENERATED_KEYS)) {
            dichiarazione.setString(1, utente.getEmail());
            dichiarazione.setString(2, utente.getPasswordHash());
            dichiarazione.setString(3, utente.getNome());
            dichiarazione.setString(4, utente.getCognome());
            dichiarazione.setString(5, utente.getTelefono());
            dichiarazione.setString(6, utente.getRuolo() != null ? utente.getRuolo() : "cliente");
            dichiarazione.executeUpdate();

            try (ResultSet rs = dichiarazione.getGeneratedKeys()) {
                if (rs.next()) {
                    utente.setId(rs.getInt(1));
                }
            }
        } catch (SQLException e) {
            throw new RuntimeException("Errore salvataggio utente", e);
        }
    }

    public void doUpdate(UtenteBean utente) {
        String sql = "UPDATE utenti SET nome = ?, cognome = ?, telefono = ?, email = ? WHERE id = ?";
        try (Connection connessione = ConPool.getConnection();
             PreparedStatement dichiarazione = connessione.prepareStatement(sql)) {
            dichiarazione.setString(1, utente.getNome());
            dichiarazione.setString(2, utente.getCognome());
            dichiarazione.setString(3, utente.getTelefono());
            dichiarazione.setString(4, utente.getEmail());
            dichiarazione.setInt(5, utente.getId());
            dichiarazione.executeUpdate();
        } catch (SQLException e) {
            throw new RuntimeException("Errore aggiornamento utente", e);
        }
    }

    public void doUpdatePassword(int id, String passwordHash) {
        String sql = "UPDATE utenti SET password_hash = ? WHERE id = ?";
        try (Connection connessione = ConPool.getConnection();
             PreparedStatement dichiarazione = connessione.prepareStatement(sql)) {
            dichiarazione.setString(1, passwordHash);
            dichiarazione.setInt(2, id);
            dichiarazione.executeUpdate();
        } catch (SQLException e) {
            throw new RuntimeException("Errore aggiornamento password utente", e);
        }
    }

    public List<UtenteBean> doRetrieveAll() {
        String sql = "SELECT * FROM utenti";
        List<UtenteBean> list = new ArrayList<>();
        try (Connection connessione = ConPool.getConnection();
             PreparedStatement dichiarazione = connessione.prepareStatement(sql);
             ResultSet risultato = dichiarazione.executeQuery()) {
            while (risultato.next()) {
                UtenteBean utente = new UtenteBean();
                utente.setId(risultato.getInt("id"));
                utente.setEmail(risultato.getString("email"));
                utente.setPasswordHash(risultato.getString("password_hash"));
                utente.setNome(risultato.getString("nome"));
                utente.setCognome(risultato.getString("cognome"));
                utente.setTelefono(risultato.getString("telefono"));
                utente.setRuolo(risultato.getString("ruolo"));
                utente.setDataCreazione(risultato.getTimestamp("data_creazione"));
                list.add(utente);
            }
        } catch (SQLException e) {
            throw new RuntimeException("Errore recupero tutti gli utenti", e);
        }
        return list;
    }

    public void doDelete(int id) {
        String sql = "DELETE FROM utenti WHERE id=?";
        try (Connection connessione = ConPool.getConnection();
             PreparedStatement dichiarazione = connessione.prepareStatement(sql)) {
            dichiarazione.setInt(1, id);
            dichiarazione.executeUpdate();
        } catch (SQLException e) {
            throw new RuntimeException("Errore eliminazione utente", e);
        }
    }
}
