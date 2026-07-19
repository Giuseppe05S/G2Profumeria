package controller;
import java.util.List;

import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.*;
import model.dao.UtenteDAO;
import model.bean.UtenteBean;
import model.dao.ListaDesideriDAO;
import model.dao.CarrelloDAO;
import model.bean.CarrelloBean;
import model.bean.VoceCarrelloBean;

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

        UtenteDAO utenteDAO = new UtenteDAO();
        if (utenteDAO.doRetrieveByEmail(email) != null) {
            response.sendRedirect(request.getContextPath() + "/register?error=email_exists");
            return;
        }

        UtenteBean utente = new UtenteBean();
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

        
        CarrelloBean guestCart = (CarrelloBean) session.getAttribute("carrello_guest");
        if (guestCart != null && !guestCart.getVoci().isEmpty()) {
            CarrelloDAO carrelloDAO = new CarrelloDAO();
            CarrelloBean userCart = carrelloDAO.getCarrelloByUtente(utente.getId());
            for (VoceCarrelloBean v : guestCart.getVoci()) {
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
            ListaDesideriDAO listaDAO = new ListaDesideriDAO();
            for (String pid : guestWishlist) {
                listaDAO.addProfumoToWishlist(utente.getId(), pid);
            }
            session.removeAttribute("wishlist_guest");
        }

        response.sendRedirect(request.getContextPath() + "/?success=registered");
    }
}