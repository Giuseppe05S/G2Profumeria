package controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.util.ArrayList;
import java.util.List;

import model.bean.CarrelloBean;
import model.bean.IndirizzoUtenteBean;
import model.bean.OrdineBean;
import model.bean.UtenteBean;
import model.bean.VoceCarrelloBean;
import model.bean.VoceOrdineBean;
import model.dao.CarrelloDAO;
import model.dao.FormatoProdottoDAO;
import model.dao.IndirizzoUtenteDAO;
import model.dao.OrdineDAO;

@WebServlet("/checkout")
public class CheckoutServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession();
        UtenteBean utente = (UtenteBean) session.getAttribute("utente");
        
        if (utente == null) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        String itemsParam = request.getParameter("items");
        if (itemsParam == null || itemsParam.isEmpty()) {
            response.sendRedirect(request.getContextPath() + "/carrello");
            return;
        }

        String[] formatIdsStr = itemsParam.split(",");
        List<Integer> formatIds = new ArrayList<>();
        for (String idStr : formatIdsStr) {
            try {
                formatIds.add(Integer.parseInt(idStr.trim()));
            } catch (NumberFormatException e) {

            }
        }

        CarrelloDAO carrelloDAO = new CarrelloDAO();
        CarrelloBean carrello = carrelloDAO.getCarrelloByUtente(utente.getId());
        
        List<VoceCarrelloBean> vociCheckout = new ArrayList<>();
        double subtotale = 0.0;
        
        for (VoceCarrelloBean voce : carrello.getVoci()) {
            if (formatIds.contains(voce.getIdFormato())) {
                vociCheckout.add(voce);
                subtotale += voce.getPrezzo() * voce.getQuantita();
            }
        }
        
        if (vociCheckout.isEmpty()) {
            response.sendRedirect(request.getContextPath() + "/carrello");
            return;
        }

        double costoSpedizione = (subtotale >= 50.0) ? 0.0 : 5.90;
        double totale = subtotale + costoSpedizione;

        request.setAttribute("vociCheckout", vociCheckout);
        request.setAttribute("subtotaleCheckout", subtotale);
        request.setAttribute("costoSpedizione", costoSpedizione);
        request.setAttribute("totaleCheckout", totale);
        request.setAttribute("carrello", carrello);
        
        IndirizzoUtenteDAO indirizzoDAO = new IndirizzoUtenteDAO();
        List<IndirizzoUtenteBean> indirizzi = indirizzoDAO.doRetrieveByUtente(utente.getId());
        request.setAttribute("indirizzi", indirizzi);
        
        request.getRequestDispatcher("/view/checkout.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession();
        UtenteBean utente = (UtenteBean) session.getAttribute("utente");
        
        if (utente == null) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        String itemsParam = request.getParameter("items");
        if (itemsParam == null || itemsParam.isEmpty()) {
            response.sendRedirect(request.getContextPath() + "/carrello");
            return;
        }

        // Gestione Indirizzo
        int idIndirizzo = -1;
        IndirizzoUtenteBean nuovoIndirizzo = null;
        String idIndirizzoScelto = request.getParameter("id_indirizzo");
        IndirizzoUtenteDAO indirizzoDAO = new IndirizzoUtenteDAO();
        
        if (idIndirizzoScelto != null && !idIndirizzoScelto.equals("nuovo") && !idIndirizzoScelto.isEmpty()) {
            try {
                idIndirizzo = Integer.parseInt(idIndirizzoScelto);
            } catch (NumberFormatException e) {

            }
        }
        
        if (idIndirizzo == -1) {
            String via = request.getParameter("indirizzo");
            String citta = request.getParameter("citta");
            String cap = request.getParameter("cap");
            String paese = request.getParameter("paese");

            if (via == null || via.trim().length() < 5 || 
                citta == null || !citta.matches("^[a-zA-Z\\u00C0-\\u017F\\s']{2,50}$") || 
                cap == null || !cap.matches("^\\d{5}$") ||
                paese == null || !paese.matches("^[a-zA-Z\\u00C0-\\u017F\\s']{2,50}$")) {
                
                request.setAttribute("error", "Dati indirizzo non validi. Assicurati che il CAP sia di 5 cifre e la città/paese non contengano numeri.");
                doGet(request, response);
                return;
            }

            nuovoIndirizzo = new IndirizzoUtenteBean();
            nuovoIndirizzo.setIdUtente(utente.getId());
            nuovoIndirizzo.setVia(via);
            nuovoIndirizzo.setCitta(citta);
            nuovoIndirizzo.setCap(cap);
            nuovoIndirizzo.setPaese(paese);
        }

        // Validazione Carta di Credito
        String cardNumber = request.getParameter("cardNumber");
        String cardExpiry = request.getParameter("cardExpiry");
        String cardCvv = request.getParameter("cardCvv");
        String nameOnCard = request.getParameter("cardName");

        if (cardNumber == null || !cardNumber.replaceAll("\\s+", "").matches("^\\d{16}$") ||
            cardExpiry == null || !cardExpiry.matches("^(0[1-9]|1[0-2])\\/\\d{2}$") ||
            cardCvv == null || !cardCvv.matches("^\\d{3,4}$") ||
            nameOnCard == null || nameOnCard.trim().isEmpty()) {
            
            request.setAttribute("error", "Dati della carta di credito non validi o mancanti.");
            doGet(request, response);
            return;
        }

        try {
            String[] parts = cardExpiry.split("/");
            int expMonth = Integer.parseInt(parts[0]);
            int expYear = Integer.parseInt("20" + parts[1]);
            java.time.YearMonth expiryYM = java.time.YearMonth.of(expYear, expMonth);
            if (expiryYM.isBefore(java.time.YearMonth.now())) {
                request.setAttribute("error", "La carta di credito è scaduta.");
                doGet(request, response);
                return;
            }
        } catch (Exception e) {
            request.setAttribute("error", "Data di scadenza non valida.");
            doGet(request, response);
            return;
        }

        // Prepara Ordine
        CarrelloDAO carrelloDAO = new CarrelloDAO();
        CarrelloBean carrello = carrelloDAO.getCarrelloByUtente(utente.getId());
        
        String[] formatIdsStr = itemsParam.split(",");
        List<Integer> formatIds = new ArrayList<>();
        for (String idStr : formatIdsStr) {
            try {
                formatIds.add(Integer.parseInt(idStr.trim()));
            } catch (NumberFormatException e) {}
        }

        double subtotale = 0.0;
        List<VoceOrdineBean> vociOrdine = new ArrayList<>();
        
        for (VoceCarrelloBean voce : carrello.getVoci()) {
            if (formatIds.contains(voce.getIdFormato())) {
                if (voce.getQuantita() > voce.getStock()) {
                    request.setAttribute("outOfStockError", "true");
                    request.setAttribute("outOfStockName", voce.getNomeProfumo());
                    request.setAttribute("outOfStockFormat", voce.getNomeFormato());
                    request.setAttribute("outOfStockMax", voce.getStock());
                    doGet(request, response);
                    return;
                }

                subtotale += voce.getPrezzo() * voce.getQuantita();
                VoceOrdineBean vo = new VoceOrdineBean();
                vo.setIdFormato(voce.getIdFormato());
                vo.setQuantita(voce.getQuantita());
                vo.setPrezzoUnitario(voce.getPrezzo());
                vociOrdine.add(vo);
            }
        }

        if (vociOrdine.isEmpty()) {
            response.sendRedirect(request.getContextPath() + "/carrello");
            return;
        }

        // Salva il nuovo indirizzo solo dopo che tutte le validazioni (carta e giacenze) hanno avuto successo
        if (nuovoIndirizzo != null) {
            List<IndirizzoUtenteBean> existings = indirizzoDAO.doRetrieveByUtente(utente.getId());
            if (existings == null || existings.isEmpty()) {
                nuovoIndirizzo.setPredefinito(true);
            } else {
                nuovoIndirizzo.setPredefinito(false);
            }
            idIndirizzo = indirizzoDAO.doSave(nuovoIndirizzo);
        }

        double costoSpedizione = (subtotale >= 50.0) ? 0.0 : 5.90;
        double totale = subtotale + costoSpedizione;

        OrdineBean ordine = new OrdineBean();
        ordine.setIdUtente(utente.getId());
        ordine.setStato("pagato");
        ordine.setImportoTotale(totale);
        ordine.setCostoSpedizione(costoSpedizione);
        ordine.setIdIndirizzoSpedizione(idIndirizzo);
        
        String noteSession = (String) session.getAttribute("cart_notes");
        if (noteSession != null) {
            ordine.setNoteOrdine(noteSession);
        }
        
        ordine.setVoci(vociOrdine);

        OrdineDAO ordineDAO = new OrdineDAO();
        ordineDAO.doSave(ordine);

        // Pulizia Carrello Parziale e Aggiornamento Stock
        FormatoProdottoDAO formatoDAO = new FormatoProdottoDAO();
        for (Integer idFormato : formatIds) {
            int qtyToDecrement = 0;
            for (VoceOrdineBean vo : vociOrdine) {
                if (vo.getIdFormato() == idFormato) {
                    qtyToDecrement = vo.getQuantita();
                    break;
                }
            }
            if (qtyToDecrement > 0) {
                formatoDAO.decrementaStock(idFormato, qtyToDecrement);
            }
            carrelloDAO.rimuoviVoce(carrello.getId(), idFormato);
        }
        carrelloDAO.svuotaNote(carrello.getId());
        session.removeAttribute("cart_notes");


        response.sendRedirect(request.getContextPath() + "/?success=checkout");
    }
}
