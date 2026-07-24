package controller;
import java.util.List;


import model.bean.BrandBean;
import model.bean.OrdineBean;
import model.bean.ProfumoBean;
import model.bean.UtenteBean;
import model.bean.FormatoProdottoBean;
import model.bean.VoceOrdineBean;
import org.json.simple.JSONArray;
import org.json.simple.JSONObject;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import model.dao.*;


import java.io.IOException;
import java.io.PrintWriter;

@WebServlet("/admin/ajax/*")
public class AdminServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        resp.setContentType("application/json");
        resp.setCharacterEncoding("UTF-8");
        
        String pathInfo = req.getPathInfo();
        
        if (pathInfo == null || pathInfo.equals("/")) {
            resp.setStatus(HttpServletResponse.SC_BAD_REQUEST);
            return;
        }

        List<?> resultList = null;
        try {
            switch (pathInfo) {
                case "/profumi":
                    resultList = new ProfumoDAO().doRetrieveAll();
                    break;
                case "/brands":
                    resultList = new BrandDAO().doRetrieveAll();
                    break;
                case "/utenti":
                    resultList = new UtenteDAO().doRetrieveAll();
                    break;
                case "/ordini":
                    resultList = new OrdineDAO().doRetrieveAll();
                    break;
                case "/formati":
                    String idProfumo = req.getParameter("idProfumo");
                    if (idProfumo != null) {
                        resultList = new FormatoProdottoDAO().doRetrieveByProfumo(idProfumo);
                    }
                    break;
                default:
                    resp.setStatus(HttpServletResponse.SC_NOT_FOUND);
                    resp.getWriter().write("{\"error\": \"Endpoint not found\"}");
                    return;
            }
            
            JSONArray jsonArray = listToJsonArray(resultList);
            
            PrintWriter out = resp.getWriter();
            out.print(jsonArray.toJSONString());
            out.flush();
            
        } catch (Exception e) {
            e.printStackTrace();
            resp.setStatus(HttpServletResponse.SC_INTERNAL_SERVER_ERROR);
            resp.getWriter().write("{\"error\": \"Internal server error\"}");
        }
    }
    
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String action = req.getParameter("azione");
        if ("updateFormato".equals(action)) {
            try {
                int id = Integer.parseInt(req.getParameter("id"));
                double prezzo = Double.parseDouble(req.getParameter("prezzo"));
                String pScontatoStr = req.getParameter("prezzoScontato");
                double prezzoScontato = (pScontatoStr != null && !pScontatoStr.isEmpty()) ? Double.parseDouble(pScontatoStr) : 0;
                int quantita = Integer.parseInt(req.getParameter("quantitaMagazzino"));
                
                FormatoProdottoBean f = new FormatoProdottoBean();
                f.setId(id);
                f.setPrezzo(prezzo);
                f.setPrezzoScontato(prezzoScontato);
                f.setQuantitaMagazzino(quantita);
                
                new FormatoProdottoDAO().doUpdate(f);
                
                resp.setContentType("application/json");
                resp.getWriter().write("{\"success\": true}");
            } catch (Exception e) {
                e.printStackTrace();
                resp.setStatus(500);
                resp.getWriter().write("{\"success\": false, \"error\": \"" + e.getMessage() + "\"}");
            }
        }
    }
    
    @SuppressWarnings("unchecked")
    private JSONArray listToJsonArray(List<?> list) {
        JSONArray array = new JSONArray();
        if (list == null) return array;
        
        for (Object obj : list) {
            JSONObject jsonObj = new JSONObject();
            
            if (obj instanceof ProfumoBean) {
                ProfumoBean p = (ProfumoBean) obj;
                jsonObj.put("idProfumo", p.getIdProfumo());
                jsonObj.put("nome", p.getNome());
                jsonObj.put("idMarchio", p.getIdMarchio());
                jsonObj.put("annoUscita", p.getAnnoUscita());
                jsonObj.put("genere", p.getGenere());
                jsonObj.put("concentrazione", p.getConcentrazione());
                jsonObj.put("collezione", p.getCollezione());
                jsonObj.put("fotoPrincipale", p.getFotoPrincipale());
                jsonObj.put("mediaVoti", p.getMediaVoti());
                jsonObj.put("numeroVoti", p.getNumeroVoti());
                if (p.getFormati() != null && !p.getFormati().isEmpty()) {
                    JSONArray formatiArray = new JSONArray();
                    for (FormatoProdottoBean f : p.getFormati()) {
                        JSONObject fObj = new JSONObject();
                        fObj.put("formatoMl", f.getFormatoMl());
                        fObj.put("prezzo", f.getPrezzo());
                        fObj.put("prezzoScontato", f.getPrezzoScontato());
                        formatiArray.add(fObj);
                    }
                    jsonObj.put("formati", formatiArray);
                }
            } else if (obj instanceof BrandBean) {
                BrandBean b = (BrandBean) obj;
                jsonObj.put("id", b.getId());
                jsonObj.put("nome", b.getNome());
                jsonObj.put("paese", b.getPaese());
                jsonObj.put("attivitaPrincipale", b.getAttivitaPrincipale());
                jsonObj.put("sitoWeb", b.getSitoWeb());
                jsonObj.put("urlLogo", b.getUrlLogo());
            } else if (obj instanceof UtenteBean) {
                UtenteBean u = (UtenteBean) obj;
                jsonObj.put("id", u.getId());
                jsonObj.put("nome", u.getNome());
                jsonObj.put("cognome", u.getCognome());
                jsonObj.put("email", u.getEmail());
                jsonObj.put("telefono", u.getTelefono());
                jsonObj.put("ruolo", u.getRuolo());
            } else if (obj instanceof OrdineBean) {
                OrdineBean o = (OrdineBean) obj;
                jsonObj.put("id", o.getId());
                jsonObj.put("idUtente", o.getIdUtente());
                jsonObj.put("stato", o.getStato());
                jsonObj.put("importoTotale", o.getImportoTotale());
                jsonObj.put("costoSpedizione", o.getCostoSpedizione());
                jsonObj.put("dataOrdine", o.getDataOrdine() != null ? o.getDataOrdine().toString() : null);
                jsonObj.put("noteOrdine", o.getNoteOrdine());
                if (o.getVoci() != null) {
                    JSONArray vociArray = new JSONArray();
                    for (VoceOrdineBean v : o.getVoci()) {
                        JSONObject vObj = new JSONObject();
                        vObj.put("id", v.getId());
                        vObj.put("nomeProfumo", v.getNomeProfumo());
                        vObj.put("formatoMl", v.getFormatoMl());
                        vObj.put("quantita", v.getQuantita());
                        vObj.put("prezzoUnitario", v.getPrezzoUnitario());
                        vociArray.add(vObj);
                    }
                    jsonObj.put("voci", vociArray);
                }
            } else if (obj instanceof FormatoProdottoBean) {
                FormatoProdottoBean f = (FormatoProdottoBean) obj;
                jsonObj.put("id", f.getId());
                jsonObj.put("formatoMl", f.getFormatoMl());
                jsonObj.put("prezzo", f.getPrezzo());
                jsonObj.put("prezzoScontato", f.getPrezzoScontato());
                jsonObj.put("quantitaMagazzino", f.getQuantitaMagazzino());
                jsonObj.put("sku", f.getSku());
            }
            array.add(jsonObj);
        }
        return array;
    }
}
