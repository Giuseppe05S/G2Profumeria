package controller;
import java.util.List;

import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.*;
import model.bean.CarrelloBean;
import model.dao.CarrelloDAO;
import model.dao.UtenteDAO;
import model.bean.UtenteBean;
import model.bean.VoceCarrelloBean;
import model.dao.ListaDesideriDAO;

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

        if (email == null || email.trim().isEmpty() || password == null || password.trim().isEmpty()) {
            response.sendRedirect(request.getContextPath() + "/login?error=empty_fields");
            return;
        }
        
        if (!email.trim().matches("^[\\w-\\.]+@([\\w-]+\\.)+[\\w-]{2,4}$")) {
            response.sendRedirect(request.getContextPath() + "/login?error=invalid_email");
            return;
        }

        UtenteDAO utenteDAO = new UtenteDAO();
        UtenteBean utente = utenteDAO.doRetrieveByEmail(email.trim());

        if (utente != null) {
            // Verifica la password sfruttano lo stesso algoritmo di hashing
            UtenteBean temp = new UtenteBean();
            temp.setPassword(password);

            if (temp.getPasswordHash() != null && temp.getPasswordHash().equals(utente.getPasswordHash())) {
                HttpSession session = request.getSession();
                session.setAttribute("utente", utente);
                session.setAttribute("isAdmin", "admin".equalsIgnoreCase(utente.getRuolo()));

                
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

                // Se c'è un parametro di redirect (es. checkout), rimandalo lì
                String redirect = request.getParameter("redirect");
                if ("checkout".equals(redirect)) {
                    response.sendRedirect(request.getContextPath() + "/view/checkout.jsp");
                } else {
                    response.sendRedirect(request.getContextPath() + "/?success=logged_in");
                }
                return;
            }
        }

        // Autenticazione fallita
        response.sendRedirect(request.getContextPath() + "/login?error=invalid_credentials");
    }
}