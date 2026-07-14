package controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import model.bean.UtenteBean;
import model.dao.UtenteDAO;

import java.io.IOException;

@WebServlet("/admin/GestioneUtenteServlet")
public class GestioneUtenteServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String azione = req.getParameter("azione");
        if (azione == null) {
            resp.sendRedirect(req.getContextPath() + "/admin/admin_dashboard.jsp");
            return;
        }

        UtenteDAO utenteDAO = new UtenteDAO();

        try {
            switch (azione) {
                case "aggiungi":
                    req.getRequestDispatcher("/admin/admin_utente_form.jsp").forward(req, resp);
                    break;
                case "modifica":
                    String idModifica = req.getParameter("id");
                    if(idModifica != null) {
                        UtenteBean utenteToEdit = utenteDAO.doRetrieveById(Integer.parseInt(idModifica));
                        req.setAttribute("utente", utenteToEdit);
                    }
                    req.getRequestDispatcher("/admin/admin_utente_form.jsp").forward(req, resp);
                    break;
                case "elimina":
                    String idElimina = req.getParameter("id");
                    if(idElimina != null) {
                        utenteDAO.doDelete(Integer.parseInt(idElimina));
                    }
                    resp.sendRedirect(req.getContextPath() + "/admin/admin_dashboard.jsp");
                    break;
                default:
                    resp.sendRedirect(req.getContextPath() + "/admin/admin_dashboard.jsp");
            }
        } catch (Exception e) {
            throw new ServletException("Errore in GestioneUtenteServlet", e);
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String azione = req.getParameter("azione");
        
        UtenteBean u = new UtenteBean();
        String idStr = req.getParameter("id");
        if (idStr != null && !idStr.isEmpty()) {
            u.setId(Integer.parseInt(idStr));
        }
        
        u.setEmail(req.getParameter("email"));
        u.setPasswordHash(req.getParameter("password")); // Nota: per sicurezza bisognerebbe hashare
        u.setNome(req.getParameter("nome"));
        u.setCognome(req.getParameter("cognome"));
        u.setTelefono(req.getParameter("telefono"));
        u.setRuolo(req.getParameter("ruolo"));

        UtenteDAO dao = new UtenteDAO();
        
        if ("salva_modifica".equals(azione)) {
            // Se la password è vuota, manteniamo la vecchia
            if (u.getPasswordHash() == null || u.getPasswordHash().trim().isEmpty()) {
                UtenteBean old = dao.doRetrieveById(u.getId());
                if (old != null) {
                    u.setPasswordHash(old.getPasswordHash());
                }
            }
            dao.doUpdate(u);
        } else {
            // Seleziona un ruolo default o hash default
            dao.doSave(u);
        }
        
        resp.sendRedirect(req.getContextPath() + "/admin/admin_dashboard.jsp");
    }
}
