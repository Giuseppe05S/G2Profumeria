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
        String password=request.getParameter("password");
        String email=request.getParameter("email");
        //Controlli con il db
        /*
        * Se corretto
        * HTTPSession session=request.getSession()
        * session.setAttribute("utenteLoggato", true);
        * (Nella realtà, qui metterai l'oggetto utente e non la scritta utenteloggato)
        */
        //Rimanda poi alla home page
        response.sendRedirect(request.getContextPath() + "/");
    }
}