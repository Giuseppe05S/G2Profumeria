package controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import model.bean.OrdineBean;
import model.dao.OrdineDAO;
import model.dao.UtenteDAO;

import java.io.IOException;

@WebServlet("/admin/GestioneOrdineServlet")
public class GestioneOrdineServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String azione = req.getParameter("azione");
        if (azione == null) {
            resp.sendRedirect(req.getContextPath() + "/admin/admin_dashboard.jsp");
            return;
        }

        OrdineDAO ordineDAO = new OrdineDAO();
        UtenteDAO utenteDAO = new UtenteDAO();

        try {
            switch (azione) {
                case "aggiungi":
                    req.setAttribute("utenti", utenteDAO.doRetrieveAll());
                    req.getRequestDispatcher("/admin/admin_ordine_form.jsp").forward(req, resp);
                    break;
                case "modifica":
                    String idModifica = req.getParameter("id");
                    if(idModifica != null) {
                        OrdineBean ordineToEdit = ordineDAO.doRetrieveById(Integer.parseInt(idModifica));
                        req.setAttribute("ordine", ordineToEdit);
                    }
                    req.setAttribute("utenti", utenteDAO.doRetrieveAll());
                    req.getRequestDispatcher("/admin/admin_ordine_form.jsp").forward(req, resp);
                    break;
                case "elimina":
                    String idElimina = req.getParameter("id");
                    if(idElimina != null) {
                        ordineDAO.doDelete(Integer.parseInt(idElimina));
                    }
                    resp.sendRedirect(req.getContextPath() + "/admin/admin_dashboard.jsp");
                    break;
                default:
                    resp.sendRedirect(req.getContextPath() + "/admin/admin_dashboard.jsp");
            }
        } catch (Exception e) {
            throw new ServletException("Errore in GestioneOrdineServlet", e);
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String azione = req.getParameter("azione");
        
        OrdineBean o = new OrdineBean();
        String idStr = req.getParameter("id");
        if (idStr != null && !idStr.isEmpty()) {
            o.setId(Integer.parseInt(idStr));
        }
        
        try { o.setIdUtente(Integer.parseInt(req.getParameter("idUtente"))); } catch(Exception e) { o.setIdUtente(0); }
        o.setStato(req.getParameter("stato"));
        try { o.setImportoTotale(Double.parseDouble(req.getParameter("importoTotale"))); } catch(Exception e) { o.setImportoTotale(0); }
        try { o.setCostoSpedizione(Double.parseDouble(req.getParameter("costoSpedizione"))); } catch(Exception e) { o.setCostoSpedizione(0); }
        try { o.setIdIndirizzoSpedizione(Integer.parseInt(req.getParameter("idIndirizzoSpedizione"))); } catch(Exception e) { o.setIdIndirizzoSpedizione(0); }
        o.setNoteOrdine(req.getParameter("noteOrdine"));

        OrdineDAO dao = new OrdineDAO();
        
        if ("salva_modifica".equals(azione)) {
            dao.doUpdate(o);
        } else {
            dao.doSave(o);
        }
        
        resp.sendRedirect(req.getContextPath() + "/admin/admin_dashboard.jsp");
    }
}
