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
<body class="admin-form-body">
    <div class="form-container">
        <h2><%= isEdit ? "Modifica Profumo: " + p.getNome() : "Aggiungi Nuovo Profumo" %></h2>
        <form action="${pageContext.request.contextPath}/admin/GestioneProfumoServlet" method="POST">
            <input type="hidden" name="azione" value="<%= isEdit ? "salva_modifica" : "salva_nuovo" %>">
            
            <% if (isEdit) { %>
                <input type="hidden" name="idProfumo" value="<%= p.getIdProfumo() %>">
            <% } %>

            <div class="form-group">
                <label>Nome</label>
                <input type="text" name="nome" class="form-control" required value="<%= isEdit && p.getNome() != null ? p.getNome().replace("\"", "&quot;") : "" %>">

                <label>Brand</label>
                <select name="idMarchio" class="form-control" required>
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

            <%
                List<model.bean.FormatoProdottoBean> formati = (List<model.bean.FormatoProdottoBean>) request.getAttribute("formati");
                if (formati != null && !formati.isEmpty()) {
            %>
                <hr class="form-divider">
                <h3 class="section-title">Gestione Prezzi Formati e Magazzino</h3>
                <% for(model.bean.FormatoProdottoBean f : formati) { %>
                    <div class="formato-row-existing">
                        <strong class="formato-row-title">Formato: <%= f.getFormatoMl() %> ml (SKU: <%= f.getSku() %>)</strong>
                        <div class="formato-flex-container">
                            <div class="formato-flex-item">
                                <label class="formato-label">Prezzo (&euro;)</label>
                                <input type="number" step="0.01" name="prezzo_<%= f.getId() %>" value="<%= f.getPrezzo() %>" class="form-control" required>
                            </div>
                            <div class="formato-flex-item">
                                <label class="formato-label">Prezzo Scontato (&euro;)</label>
                                <input type="number" step="0.01" name="sconto_<%= f.getId() %>" value="<%= (f.getPrezzoScontato() != null && f.getPrezzoScontato() > 0) ? f.getPrezzoScontato() : "" %>" class="form-control">
                            </div>
                            <div class="formato-flex-item">
                                <label class="formato-label">Qtà. Magazzino</label>
                                <input type="number" name="qta_<%= f.getId() %>" value="<%= f.getQuantitaMagazzino() %>" class="form-control" required>
                            </div>
                        </div>
                    </div>
                <% } %>
            <% } %>
            
            <hr class="form-divider">
            <h3 class="section-title">Aggiungi Nuovi Formati</h3>
            <div id="new-formati-container">
                <div class="new-formato-row">
                    <div class="new-formato-flex">
                        <div class="new-formato-item" style="min-width: 80px;">
                            <label class="formato-label">Formato (ml)</label>
                            <input type="number" name="new_formatoMl" class="form-control" placeholder="es. 50">
                        </div>
                        <div class="new-formato-item">
                            <label class="formato-label">Prezzo (&euro;)</label>
                            <input type="number" step="0.01" name="new_prezzo" class="form-control">
                        </div>
                        <div class="new-formato-item">
                            <label class="formato-label">Scontato (&euro;)</label>
                            <input type="number" step="0.01" name="new_sconto" class="form-control">
                        </div>
                        <div class="new-formato-item">
                            <label class="formato-label">Qtà</label>
                            <input type="number" name="new_qta" class="form-control" placeholder="es. 10">
                        </div>
                        <div class="new-formato-item">
                            <label class="formato-label">SKU (Opzionale)</label>
                            <input type="text" name="new_sku" class="form-control" placeholder="es. PR-50-ABC">
                        </div>
                    </div>
                </div>
            </div>
            <button type="button" class="btn btn-secondary" onclick="addFormatoRow()">+ Aggiungi un altro formato</button>
            
            <script>
            function addFormatoRow() {
                const container = document.getElementById('new-formati-container');
                const row = document.querySelector('.new-formato-row').cloneNode(true);
                row.querySelectorAll('input').forEach(input => input.value = '');
                container.appendChild(row);
            }
            </script>

            <div class="form-actions">
                <button type="submit" class="btn-submit">Salva Profumo</button>
                <a href="${pageContext.request.contextPath}/admin/admin_dashboard.jsp" class="btn-cancel">Annulla</a>
            </div>
        </form>
    </div>
</body>
</html>
