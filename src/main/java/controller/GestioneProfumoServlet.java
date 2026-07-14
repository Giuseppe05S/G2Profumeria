package controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import model.bean.ProfumoBean;
import model.dao.BrandDAO;
import model.dao.ProfumoDAO;

import java.io.IOException;

@WebServlet("/admin/GestioneProfumoServlet")
public class GestioneProfumoServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String azione = req.getParameter("azione");
        if (azione == null) {
            resp.sendRedirect(req.getContextPath() + "/admin/admin_dashboard.jsp");
            return;
        }

        ProfumoDAO profumoDAO = new ProfumoDAO();
        BrandDAO brandDAO = new BrandDAO();

        try {
            switch (azione) {
                case "aggiungi":
                    req.setAttribute("brands", brandDAO.doRetrieveAll());
                    req.getRequestDispatcher("/admin/admin_profumo_form.jsp").forward(req, resp);
                    break;
                case "modifica":
                    String idModifica = req.getParameter("id");
                    ProfumoBean profumoToEdit = profumoDAO.doRetrieveById(idModifica);
                    req.setAttribute("profumo", profumoToEdit);
                    req.setAttribute("brands", brandDAO.doRetrieveAll());
                    req.getRequestDispatcher("/admin/admin_profumo_form.jsp").forward(req, resp);
                    break;
                case "elimina":
                    String idElimina = req.getParameter("id");
                    profumoDAO.doDelete(idElimina);
                    resp.sendRedirect(req.getContextPath() + "/admin/admin_dashboard.jsp");
                    break;
                default:
                    resp.sendRedirect(req.getContextPath() + "/admin/admin_dashboard.jsp");
            }
        } catch (Exception e) {
            throw new ServletException("Errore in GestioneProfumoServlet", e);
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String idProfumo = req.getParameter("idProfumo");
        String azione = req.getParameter("azione"); // Può essere 'salva_nuovo' o 'salva_modifica'

        ProfumoBean p = new ProfumoBean();
        p.setIdProfumo(idProfumo);
        p.setNome(req.getParameter("nome"));
        p.setIdMarchio(req.getParameter("idMarchio"));
        p.setAnnoUscita(req.getParameter("annoUscita"));
        p.setGenere(req.getParameter("genere"));
        p.setConcentrazione(req.getParameter("concentrazione"));
        p.setCollezione(req.getParameter("collezione"));
        p.setFotoPrincipale(req.getParameter("fotoPrincipale"));
        p.setDescrizione(req.getParameter("descrizione"));
        
        try {
            p.setMediaVoti(Double.parseDouble(req.getParameter("mediaVoti")));
        } catch(Exception e) {
            p.setMediaVoti(0);
        }
        try {
            p.setNumeroVoti(Integer.parseInt(req.getParameter("numeroVoti")));
        } catch(Exception e) {
            p.setNumeroVoti(0);
        }

        ProfumoDAO dao = new ProfumoDAO();
        
        if ("salva_modifica".equals(azione)) {
            dao.doUpdate(p);
        } else {
            dao.doSave(p);
        }
        
        resp.sendRedirect(req.getContextPath() + "/admin/admin_dashboard.jsp");
    }
}
