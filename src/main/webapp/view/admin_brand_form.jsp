<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="model.bean.BrandBean" %>
<%
    BrandBean b = (BrandBean) request.getAttribute("brand");
    boolean isEdit = (b != null);
%>
<!DOCTYPE html>
<html lang="it">
<head>
    <meta charset="UTF-8">
    <title><%= isEdit ? "Modifica Brand" : "Aggiungi Brand" %></title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/global.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/admin_dashboard.css?v=<%= System.currentTimeMillis() %>">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/admin_form.css?v=<%= System.currentTimeMillis() %>">
</head>
<body class="admin-form-body">
    <div class="form-container">
        <h2><%= isEdit ? "Modifica Brand: " + b.getNome() : "Aggiungi Nuovo Brand" %></h2>
        <form action="${pageContext.request.contextPath}/GestioneBrandServlet" method="POST">
            <input type="hidden" name="azione" value="<%= isEdit ? "salva_modifica" : "salva_nuovo" %>">
            
            <div class="form-group">
                <label>ID Brand</label>
                <input type="text" name="id" class="form-control" <%= isEdit ? "readonly" : "" %> value="<%= isEdit && b.getId() != null ? b.getId() : "" %>" placeholder="<%= isEdit ? "" : "Lascia vuoto per ID automatico" %>">

                <label>Nome Brand</label>
                <input type="text" name="nome" class="form-control" required value="<%= isEdit && b.getNome() != null ? b.getNome().replace("\"", "&quot;") : "" %>">

                <label>Paese</label>
                <input type="text" name="paese" class="form-control" value="<%= isEdit && b.getPaese() != null ? b.getPaese().replace("\"", "&quot;") : "" %>">

                <label>Attività Principale</label>
                <input type="text" name="attivitaPrincipale" class="form-control"  value="<%= isEdit && b.getAttivitaPrincipale() != null ? b.getAttivitaPrincipale().replace("\"", "&quot;") : "" %>">

                <label>Sito Web</label>
                <input type="text" name="sitoWeb" class="form-control"  value="<%= isEdit && b.getSitoWeb() != null ? b.getSitoWeb() : "" %>">

                <label>URL</label>
                <input type="text" name="url" class="form-control"  value="<%= isEdit && b.getUrl() != null ? b.getUrl() : "" %>">

                <label>URL Logo</label>
                <input type="text" name="urlLogo" class="form-control" value="<%= isEdit && b.getUrlLogo() != null ? b.getUrlLogo() : "" %>">

                <label>Società Controllante</label>
                <input type="text" name="societaControllante" class="form-control" value="<%= isEdit && b.getSocietaControllante() != null ? b.getSocietaControllante().replace("\"", "&quot;") : "" %>">

                <label>Descrizione</label>
                <textarea name="descrizione" class="form-control" rows="4"><%= isEdit && b.getDescrizione() != null ? b.getDescrizione() : "" %></textarea>

                <input type="hidden" name="conteggioProfumi" value="<%= isEdit ? b.getConteggioProfumi() : 0 %>">
            </div>

            <div style="margin-top: 30px;">
                <button type="submit" class="btn-submit">Salva Brand</button>
                <a href="${pageContext.request.contextPath}/view/admin_dashboard.jsp" class="btn-cancel">Annulla</a>
            </div>
        </form>
    </div>
</body>
</html>
