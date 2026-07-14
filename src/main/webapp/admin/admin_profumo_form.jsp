<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="model.bean.ProfumoBean" %>
<%@ page import="model.bean.BrandBean" %>
<%@ page import="java.util.List" %>
<%
    ProfumoBean p = (ProfumoBean) request.getAttribute("profumo");
    List<BrandBean> brands = (List<BrandBean>) request.getAttribute("brands");
    boolean isEdit = (p != null);
%>
<!DOCTYPE html>
<html lang="it">
<head>
    <meta charset="UTF-8">
    <title>Profumeria G² - <%= isEdit ? "Modifica Profumo" : "Aggiungi Profumo" %></title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/global.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/admin_dashboard.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/admin_form.css">
</head>
<body style="background-color: var(--bg-neutral, #f8f9fa); font-family: var(--font-body, sans-serif); padding-bottom: 40px;">
    <div class="form-container">
        <h2><%= isEdit ? "Modifica Profumo: " + p.getNome() : "Aggiungi Nuovo Profumo" %></h2>
        <form action="${pageContext.request.contextPath}/admin/GestioneProfumoServlet" method="POST">
            <input type="hidden" name="azione" value="<%= isEdit ? "salva_modifica" : "salva_nuovo" %>">
            
            <% if (isEdit) { %>
                <input type="hidden" name="idProfumo" value="<%= p.getIdProfumo() %>">
            <% } %>

            <div class="form-group">
                <label>Nome</label>
                <input type="text" name="nome" class="form-control" style="margin-bottom: 15px;" required value="<%= isEdit && p.getNome() != null ? p.getNome().replace("\"", "&quot;") : "" %>">

                <label>Brand</label>
                <select name="idMarchio" class="form-control" style="margin-bottom: 15px;" required>
                    <option value="">Seleziona un Brand</option>
                    <% if (brands != null) {
                        for(BrandBean b : brands) { 
                            boolean selected = isEdit && b.getId().equals(p.getIdMarchio());
                    %>
                        <option value="<%= b.getId() %>" <%= selected ? "selected" : "" %>><%= b.getNome() %></option>
                    <%  } 
                    } %>
                </select>

                <label>Anno Uscita</label>
                <input type="number" name="annoUscita" class="form-control"  value="<%= isEdit && p.getAnnoUscita() != null ? p.getAnnoUscita() : "" %>">

                <label>Genere</label>
                <select name="genere" class="form-control">
                    <option value="Uomo" <%= isEdit && "Uomo".equals(p.getGenere()) ? "selected" : "" %>>Uomo</option>
                    <option value="Donna" <%= isEdit && "Donna".equals(p.getGenere()) ? "selected" : "" %>>Donna</option>
                    <option value="Unisex" <%= isEdit && "Unisex".equals(p.getGenere()) ? "selected" : "" %>>Unisex</option>
                    <option value="Neutro" <%= isEdit && "Neutro".equals(p.getGenere()) ? "selected" : "" %>>Neutro</option>
                </select>

                <label>Concentrazione</label>
                <input type="text" name="concentrazione" class="form-control" value="<%= isEdit && p.getConcentrazione() != null ? p.getConcentrazione() : "" %>">

                <label>Collezione</label>
                <input type="text" name="collezione" class="form-control" value="<%= isEdit && p.getCollezione() != null ? p.getCollezione().replace("\"", "&quot;") : "" %>">

                <label>Descrizione</label>
                <textarea name="descrizione" class="form-control" rows="4"><%= isEdit && p.getDescrizione() != null ? p.getDescrizione() : "" %></textarea>

                <label>Foto Principale (URL)</label>
                <input type="text" name="fotoPrincipale" class="form-control" value="<%= isEdit && p.getFotoPrincipale() != null ? p.getFotoPrincipale() : "" %>">
            </div>

            <!-- Campi Nascosti o di default per semplicità -->
            <input type="hidden" name="mediaVoti" value="<%= isEdit ? p.getMediaVoti() : 0 %>">
            <input type="hidden" name="numeroVoti" value="<%= isEdit ? p.getNumeroVoti() : 0 %>">

            <div style="margin-top: 30px;">
                <button type="submit" class="btn-submit">Salva Profumo</button>
                <a href="${pageContext.request.contextPath}/admin/admin_dashboard.jsp" class="btn-cancel">Annulla</a>
            </div>
        </form>
    </div>
</body>
</html>
