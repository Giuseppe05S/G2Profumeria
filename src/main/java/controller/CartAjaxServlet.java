package controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import model.bean.CarrelloBean;
import model.bean.FormatoProdottoBean;
import model.bean.UtenteBean;
import model.bean.VoceCarrelloBean;
import model.dao.CarrelloDAO;
import model.dao.FormatoProdottoDAO;


import java.io.IOException;

@WebServlet("/cart-ajax")
public class CartAjaxServlet extends HttpServlet {
    private CarrelloDAO carrelloDAO = new CarrelloDAO();
    private FormatoProdottoDAO formatoProdottoDAO = new FormatoProdottoDAO();

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String action = request.getParameter("action");
        HttpSession session = request.getSession();
        UtenteBean utente = (UtenteBean) session.getAttribute("utente");
        
        CarrelloBean carrello;
        
        if (utente != null) {
            carrello = carrelloDAO.getCarrelloByUtente(utente.getId());
            if (carrello.getNote() != null) {
                session.setAttribute("cart_notes", carrello.getNote());
            }
        } else {
            carrello = (CarrelloBean) session.getAttribute("carrello_guest");
            if (carrello == null) {
                carrello = new CarrelloBean();
                session.setAttribute("carrello_guest", carrello);
            }
        }
        
        try {
            if ("add".equals(action)) {
                String idFmtStr = request.getParameter("id_formato");
                String qtyStr = request.getParameter("qty");
                
                int idFormato = 0;
                if (idFmtStr != null && !idFmtStr.trim().isEmpty() && !"undefined".equals(idFmtStr) && !"null".equals(idFmtStr)) {
                    idFormato = Integer.parseInt(idFmtStr);
                } 
                
                if (idFormato <= 0) {
                    response.setContentType("application/json");
                    org.json.simple.JSONObject err = new org.json.simple.JSONObject();
                    err.put("error", "id_formato mancante o non valido! Ricevuto: " + idFmtStr);
                    response.getWriter().print(err.toJSONString());
                    return;
                }
                
                int quantita = 1;
                if (qtyStr != null && !qtyStr.trim().isEmpty()) {
                    quantita = Integer.parseInt(qtyStr.trim());
                }

                if (quantita <= 0) {
                    response.setContentType("application/json");
                    org.json.simple.JSONObject err = new org.json.simple.JSONObject();
                    err.put("error", "Quantità non valida: deve essere maggiore di zero.");
                    response.getWriter().print(err.toJSONString());
                    return;
                }

                FormatoProdottoBean formato = formatoProdottoDAO.doRetrieveById(idFormato);
                if (formato == null) {
                    response.setContentType("application/json");
                    org.json.simple.JSONObject err = new org.json.simple.JSONObject();
                    err.put("error", "Formato prodotto non trovato.");
                    response.getWriter().print(err.toJSONString());
                    return;
                }

                int stockDisponibile = formato.getQuantitaMagazzino();
                int qtyInCarrello = 0;
                for (VoceCarrelloBean voceEsistente : carrello.getVoci()) {
                    if (voceEsistente.getIdFormato() == idFormato) {
                        qtyInCarrello = voceEsistente.getQuantita();
                        break;
                    }
                }

                if (quantita > stockDisponibile || (qtyInCarrello + quantita) > stockDisponibile) {
                    response.setContentType("application/json");
                    org.json.simple.JSONObject err = new org.json.simple.JSONObject();
                    err.put("error", "Quantità richiesta superiore alla giacenza disponibile (" + stockDisponibile + ").");
                    response.getWriter().print(err.toJSONString());
                    return;
                }
                
                // Per il carrello DB
                if (utente != null) {
                    VoceCarrelloBean v = new VoceCarrelloBean();
                    v.setIdFormato(idFormato);
                    v.setQuantita(quantita);
                    carrelloDAO.salvaVoce(carrello.getId(), v);
                    carrello = carrelloDAO.getCarrelloByUtente(utente.getId()); // Ricarica
                } else {
                    // Per il carrello in sessione, ci servono anche i dati grafici (nome, foto) che il JS ci manda come fallback
                    VoceCarrelloBean v = new VoceCarrelloBean();
                    v.setIdFormato(idFormato);
                    String idProfumoStr = request.getParameter("id_profumo");
                    if (idProfumoStr != null && !idProfumoStr.trim().isEmpty() && !"undefined".equals(idProfumoStr)) {
                        v.setIdProfumo(idProfumoStr);
                    }
                    v.setQuantita(quantita);
                    v.setNomeProfumo(request.getParameter("name"));
                    v.setCollezione(request.getParameter("collection"));
                    v.setConcentrazione(request.getParameter("concentration"));
                    v.setNomeFormato(request.getParameter("format") + " ML");
                    String imgStr = request.getParameter("image");
                    if ("undefined".equals(imgStr) || "null".equals(imgStr)) {
                        imgStr = "";
                    }
                    v.setImmagine(imgStr);
                    v.setStock(stockDisponibile);
                    String priceStr = request.getParameter("price");
                    double p = 0;
                    if (priceStr != null && !priceStr.isEmpty() && !"undefined".equals(priceStr)) {
                        p = Double.parseDouble(priceStr);
                    }
                    v.setPrezzo(p);
                    carrello.addVoce(v);
                }
            } else if ("update".equals(action)) {
                int idFormato = Integer.parseInt(request.getParameter("id_formato"));
                int quantita = Integer.parseInt(request.getParameter("qty"));
                
                if (utente != null) {
                    carrelloDAO.aggiornaQuantita(carrello.getId(), idFormato, quantita);
                    carrello = carrelloDAO.getCarrelloByUtente(utente.getId());
                } else {
                    carrello.updateQuantita(idFormato, quantita);
                }
            } else if ("remove".equals(action)) {
                int idFormato = Integer.parseInt(request.getParameter("id_formato"));
                                if (utente != null) {
                      carrelloDAO.rimuoviVoce(carrello.getId(), idFormato);
                      carrello = carrelloDAO.getCarrelloByUtente(utente.getId());
                  } else {
                      carrello.removeVoce(idFormato);
                  }
              } else if ("saveNote".equals(action)) {
                  String note = request.getParameter("note");
                  request.getSession().setAttribute("cart_notes", note != null ? note : "");
                  if (utente != null) {
                      carrello.setNote(note);
                      carrelloDAO.salvaNote(carrello.getId(), note);
                  }
                  response.setStatus(HttpServletResponse.SC_OK);
                  response.getWriter().write("ok");
                  return;
              } else if ("list".equals(action)) {
                // Non facciamo nulla, restituiamo solo il JSON sottostante
            }

            int totalQty = 0;
            double totalPrice = 0.0;
            
            for (VoceCarrelloBean v : carrello.getVoci()) {
                totalQty += v.getQuantita();
                totalPrice += v.getPrezzo() * v.getQuantita();
            }
            
            request.setAttribute("items", carrello.getVoci());
            request.setAttribute("totalQty", totalQty);
            request.setAttribute("totalPrice", totalPrice);
            request.getRequestDispatcher("/include/cart_items_ajax.jsp").forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();
            response.setContentType("application/json");
            org.json.simple.JSONObject err = new org.json.simple.JSONObject();
            err.put("error", "Eccezione nel backend: " + e.toString());
            response.getWriter().print(err.toJSONString());
        }
    }
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        doPost(request, response);
    }
}

