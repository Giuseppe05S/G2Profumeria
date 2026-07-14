<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="model.bean.OrdineBean" %>
<%@ page import="model.bean.UtenteBean" %>
<%@ page import="java.util.List" %>
<%
    OrdineBean o = (OrdineBean) request.getAttribute("ordine");
    List<UtenteBean> utenti = (List<UtenteBean>) request.getAttribute("utenti");
    boolean isEdit = (o != null);
%>
<!DOCTYPE html>
<html lang="it">
<head>
    <meta charset="UTF-8">
    <title><%= isEdit ? "Modifica Ordine" : "Aggiungi Ordine" %></title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/global.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/admin_dashboard.css?v=<%= System.currentTimeMillis() %>">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/admin_form.css?v=<%= System.currentTimeMillis() %>">
</head>
<body class="admin-form-body">
    <div class="form-container">
        <h2><%= isEdit ? "Modifica Ordine ID: " + o.getId() : "Aggiungi Nuovo Ordine" %></h2>
        <form action="${pageContext.request.contextPath}/GestioneOrdineServlet" method="POST">
            <input type="hidden" name="azione" value="<%= isEdit ? "salva_modifica" : "salva_nuovo" %>">
            
            <div class="form-group">
                <% if(isEdit) { %>
                    <input type="hidden" name="id" value="<%= o.getId() %>">
                <% } %>

                <label>Utente (Cliente)</label>
                <select name="idUtente" class="form-control" required>
                    <option value="">Seleziona un Utente</option>
                    <% if (utenti != null) {
                        for(UtenteBean u : utenti) { 
                            boolean selected = isEdit && u.getId() == o.getIdUtente();
                    %>
                        <option value="<%= u.getId() %>" <%= selected ? "selected" : "" %>><%= u.getNome() %> <%= u.getCognome() %> (<%= u.getEmail() %>)</option>
                    <%  } 
                    } %>
                </select>

                <label>Stato Ordine</label>
                <select name="stato" class="form-control" required>
                    <option value="in_attesa" <%= isEdit && o.getStato() != null && o.getStato().equalsIgnoreCase("in_attesa") ? "selected" : "" %>>In attesa</option>
                    <option value="pagato" <%= isEdit && o.getStato() != null && o.getStato().equalsIgnoreCase("pagato") ? "selected" : "" %>>Pagato</option>
                    <option value="spedito" <%= isEdit && o.getStato() != null && o.getStato().equalsIgnoreCase("spedito") ? "selected" : "" %>>Spedito</option>
                    <option value="consegnato" <%= isEdit && o.getStato() != null && o.getStato().equalsIgnoreCase("consegnato") ? "selected" : "" %>>Consegnato</option>
                    <option value="annullato" <%= isEdit && o.getStato() != null && o.getStato().equalsIgnoreCase("annullato") ? "selected" : "" %>>Annullato</option>
                </select>

                <label>Importo Totale (€)</label>
                <input type="number" step="0.01" name="importoTotale" class="form-control" required value="<%= isEdit ? o.getImportoTotale() : "" %>">

                <label>Costo Spedizione (€)</label>
                <input type="number" step="0.01" name="costoSpedizione" class="form-control" required value="<%= isEdit ? o.getCostoSpedizione() : "" %>">

                <label>ID Indirizzo Spedizione</label>
                <input type="number" name="idIndirizzoSpedizione" class="form-control"  required value="<%= isEdit ? o.getIdIndirizzoSpedizione() : "" %>">

                <label>Note Ordine</label>
                <textarea name="noteOrdine" class="form-control" rows="4" ><%= isEdit && o.getNoteOrdine() != null ? o.getNoteOrdine() : "" %></textarea>
            </div>

            <div style="margin-top: 30px;">
                <button type="submit" class="btn-submit">Salva Ordine</button>
                <a href="${pageContext.request.contextPath}/view/admin_dashboard.jsp" class="btn-cancel">Annulla</a>
            </div>
        </form>
    </div>
</body>
</html>
