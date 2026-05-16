package controller;

import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.*;

import java.io.IOException;

@WebServlet("/register")
public class RegistrationServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.getRequestDispatcher("/view/register.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String nome=request.getParameter("nome");
        String cognome=request.getParameter("cognome");
        String telefono=request.getParameter("telefono");
        String email=request.getParameter("email");
        String password=request.getParameter("password");

        if(nome == null || nome.isEmpty() || email == null || email.isEmpty() || password == null || password.isEmpty()) {
            // Se mancano dati, rimanda indietro
            response.sendRedirect(request.getContextPath() + "/register?error=Dati+mancanti");
            return;
        }

        //Controllo se l'email è già presente nel db
        //crittografia della password
        // aggiunta dell'account al db
        HttpSession session= request.getSession();
        session.setAttribute("utenteLoggato", true);
        response.sendRedirect(request.getContextPath() + "/");

    }
}