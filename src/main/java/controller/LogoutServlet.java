package controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;

@WebServlet("/common/logout")
public class LogoutServlet extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        HttpSession session = req.getSession(false);
        if (session != null) {
            session.invalidate();
        }
        
        String isAjax = req.getHeader("X-Requested-With");
        if ("XMLHttpRequest".equals(isAjax)) {
            resp.setContentType("application/json");
            resp.getWriter().write("{\"success\":true}");
        } else {
            resp.sendRedirect(req.getContextPath() + "/view/home.jsp");
        }
    }
}
