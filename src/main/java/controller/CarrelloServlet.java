package controller;

import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.*;

import java.io.IOException;
import model.bean.UtenteBean;
import model.bean.CarrelloBean;

@WebServlet("/carrello")
public class CarrelloServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        try {
            HttpSession session = request.getSession();
            model.bean.UtenteBean utente = (model.bean.UtenteBean) session.getAttribute("utente");
            
            model.bean.CarrelloBean carrello = null;
            if (utente != null) {
                model.dao.CarrelloDAO carrelloDAO = new model.dao.CarrelloDAO();
                carrello = carrelloDAO.getCarrelloByUtente(utente.getId());
            } else {
                carrello = (model.bean.CarrelloBean) session.getAttribute("carrello_guest");
                if (carrello == null) {
                    carrello = new model.bean.CarrelloBean();
                    session.setAttribute("carrello_guest", carrello);
                }
            }
            
            int totalQty = 0;
            double totalPrice = 0.0;
            if (carrello != null) {
                for (model.bean.VoceCarrelloBean v : carrello.getVoci()) {
                    totalQty += v.getQuantita();
                    totalPrice += v.getPrezzo() * v.getQuantita();
                }
            }
            
            request.setAttribute("carrello", carrello);
            request.setAttribute("totalQty", totalQty);
            request.setAttribute("totalPrice", totalPrice);
            
            request.getRequestDispatcher("/view/carrello.jsp").forward(request,response);
        } catch (Exception e) {
            response.setContentType("text/html");
            java.io.PrintWriter out = response.getWriter();
            out.println("<html><body><h1>Errore in CarrelloServlet</h1><pre>");
            e.printStackTrace(out);
            out.println("</pre></body></html>");
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        // TODO: Elabora la richiesta
    }
}