package controller;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import model.bean.ProfumoBean;
import model.dao.ProfumoDAO;
import model.dao.BrandDAO;
import model.bean.BrandBean;
import java.io.IOException;
import java.util.ArrayList;
import java.util.List;
import java.util.Set;

@WebServlet("/prodotto")
public class ProdottoServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String id = req.getParameter("id");
        if (id == null || id.trim().isEmpty()) {
            resp.sendRedirect(req.getContextPath() + "/view/catalogo.jsp");
            return;
        }

        ProfumoDAO profumoDAO = new ProfumoDAO();
        ProfumoBean profumo = profumoDAO.doRetrieveCompletoById(id);

        if (profumo == null) {
            resp.sendError(HttpServletResponse.SC_NOT_FOUND, "Profumo non trovato");
            return;
        }
        List<ProfumoBean> profumiSimili = profumoDAO.doRetrieveSimili(id, 6);
        
        List<ProfumoBean> profumiCollezione = new ArrayList<>();
        if (profumo.getCollezione() != null && !profumo.getCollezione().trim().isEmpty()) {
            profumiCollezione = profumoDAO.doRetrieveCollezione(profumo.getCollezione(), profumo.getIdMarchio(), profumo.getIdProfumo(), 8);
        }
        
        req.setAttribute("profumiCollezione", profumiCollezione);
        req.setAttribute("profumiSimili", profumiSimili);
        
        List<ProfumoBean> profumiBrand = new ArrayList<>();
        boolean hasMoreBrandPerfumes = false;
        if (profumo.getIdMarchio() != null) {
            //Prova ad estrarre 17 profumi per vedere se il brand ha almeno 16 profumi
            profumiBrand = profumoDAO.doRetrieveByBrand(profumo.getIdMarchio(), profumo.getIdProfumo(), profumo.getCollezione(), 17);
            if (profumiBrand.size() > 16) {
                hasMoreBrandPerfumes = true;
                profumiBrand.remove(16); // Rimuove il 17-esimo profumo per mostrare i primi 16
            }
        }
        req.setAttribute("profumiBrand", profumiBrand);
        req.setAttribute("hasMoreBrandPerfumes", hasMoreBrandPerfumes);
        
        if (profumo.getIdMarchio() != null) {
            BrandDAO brandDAO = new BrandDAO();
            try {
                BrandBean brand = brandDAO.doRetrieveById(profumo.getIdMarchio());
                req.setAttribute("brand", brand);

                List<String> brandBanners = new ArrayList<>();
                Set<String> resourcePaths = req.getServletContext().getResourcePaths("/images/banner-brands/");
                String prefix = "/images/banner-brands/" + brand.getId() + "_banner_";

                if (resourcePaths != null && !resourcePaths.isEmpty()) {
                    for (String path : resourcePaths) {
                        if (path.startsWith(prefix) && path.toLowerCase().endsWith(".png")) {
                            brandBanners.add(path);
                        }
                    }
                }

                if (brandBanners.isEmpty()) {
                    String basePath = req.getServletContext().getRealPath("/images/banner-brands/");
                    if (basePath != null) {
                        java.io.File dir = new java.io.File(basePath);
                        if (dir.exists() && dir.isDirectory()) {
                            java.io.File[] files = dir.listFiles((d, name) -> name.startsWith(brand.getId() + "_banner_") && name.toLowerCase().endsWith(".png"));
                            if (files != null) {
                                for (java.io.File file : files) {
                                    brandBanners.add("/images/banner-brands/" + file.getName());
                                }
                            }
                        }
                    }
                }

                if (!brandBanners.isEmpty()) {
                    brandBanners.sort((p1, p2) -> {
                        String n1 = p1.replaceAll("[^0-9]", "");
                        String n2 = p2.replaceAll("[^0-9]", "");
                        try { return Integer.compare(Integer.parseInt(n1), Integer.parseInt(n2)); }
                        catch(Exception ex) { return p1.compareTo(p2); }
                    });
                }
                req.setAttribute("brandBanners", brandBanners);


            } catch (Exception e) {
                e.printStackTrace();
            }
        }
        req.setAttribute("profumo", profumo);

        // Carica tutti i brand per il brand slider
        req.setAttribute("allBrands", new BrandDAO().doRetrieveAll());

        RequestDispatcher dispatcher = req.getRequestDispatcher("/view/product_page.jsp");
        dispatcher.forward(req, resp);
    }
}
