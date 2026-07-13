package controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.HashMap;
import java.util.HashSet;
import java.util.List;
import java.util.Map;
import java.util.Set;
import model.bean.BrandBean;
import model.dao.BrandDAO;

// Mappiamo la servlet all'URL /brands
@WebServlet(name = "BrandsDispatcherServlet", value = "/brands")
public class BrandsDispatcherServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        BrandDAO brandDAO = new BrandDAO();
        List<BrandBean> allBrands = brandDAO.doRetrieveAll();
        
        // Ordina alfabeticamente per nome in modo case-insensitive
        allBrands.sort(java.util.Comparator.comparing(BrandBean::getNome, String.CASE_INSENSITIVE_ORDER));
        
        Set<String> availableLetters = new HashSet<>();
        Set<String> availableCountries = new HashSet<>();
        
        for (BrandBean brand : allBrands) {
            String name = brand.getNome();
            if (name != null && !name.trim().isEmpty()) {
                String firstChar = name.trim().substring(0, 1).toUpperCase();
                if (firstChar.matches("[0-9]")) {
                    availableLetters.add("0-9");
                } else {
                    availableLetters.add(firstChar);
                }
            }
            
            String paese = brand.getPaese();
            if (paese != null && !paese.trim().isEmpty()) {
                availableCountries.add(paese.trim());
            }
        }
        
        Map<String, String> countryFlags = new HashMap<>();
        countryFlags.put("italia", "it");
        countryFlags.put("francia", "fr");
        countryFlags.put("spagna", "es");
        countryFlags.put("svezia", "se");
        countryFlags.put("emirati arabi uniti", "ae");
        countryFlags.put("regno unito", "gb");
        countryFlags.put("stati uniti", "us");
        countryFlags.put("oman", "om");
        countryFlags.put("arabia saudita", "sa");
        countryFlags.put("germania", "de");
        countryFlags.put("svizzera", "ch");
        countryFlags.put("olanda", "nl");
        countryFlags.put("giappone", "jp");
        countryFlags.put("hungary", "hu");
        countryFlags.put("polonia", "pl");
        countryFlags.put("turchia", "tr");
        countryFlags.put("principato di monaco", "mc");
        countryFlags.put("canada", "ca");
        countryFlags.put("south korea", "kr");
        countryFlags.put("corea del sud", "kr");
        
        request.setAttribute("allBrands", allBrands);
        request.setAttribute("availableLetters", availableLetters);
        request.setAttribute("availableCountries", availableCountries);
        request.setAttribute("countryFlags", countryFlags);
        
        request.getRequestDispatcher("/view/brands.jsp").forward(request, response);
    }
}
