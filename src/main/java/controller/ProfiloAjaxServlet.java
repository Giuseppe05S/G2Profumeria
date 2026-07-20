package controller;
import java.util.List;

import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.*;

import java.io.IOException;
import java.io.PrintWriter;

import model.dao.OrdineDAO;
import org.json.simple.JSONArray;
import org.json.simple.JSONObject;

import model.bean.UtenteBean;
import model.bean.IndirizzoUtenteBean;
import model.bean.OrdineBean;
import model.dao.UtenteDAO;
import model.dao.IndirizzoUtenteDAO;

@WebServlet("/profilo/ajax")
public class ProfiloAjaxServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        processRequest(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        processRequest(request, response);
    }

    private void processRequest(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        response.setContentType("application/json;charset=UTF-8");
        response.setCharacterEncoding("UTF-8");
        PrintWriter out = response.getWriter();

        HttpSession session = request.getSession(false);
        UtenteBean utenteSession = (session != null) ? (UtenteBean) session.getAttribute("utente") : null;

        if (utenteSession == null) {
            JSONObject error = new JSONObject();
            error.put("status", "error");
            error.put("message", "Non autorizzato");
            out.write(error.toJSONString());
            return;
        }

        String action = request.getParameter("action");
        if (action == null) {
            JSONObject error = new JSONObject();
            error.put("status", "error");
            error.put("message", "Azione non specificata");
            out.write(error.toJSONString());
            return;
        }

        try {
            switch (action) {

                case "getDati": {
                    UtenteDAO uDao = new UtenteDAO();
                    UtenteBean u = uDao.doRetrieveById(utenteSession.getId());
                    JSONObject responseObj = new JSONObject();
                    responseObj.put("status", "success");
                    JSONObject dataObj = new JSONObject();
                    dataObj.put("id", u.getId());
                    dataObj.put("nome", u.getNome());
                    dataObj.put("cognome", u.getCognome());
                    dataObj.put("telefono", u.getTelefono());
                    dataObj.put("email", u.getEmail());
                    responseObj.put("data", dataObj);
                    out.write(responseObj.toJSONString());
                    break;
                }

                case "updateDati": {
                    String nome     = request.getParameter("nome");
                    String cognome  = request.getParameter("cognome");
                    String telefono = request.getParameter("telefono");
                    String email    = request.getParameter("email");

                    if (nome == null || !nome.matches("^[a-zA-ZÀ-ÿ\\s']{2,50}$") || 
                        cognome == null || !cognome.matches("^[a-zA-ZÀ-ÿ\\s']{2,50}$") || 
                        email == null || !email.matches("^[\\w-\\.]+@([\\w-]+\\.)+[\\w-]{2,4}$")) {
                        JSONObject err = new JSONObject();
                        err.put("status", "error");
                        err.put("message", "Dati anagrafici non validi.");
                        out.write(err.toJSONString());
                        break;
                    }

                    UtenteBean uUpdate = new UtenteBean();
                    uUpdate.setId(utenteSession.getId());
                    uUpdate.setNome(nome.trim());
                    uUpdate.setCognome(cognome.trim());
                    uUpdate.setTelefono(telefono);
                    uUpdate.setEmail(email.trim());

                    UtenteDAO uDaoUpdate = new UtenteDAO();
                    
                    // Controllo unicità email
                    if (!email.trim().equalsIgnoreCase(utenteSession.getEmail())) {
                        UtenteBean existingUser = uDaoUpdate.doRetrieveByEmail(email.trim());
                        if (existingUser != null && existingUser.getId() != utenteSession.getId()) {
                            JSONObject err = new JSONObject();
                            err.put("status", "error");
                            err.put("message", "L'email inserita è già in uso da un altro account.");
                            out.write(err.toJSONString());
                            break;
                        }
                    }

                    uDaoUpdate.doUpdate(uUpdate);

                    utenteSession.setNome(nome);
                    utenteSession.setCognome(cognome);
                    utenteSession.setTelefono(telefono);
                    utenteSession.setEmail(email);
                    session.setAttribute("utente", utenteSession);

                    JSONObject responseObj = new JSONObject();
                    responseObj.put("status", "success");
                    out.write(responseObj.toJSONString());
                    break;
                }

                case "updatePassword": {
                    String oldPass = request.getParameter("oldPassword");
                    String newPass = request.getParameter("password");
                    JSONObject responseObj = new JSONObject();
                    
                    if (oldPass == null || oldPass.trim().isEmpty()) {
                        responseObj.put("status", "error");
                        responseObj.put("message", "Vecchia password obbligatoria.");
                        out.write(responseObj.toJSONString());
                        break;
                    }
                    
                    UtenteDAO uDaoPass = new UtenteDAO();
                    UtenteBean uCheck = uDaoPass.doRetrieveById(utenteSession.getId());
                    UtenteBean tempOld = new UtenteBean();
                    tempOld.setPassword(oldPass);
                    if (!tempOld.getPasswordHash().equals(uCheck.getPasswordHash())) {
                        responseObj.put("status", "error");
                        responseObj.put("message", "La vecchia password non è corretta.");
                        out.write(responseObj.toJSONString());
                        break;
                    }

                    if (newPass != null && newPass.matches("^(?=.*[a-z])(?=.*[A-Z])(?=.*\\d)(?=.*[@$!%*?&\\.\\-_])[A-Za-z\\d@$!%*?&\\.\\-_]{8,}$")) {
                        UtenteBean temp = new UtenteBean();
                        temp.setPassword(newPass);
                        uDaoPass.doUpdatePassword(utenteSession.getId(), temp.getPasswordHash());
                        responseObj.put("status", "success");
                    } else {
                        responseObj.put("status", "error");
                        responseObj.put("message", "Password vuota");
                    }
                    out.write(responseObj.toJSONString());
                    break;
                }

                case "getIndirizzi": {
                    IndirizzoUtenteDAO indDao = new IndirizzoUtenteDAO();
                    List<IndirizzoUtenteBean> indirizzi = indDao.doRetrieveByUtente(utenteSession.getId());
                    request.setAttribute("indirizzi", indirizzi);
                    request.getRequestDispatcher("/include/profilo_indirizzi_ajax.jsp").forward(request, response);
                    break;
                }

                case "setDefaultAddress": {
                    String idStr = request.getParameter("id");
                    if (idStr != null) {
                        try {
                            int idInd = Integer.parseInt(idStr);
                            IndirizzoUtenteDAO indDaoDef = new IndirizzoUtenteDAO();
                            indDaoDef.setAddressAsDefault(idInd, utenteSession.getId());
                            JSONObject responseObj = new JSONObject();
                            responseObj.put("status", "success");
                            out.write(responseObj.toJSONString());
                        } catch (Exception e) {
                            JSONObject responseObj = new JSONObject();
                            responseObj.put("status", "error");
                            responseObj.put("message", "ID non valido o errore server.");
                            out.write(responseObj.toJSONString());
                        }
                    }
                    break;
                }

                case "addIndirizzo": {
                    IndirizzoUtenteBean nuovoInd = new IndirizzoUtenteBean();
                    nuovoInd.setIdUtente(utenteSession.getId());
                    String via = request.getParameter("via");
                    String citta = request.getParameter("citta");
                    String cap = request.getParameter("cap");
                    String paese = request.getParameter("paese");
                    
                        if (via == null || via.trim().length() < 5 || citta == null || !citta.matches("^[a-zA-Z\\u00C0-\\u017F\\s']{2,50}$") || cap == null || !cap.matches("^\\d{5}$")) {
                        JSONObject err = new JSONObject();
                        err.put("status", "error");
                        err.put("message", "Campi indirizzo non validi");
                        out.write(err.toJSONString());
                        break;
                    }
                    
                    nuovoInd.setVia(via.trim());
                    nuovoInd.setCitta(citta.trim());
                    nuovoInd.setCap(cap.trim());
                    nuovoInd.setPaese(paese.trim());
                    boolean isPredefinito = "true".equals(request.getParameter("predefinito"));
                    nuovoInd.setPredefinito(isPredefinito);
                    IndirizzoUtenteDAO indDaoAdd = new IndirizzoUtenteDAO();
                    int newId = indDaoAdd.doSave(nuovoInd);
                    if (isPredefinito) {
                        indDaoAdd.setAddressAsDefault(newId, utenteSession.getId());
                    }
                    JSONObject responseObj = new JSONObject();
                    responseObj.put("status", "success");
                    out.write(responseObj.toJSONString());
                    break;
                }

                case "updateIndirizzo": {
                    IndirizzoUtenteBean ind = new IndirizzoUtenteBean();
                    ind.setId(Integer.parseInt(request.getParameter("id")));
                    ind.setIdUtente(utenteSession.getId());
                    String via = request.getParameter("via");
                    String citta = request.getParameter("citta");
                    String cap = request.getParameter("cap");
                    String paese = request.getParameter("paese");
                    
                    if (via == null || via.trim().length() < 5 || citta == null || !citta.matches("^[a-zA-Z\\u00C0-\\u017F\\s']{2,50}$") || cap == null || !cap.matches("^\\d{5}$")) {
                        JSONObject err = new JSONObject();
                        err.put("status", "error");
                        err.put("message", "Campi indirizzo non validi");
                        out.write(err.toJSONString());
                        break;
                    }
                    
                    ind.setVia(via.trim());
                    ind.setCitta(citta.trim());
                    ind.setCap(cap.trim());
                    ind.setPaese(paese.trim());
                    ind.setPredefinito(Boolean.parseBoolean(request.getParameter("predefinito")));
                    
                    IndirizzoUtenteDAO indDaoUpdate = new IndirizzoUtenteDAO();
                    indDaoUpdate.doUpdate(ind);
                    
                    JSONObject responseObj = new JSONObject();
                    responseObj.put("status", "success");
                    out.write(responseObj.toJSONString());
                    break;
                }

                case "deleteIndirizzo": {
                    int idInd = Integer.parseInt(request.getParameter("id"));
                    IndirizzoUtenteDAO indDaoDel = new IndirizzoUtenteDAO();
                    indDaoDel.doDelete(idInd, utenteSession.getId());
                    JSONObject responseObj = new JSONObject();
                    responseObj.put("status", "success");
                    out.write(responseObj.toJSONString());
                    break;
                }

                case "getOrdini": {
                    OrdineDAO ordDao = new OrdineDAO();
                    List<OrdineBean> ordini = ordDao.doRetrieveByUtente(utenteSession.getId());
                    
                    if (ordini != null) {
                        String sort = request.getParameter("sort");
                        if ("asc".equals(sort)) {
                            ordini.sort((o1, o2) -> o1.getDataOrdine().compareTo(o2.getDataOrdine()));
                        } else {
                            ordini.sort((o1, o2) -> o2.getDataOrdine().compareTo(o1.getDataOrdine()));
                        }
                        request.setAttribute("ordini", ordini);
                    }
                    request.getRequestDispatcher("/include/profilo_ordini_ajax.jsp").forward(request, response);
                    break;
                }

                default:
                    JSONObject errorObj = new JSONObject();
                    errorObj.put("status", "error");
                    errorObj.put("message", "Azione non riconosciuta");
                    out.write(errorObj.toJSONString());
            }
        } catch (Exception e) {
            e.printStackTrace();
            JSONObject errorObj = new JSONObject();
            errorObj.put("status", "error");
            errorObj.put("message", e.getMessage());
            out.write(errorObj.toJSONString());
        }
    }
}
