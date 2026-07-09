package controller;

import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.*;

import java.io.IOException;
import java.util.List;

import model.bean.ProfumoBean;
import model.dao.ProfumoDAO;

@WebServlet("/ajax-search")
public class SearchAjaxServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String query = request.getParameter("q");
        if (query == null || query.trim().length() < 2) {
            response.setStatus(HttpServletResponse.SC_BAD_REQUEST);
            return;
        }
        
        ProfumoDAO dao = new ProfumoDAO();
        List<ProfumoBean> results = dao.doRetrieveBySearchQuery(query.trim(), 5);
        
        request.setAttribute("searchResults", results);
        request.getRequestDispatcher("/include/search_results_ajax.jsp").forward(request, response);
    }
}
