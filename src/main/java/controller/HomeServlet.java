package controller;

import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.*;

import java.io.IOException;
import java.util.List;

import model.bean.ProfumoBean;
import model.dao.ProfumoDAO;
import model.dao.BrandDAO;

@WebServlet(name = "HomeServlet", value = {"", "/home", "/index"})
public class HomeServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        ProfumoDAO profumoDAO = new ProfumoDAO();
        List<ProfumoBean> novita = profumoDAO.doRetrieveNovita(8);
        request.setAttribute("novita", novita);
        
        BrandDAO brandDAO = new BrandDAO();
        request.setAttribute("allBrands", brandDAO.doRetrieveAll());
        
        request.getRequestDispatcher("/view/home.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        doGet(request, response);
    }
}

