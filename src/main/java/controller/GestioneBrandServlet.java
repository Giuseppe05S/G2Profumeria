package controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import model.bean.BrandBean;
import model.dao.BrandDAO;

import java.io.IOException;

@WebServlet("/admin/GestioneBrandServlet")
public class GestioneBrandServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String azione = req.getParameter("azione");
        if (azione == null) {
            resp.sendRedirect(req.getContextPath() + "/admin/admin_dashboard.jsp");
            return;
        }

        BrandDAO brandDAO = new BrandDAO();

        try {
            switch (azione) {
                case "aggiungi":
                    req.getRequestDispatcher("/admin/admin_brand_form.jsp").forward(req, resp);
                    break;
                case "modifica":
                    String idModifica = req.getParameter("id");
                    BrandBean brandToEdit = brandDAO.doRetrieveById(idModifica);
                    req.setAttribute("brand", brandToEdit);
                    req.getRequestDispatcher("/admin/admin_brand_form.jsp").forward(req, resp);
                    break;
                case "elimina":
                    String idElimina = req.getParameter("id");
                    brandDAO.doDelete(idElimina);
                    resp.sendRedirect(req.getContextPath() + "/admin/admin_dashboard.jsp");
                    break;
                default:
                    resp.sendRedirect(req.getContextPath() + "/admin/admin_dashboard.jsp");
            }
        } catch (Exception e) {
            throw new ServletException("Errore in GestioneBrandServlet", e);
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String azione = req.getParameter("azione");
        
        BrandBean b = new BrandBean();
        b.setId(req.getParameter("id"));
        b.setNome(req.getParameter("nome"));
        b.setUrl(req.getParameter("url"));
        b.setUrlLogo(req.getParameter("urlLogo"));
        b.setPaese(req.getParameter("paese"));
        b.setAttivitaPrincipale(req.getParameter("attivitaPrincipale"));
        b.setSitoWeb(req.getParameter("sitoWeb"));
        b.setSocietaControllante(req.getParameter("societaControllante"));
        b.setDescrizione(req.getParameter("descrizione"));
        
        try { b.setConteggioProfumi(Integer.parseInt(req.getParameter("conteggioProfumi"))); } catch(Exception e) { b.setConteggioProfumi(0); }

        BrandDAO dao = new BrandDAO();
        
        if ("salva_modifica".equals(azione)) {
            dao.doUpdate(b);
        } else {
            dao.doSave(b);
        }
        
        resp.sendRedirect(req.getContextPath() + "/admin/admin_dashboard.jsp");
    }
}
