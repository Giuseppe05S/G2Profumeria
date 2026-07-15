package controller;

import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.*;

import java.io.IOException;
import java.util.List;
import java.util.ArrayList;
import java.util.Arrays;

import model.bean.ProfumoBean;
import model.dao.ProfumoDAO;
import model.bean.BrandBean;
import model.dao.BrandDAO;

@WebServlet("/catalogo")
public class CatalogServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        ProfumoDAO profumoDAO = new ProfumoDAO();
        BrandDAO brandDAO = new BrandDAO();
        
        String query = request.getParameter("q");
        String singleBrandId = request.getParameter("brandId");
        
        // Lettura array per filtri AJAX multipli
        String[] brandIdsParam = request.getParameterValues("brandIds");
        List<String> brandIds = new ArrayList<>();
        if (singleBrandId != null && !singleBrandId.trim().isEmpty()) {
            brandIds.add(singleBrandId);
        }
        if (brandIdsParam != null) {
            for (String id : brandIdsParam) {
                if (!brandIds.contains(id)) brandIds.add(id);
            }
        }
        
        String[] generiParam = request.getParameterValues("genere");
        List<String> generi = generiParam != null ? Arrays.asList(generiParam) : null;
        
        String[] concentrazioniParam = request.getParameterValues("concentrazione");
        List<String> concentrazioni = concentrazioniParam != null ? Arrays.asList(concentrazioniParam) : null;
        
        String[] famiglieOlfattiveParam = request.getParameterValues("famigliaOlfattiva");
        List<String> famiglieOlfattive = famiglieOlfattiveParam != null ? Arrays.asList(famiglieOlfattiveParam) : null;
        
        String prezzoMinimoStr = request.getParameter("prezzoMinimo");
        Double prezzoMinimo = null;
        if (prezzoMinimoStr != null && !prezzoMinimoStr.isEmpty()) {
            try { prezzoMinimo = Double.parseDouble(prezzoMinimoStr); } catch (Exception e) {}
        }
        
        String prezzoMassimoStr = request.getParameter("prezzoMassimo");
        Double prezzoMassimo = null;
        if (prezzoMassimoStr != null && !prezzoMassimoStr.isEmpty()) {
            try { prezzoMassimo = Double.parseDouble(prezzoMassimoStr); } catch (Exception e) {}
        }
        
        String sort = request.getParameter("sort");
        if (sort == null || sort.trim().isEmpty()) {
            sort = "pop";
        }

        // Paginazione
        int page = 1;
        String pageParam = request.getParameter("page");
        if (pageParam != null && !pageParam.isEmpty()) {
            try {
                page = Integer.parseInt(pageParam);
                if (page < 1) page = 1;
            } catch (NumberFormatException e) {
                page = 1;
            }
        }
        
        int limit = 24;
        int offset = (page - 1) * limit;
        
        List<ProfumoBean> profumi;
        int totalItems;

        if (query != null && !query.trim().isEmpty()) {
            profumi = profumoDAO.doRetrieveBySearchQuery(query.trim(), limit);
            totalItems = profumi.size();
            request.setAttribute("searchQuery", query.trim());
        } else {
            totalItems = profumoDAO.doRetrieveCatalogoCount(brandIds, generi, concentrazioni, famiglieOlfattive, prezzoMinimo, prezzoMassimo);
            profumi = profumoDAO.doRetrieveCatalogo(brandIds, generi, concentrazioni, famiglieOlfattive, prezzoMinimo, prezzoMassimo, sort, limit, offset);
        }
        
        int totalPages = (int) Math.ceil((double) totalItems / limit);
        
        BrandBean selectedBrand = null;
        if (singleBrandId != null && !singleBrandId.trim().isEmpty()) {
            selectedBrand = brandDAO.doRetrieveById(singleBrandId);
        }
        
        request.setAttribute("allBrands", brandDAO.doRetrieveAll());
        
        request.setAttribute("profumi", profumi);
        request.setAttribute("risultatiCount", totalItems);
        request.setAttribute("selectedBrand", selectedBrand);
        
        // Attributi paginazione
        request.setAttribute("currentPage", page);
        request.setAttribute("totalPages", totalPages);
        request.setAttribute("limit", limit);
        

        String ajax = request.getParameter("ajax");
        if ("true".equals(ajax)) {
            request.getRequestDispatcher("/include/catalog_results.jsp").forward(request, response);
            return;
        }
        
        request.getRequestDispatcher("/view/catalog.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        doGet(request, response);
    }
}
