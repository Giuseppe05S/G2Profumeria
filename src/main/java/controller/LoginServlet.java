package controller;

import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.*;

import java.io.IOException;

@WebServlet("/login")
public class LoginServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.getRequestDispatcher("/view/login.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String password = request.getParameter("password");
        String email = request.getParameter("email");
        
        model.dao.UtenteDAO utenteDAO = new model.dao.UtenteDAO();
        model.bean.UtenteBean utente = utenteDAO.doRetrieveByEmail(email);
        
        // Per ora facciamo un controllo semplice della password
        if (utente != null && utente.getPasswordHash().equals(password)) {
            HttpSession session = request.getSession();
            session.setAttribute("utente", utente);
            session.setAttribute("utenteLoggato", true);
            
            if ("admin".equalsIgnoreCase(utente.getRuolo())) {
                response.sendRedirect(request.getContextPath() + "/view/admin_dashboard.jsp");
            } else {
                response.sendRedirect(request.getContextPath() + "/");
            }
        } else {
            request.setAttribute("errore", "Email o password errati");
            request.getRequestDispatcher("/view/login.jsp").forward(request, response);
        }
    }
}