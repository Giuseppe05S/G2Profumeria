package controller;
import java.util.HashMap;
import java.util.Map;
import java.util.ArrayList;
import java.util.List;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import model.bean.BrandBean;
import model.bean.FormatoProdottoBean;
import model.bean.ProfumoBean;
import model.bean.UtenteBean;
import model.dao.BrandDAO;
import model.dao.FormatoProdottoDAO;
import model.dao.ListaDesideriDAO;
import model.dao.ProfumoDAO;

import java.io.IOException;
import java.io.PrintWriter;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;
import java.util.HashMap;
import java.util.Map;
import java.util.HashMap;

@WebServlet("/wishlist-ajax")
public class WishlistAjaxServlet extends HttpServlet {

    private final ListaDesideriDAO listaDAO = new ListaDesideriDAO();
    private final ProfumoDAO profumoDAO = new ProfumoDAO();
    private final FormatoProdottoDAO formatoDAO = new FormatoProdottoDAO();
    private final BrandDAO brandDAO = new BrandDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        processRequest(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        processRequest(request, response);
    }

    @SuppressWarnings("unchecked")
    private void processRequest(HttpServletRequest request, HttpServletResponse response) throws IOException {
        response.setContentType("application/json");
        response.setCharacterEncoding("UTF-8");
        PrintWriter out = response.getWriter();

        HttpSession session = request.getSession();
        UtenteBean utente = (UtenteBean) session.getAttribute("utente");
        String action = request.getParameter("action");
        if (action == null) action = "list";

        try {
            switch (action) {
                case "add": {
                    String idProfumo = request.getParameter("id_profumo");
                    if (idProfumo == null || idProfumo.trim().isEmpty()) {
                        writeError(out, "id_profumo mancante");
                        return;
                    }
                    idProfumo = idProfumo.trim();
                    if (utente != null) {
                        listaDAO.addProfumoToWishlist(utente.getId(), idProfumo);
                    } else {
                        List<String> guest = (List<String>) session.getAttribute("wishlist_guest");
                        if (guest == null) {
                            guest = new ArrayList<>();
                            session.setAttribute("wishlist_guest", guest);
                        }
                        if (!guest.contains(idProfumo)) {
                            guest.add(idProfumo);
                        }
                    }
                    break;
                }
                case "remove": {
                    String idProfumo = request.getParameter("id_profumo");
                    if (idProfumo == null || idProfumo.trim().isEmpty()) {
                        writeError(out, "id_profumo mancante");
                        return;
                    }
                    idProfumo = idProfumo.trim();
                    if (utente != null) {
                        listaDAO.removeProfumoFromWishlist(utente.getId(), idProfumo);
                    } else {
                        List<String> guest = (List<String>) session.getAttribute("wishlist_guest");
                        if (guest != null) {
                            guest.remove(idProfumo);
                        }
                    }
                    break;
                }
                case "list":
                    // nessuna mutazione
                    break;
                default:
                    writeError(out, "Azione non riconosciuta");
                    return;
            }

            List<String> ids = getWishlistIds(session, utente);
            List<ProfumoBean> itemsList = getWishlistProfumi(ids);
            request.setAttribute("items", itemsList);
            request.getRequestDispatcher("/include/wishlist_items_ajax.jsp").forward(request, response);
        } catch (Exception e) {
            e.printStackTrace();
            writeError(out, e.getMessage());
        }
    }

    private List<String> getWishlistIds(HttpSession session, UtenteBean utente) {
        if (utente != null) {
            return listaDAO.getWishlistProfumiIds(utente.getId());
        }
        @SuppressWarnings("unchecked")
        List<String> guest = (List<String>) session.getAttribute("wishlist_guest");
        return guest != null ? guest : new ArrayList<>();
    }

    private List<ProfumoBean> getWishlistProfumi(List<String> ids) {
        List<ProfumoBean> arr = new ArrayList<>();
        for (String id : ids) {
            ProfumoBean p = profumoDAO.doRetrieveById(id);
            if (p != null) {
                p.setFormati(formatoDAO.doRetrieveByProfumo(id));
                String brandName = p.getNomeBrand();
                if ((brandName == null || brandName.isEmpty()) && p.getIdMarchio() != null) {
                    model.bean.BrandBean brand = brandDAO.doRetrieveById(p.getIdMarchio());
                    if (brand != null) p.setNomeBrand(brand.getNome());
                }
                arr.add(p);
            }
        }
        return arr;
    }

    private void writeError(PrintWriter out, String message) {
        org.json.simple.JSONObject err = new org.json.simple.JSONObject();
        err.put("error", message);
        out.print(err.toJSONString());
    }
}

