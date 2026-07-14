package controller;
import java.util.List;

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
        String nome = request.getParameter("nome");
        String cognome = request.getParameter("cognome");
        String telefono = request.getParameter("telefono");
        String email = request.getParameter("email");
        String password = request.getParameter("password");

        String confermaPassword = request.getParameter("confermaPassword");

        if (nome == null || !nome.matches("^[a-zA-ZÀ-ÿ\\s']{2,50}$")) {
            response.sendRedirect(request.getContextPath() + "/register?error=invalid_nome");
            return;
        }
        if (cognome == null || !cognome.matches("^[a-zA-ZÀ-ÿ\\s']{2,50}$")) {
            response.sendRedirect(request.getContextPath() + "/register?error=invalid_cognome");
            return;
        }
        if (email == null || !email.matches("^[\\w-\\.]+@([\\w-]+\\.)+[\\w-]{2,4}$")) {
            response.sendRedirect(request.getContextPath() + "/register?error=invalid_email");
            return;
        }
        if (password == null || !password.matches("^(?=.*[a-z])(?=.*[A-Z])(?=.*\\d)(?=.*[@$!%*?&\\.\\-_])[A-Za-z\\d@$!%*?&\\.\\-_]{8,}$")) {
            response.sendRedirect(request.getContextPath() + "/register?error=invalid_password");
            return;
        }

        model.dao.UtenteDAO utenteDAO = new model.dao.UtenteDAO();
        if (utenteDAO.doRetrieveByEmail(email) != null) {
            response.sendRedirect(request.getContextPath() + "/register?error=email_exists");
            return;
        }

        model.bean.UtenteBean utente = new model.bean.UtenteBean();
        utente.setNome(nome);
        utente.setCognome(cognome);
        utente.setTelefono(telefono);
        utente.setEmail(email);
        utente.setPassword(password);
        utente.setRuolo("cliente");

        utenteDAO.doSave(utente);

        HttpSession session = request.getSession();
        session.setAttribute("utente", utente);
        session.setAttribute("isAdmin", false);

        
        model.bean.CarrelloBean guestCart = (model.bean.CarrelloBean) session.getAttribute("carrello_guest");
        if (guestCart != null && !guestCart.getVoci().isEmpty()) {
            model.dao.CarrelloDAO carrelloDAO = new model.dao.CarrelloDAO();
            model.bean.CarrelloBean userCart = carrelloDAO.getCarrelloByUtente(utente.getId());
            for (model.bean.VoceCarrelloBean v : guestCart.getVoci()) {
                if (v.getIdFormato() > 0) {
                    try {
                        carrelloDAO.salvaVoce(userCart.getId(), v);
                    } catch (Exception ignored) {

                    }
                }
            }
            session.removeAttribute("carrello_guest");
        }

        
        @SuppressWarnings("unchecked")
        List<String> guestWishlist = (List<String>) session.getAttribute("wishlist_guest");
        if (guestWishlist != null && !guestWishlist.isEmpty()) {
            model.dao.ListaDesideriDAO listaDAO = new model.dao.ListaDesideriDAO();
            for (String pid : guestWishlist) {
                listaDAO.addProfumoToWishlist(utente.getId(), pid);
            }
            session.removeAttribute("wishlist_guest");
        }

        response.sendRedirect(request.getContextPath() + "/?success=registered");
    }
}