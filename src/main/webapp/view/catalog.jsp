<%--
  Created by IntelliJ IDEA.
  User: Giuseppe
  Date: 18/05/2026
  Time: 18:42
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Profumeria G2 - Catalogo</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/home-theme.css">
</head>
<body>
    <jsp:include page="/include/header.jsp" />
    <main class="catalog-container">

        <aside class="catalog-sidebar">
            <h3>Filtra per</h3>
            <p style="color: #888; font-size: 0.9rem;">(Filtri in costruzione...)</p>
        </aside>

        <section class="catalog-content">

            <div class="catalog-controls">
                <div class="results-count">
                    <span>Risultati: 9 fragranze</span>
                </div>

                <div class="controls-actions">
                    <div class="sort-by">
                        <label for="ordinamento">Ordina per:</label>
                        <select id="ordinamento" name="ordinamento">
                            <option value="rilevanza">Rilevanza</option>
                            <option value="prezzo_asc">Prezzo: Crescente</option>
                            <option value="prezzo_desc">Prezzo: Decrescente</option>
                            <option value="novita">Novità</option>
                        </select>
                    </div>

                    <div class="view-toggles">
                        <button class="view-btn active" id="btn-grid" title="Vista a Griglia">
                            <svg xmlns="http://www.w3.org/2000/svg" width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><rect x="3" y="3" width="7" height="7"></rect><rect x="14" y="3" width="7" height="7"></rect><rect x="14" y="14" width="7" height="7"></rect><rect x="3" y="14" width="7" height="7"></rect></svg>
                        </button>
                        <button class="view-btn" id="btn-list" title="Vista a Lista">
                            <svg xmlns="http://www.w3.org/2000/svg" width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><line x1="8" y1="6" x2="21" y2="6"></line><line x1="8" y1="12" x2="21" y2="12"></line><line x1="8" y1="18" x2="21" y2="18"></line><line x1="3" y1="6" x2="3.01" y2="6"></line><line x1="3" y1="12" x2="3.01" y2="12"></line><line x1="3" y1="18" x2="3.01" y2="18"></line></svg>
                        </button>
                    </div>
                </div>
            </div>

            <div class="catalog-grid">
                <jsp:include page="/include/card_prodotto.jsp" />
                <jsp:include page="/include/card_prodotto.jsp" />
                <jsp:include page="/include/card_prodotto.jsp" />
                <jsp:include page="/include/card_prodotto.jsp" />
                <jsp:include page="/include/card_prodotto.jsp" />
                <jsp:include page="/include/card_prodotto.jsp" />
            </div>

        </section>

    </main>

    <jsp:include page="/include/footer.jsp" />
    <script>
        document.addEventListener('DOMContentLoaded', function() {
            const btnGrid = document.getElementById('btn-grid');
            const btnList = document.getElementById('btn-list');
            const catalogGrid = document.querySelector('.catalog-grid');

            // Quando clicco "Lista"
            btnList.addEventListener('click', function() {
                catalogGrid.classList.add('list-view'); // Attiva lo stile lista nel CSS
                btnList.classList.add('active');        // Colora il bottone di oro
                btnGrid.classList.remove('active');     // Spegne l'altro bottone
            });

            // Quando clicco "Griglia"
            btnGrid.addEventListener('click', function() {
                catalogGrid.classList.remove('list-view'); // Torna alla griglia
                btnGrid.classList.add('active');           // Colora il bottone di oro
                btnList.classList.remove('active');        // Spegne l'altro bottone
            });
        });
    </script>
</body>
</html>
