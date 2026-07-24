package controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import model.bean.ProfumoBean;
import model.dao.BrandDAO;
import model.dao.ProfumoDAO;
import model.dao.FormatoProdottoDAO;
import model.bean.FormatoProdottoBean;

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
                    req.setAttribute("formati", new FormatoProdottoDAO().doRetrieveByProfumo(idModifica));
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
            
            // Aggiornamento formati esistenti
            FormatoProdottoDAO formatoDAO = new FormatoProdottoDAO();
            for (String paramName : req.getParameterMap().keySet()) {
                if (paramName.startsWith("prezzo_")) {
                    try {
                        int formatoId = Integer.parseInt(paramName.substring(7));
                        double prezzo = Double.parseDouble(req.getParameter("prezzo_" + formatoId));
                        String pScontatoStr = req.getParameter("sconto_" + formatoId);
                        double prezzoScontato = (pScontatoStr != null && !pScontatoStr.isEmpty()) ? Double.parseDouble(pScontatoStr) : 0;
                        int quantita = Integer.parseInt(req.getParameter("qta_" + formatoId));
                        
                        FormatoProdottoBean f = new FormatoProdottoBean();
                        f.setId(formatoId);
                        f.setPrezzo(prezzo);
                        f.setPrezzoScontato(prezzoScontato);
                        f.setQuantitaMagazzino(quantita);
                        
                        formatoDAO.doUpdate(f);
                    } catch(Exception e) {
                        e.printStackTrace();
                    }
                }
            }
        } else if ("salva_nuovo".equals(azione)) {
            dao.doSave(p);
        }
        
        // Salvataggio Nuovi Formati (valido sia per salva_nuovo che salva_modifica)
        String[] newFormati = req.getParameterValues("new_formatoMl");
        String[] newPrezzi = req.getParameterValues("new_prezzo");
        String[] newSconti = req.getParameterValues("new_sconto");
        String[] newQta = req.getParameterValues("new_qta");
        String[] newSku = req.getParameterValues("new_sku");

        if (newFormati != null) {
            FormatoProdottoDAO formatoDAO = new FormatoProdottoDAO();
            for (int i = 0; i < newFormati.length; i++) {
                if (newFormati[i] != null && !newFormati[i].trim().isEmpty() && newPrezzi[i] != null && !newPrezzi[i].trim().isEmpty()) {
                    try {
                        FormatoProdottoBean f = new FormatoProdottoBean();
                        f.setIdProfumo(p.getIdProfumo());
                        f.setFormatoMl(Integer.parseInt(newFormati[i].trim()));
                        f.setPrezzo(Double.parseDouble(newPrezzi[i].trim()));
                        if (newSconti[i] != null && !newSconti[i].trim().isEmpty()) {
                            f.setPrezzoScontato(Double.parseDouble(newSconti[i].trim()));
                        }
                        if (newQta[i] != null && !newQta[i].trim().isEmpty()) {
                            f.setQuantitaMagazzino(Integer.parseInt(newQta[i].trim()));
                        } else {
                            f.setQuantitaMagazzino(0);
                        }
                        f.setSku(newSku[i] != null && !newSku[i].trim().isEmpty() ? newSku[i].trim() : p.getIdProfumo() + "-" + f.getFormatoMl() + "ML");
                        f.setAttivo(true);
                        
                        formatoDAO.doSave(f);
                    } catch (Exception e) {
                        e.printStackTrace();
                    }
                }
            }
        }

        resp.sendRedirect(req.getContextPath() + "/admin/admin_dashboard.jsp");
    }
}
