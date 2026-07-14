package model.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;
import model.ConPool;

public class ListaDesideriDAO {

    public List<String> getWishlistProfumiIds(int idUtente) {
        List<String> ids = new ArrayList<>();
        String sql = "SELECT id_profumo FROM liste_desideri WHERE id_utente = ?";
        try (Connection con = ConPool.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, idUtente);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    ids.add(rs.getString("id_profumo"));
                }
            }
        } catch (SQLException e) {
            throw new RuntimeException("Errore recupero wishlist", e);
        }
        return ids;
    }

    public void addProfumoToWishlist(int idUtente, String idProfumo) {
        String sql = "INSERT IGNORE INTO liste_desideri (id_utente, id_profumo) VALUES (?, ?)";
        try (Connection con = ConPool.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, idUtente);
            ps.setString(2, idProfumo);
            ps.executeUpdate();
        } catch (SQLException e) {
            throw new RuntimeException("Errore aggiunta a wishlist", e);
        }
    }

    public void removeProfumoFromWishlist(int idUtente, String idProfumo) {
        String sql = "DELETE FROM liste_desideri WHERE id_utente = ? AND id_profumo = ?";
        try (Connection con = ConPool.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, idUtente);
            ps.setString(2, idProfumo);
            ps.executeUpdate();
        } catch (SQLException e) {
            throw new RuntimeException("Errore rimozione da wishlist", e);
        }
    }
}
