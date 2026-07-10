<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="model.bean.UtenteBean" %>
<%
    UtenteBean u = (UtenteBean) request.getAttribute("utente");
    boolean isEdit = (u != null);
%>
<!DOCTYPE html>
<html lang="it">
<head>
    <meta charset="UTF-8">
    <title><%= isEdit ? "Modifica Utente" : "Aggiungi Utente" %></title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/global.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/admin_dashboard.css?v=<%= System.currentTimeMillis() %>">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/admin_form.css?v=<%= System.currentTimeMillis() %>">
</head>
<body class="admin-form-body">
    <div class="form-container">
        <h2><%= isEdit ? "Modifica Utente: " + u.getNome() + " " + u.getCognome() : "Aggiungi Nuovo Utente" %></h2>
        <form action="${pageContext.request.contextPath}/GestioneUtenteServlet" method="POST">
            <input type="hidden" name="azione" value="<%= isEdit ? "salva_modifica" : "salva_nuovo" %>">
            
            <div class="form-group">
                <% if(isEdit) { %>
                    <input type="hidden" name="id" value="<%= u.getId() %>">
                <% } %>

                <label>Nome</label>
                <input type="text" name="nome" class="form-control" required value="<%= isEdit && u.getNome() != null ? u.getNome().replace("\"", "&quot;") : "" %>">

                <label>Cognome</label>
                <input type="text" name="cognome" class="form-control" required value="<%= isEdit && u.getCognome() != null ? u.getCognome().replace("\"", "&quot;") : "" %>">

                <label>Email</label>
                <input type="email" name="email" class="form-control" required value="<%= isEdit && u.getEmail() != null ? u.getEmail() : "" %>">

                <label>Password <%= isEdit ? "(Lascia vuoto per non modificare)" : "" %></label>
                <input type="password" name="password" class="form-control" <%= isEdit ? "" : "required" %>>

                <label>Telefono</label>
                <input type="text" name="telefono" class="form-control" value="<%= isEdit && u.getTelefono() != null ? u.getTelefono() : "" %>">

                <label>Ruolo</label>
                <select name="ruolo" class="form-control" required>
                    <option value="cliente" <%= isEdit && "cliente".equals(u.getRuolo()) ? "selected" : "" %>>Cliente</option>
                    <option value="admin" <%= isEdit && "admin".equals(u.getRuolo()) ? "selected" : "" %>>Amministratore</option>
                </select>
            </div>

            <div style="margin-top: 30px;">
                <button type="submit" class="btn-submit">Salva Utente</button>
                <a href="${pageContext.request.contextPath}/view/admin_dashboard.jsp" class="btn-cancel">Annulla</a>
            </div>
        </form>
    </div>
</body>
</html>
