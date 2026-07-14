package controller;
import java.util.List;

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
import java.beans.BeanInfo;
import java.beans.Introspector;
import java.beans.PropertyDescriptor;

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
    
    @SuppressWarnings("unchecked")
    private JSONArray listToJsonArray(List<?> list) throws Exception {
        JSONArray array = new JSONArray();
        if (list == null) return array;
        
        for (Object obj : list) {
            JSONObject jsonObj = new JSONObject();
            BeanInfo beanInfo = Introspector.getBeanInfo(obj.getClass());
            for (PropertyDescriptor pd : beanInfo.getPropertyDescriptors()) {
                if (pd.getName().equals("class")) continue;
                if (pd.getReadMethod() != null) {
                    Object value = pd.getReadMethod().invoke(obj);
                    if (value == null) {
                        jsonObj.put(pd.getName(), null);
                    } else if (value instanceof Number || value instanceof Boolean || value instanceof String) {
                        jsonObj.put(pd.getName(), value);
                    } else {
                        jsonObj.put(pd.getName(), value.toString());
                    }
                }
            }
            array.add(jsonObj);
        }
        return array;
    }
}
