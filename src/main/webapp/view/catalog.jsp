<%--
  Created by IntelliJ IDEA.
  User: Giuseppe
  Date: 18/05/2026
  Time: 18:42
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>

<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Profumeria G2 - Catalogo</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/global.css">
    <link rel="stylesheet" href="/css/footer.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/home.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/product_cards.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/catalog.css?v=2">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/responsive.css?v=3">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
</head>
<body>
    <jsp:include page="/include/header.jsp" />
    <main class="catalog-container">
        
        <!-- Bottone apertura filtri (solo mobile) -->
        <button type="button" id="mobile-filter-open" class="mobile-filter-open-btn">
            <i class="fa-solid fa-sliders"></i> Filtra e Ordina
        </button>
        <!-- Overlay scuro -->
        <div id="mobile-filter-overlay" class="filter-overlay"></div>

        <aside class="catalog-sidebar" id="catalog-sidebar">
            <div class="sidebar-header-mobile">
                <h3 style="margin-bottom: 20px; font-family: 'Philosopher', serif; font-size: 1.5rem;">Filtri</h3>
                <button type="button" id="mobile-filter-close" class="mobile-filter-close-btn"><i class="fa-solid fa-xmark"></i></button>
            </div>
            <form id="filter-form">
                <input type="hidden" name="page" id="filter-page" value="${currentPage != null ? currentPage : 1}">
                <input type="hidden" name="brandId" value="${param.brandId != null ? param.brandId : ''}">
                
                <div class="filter-group">
                    <h4>Ordina per</h4>
                    <select name="sort" class="filter-select">
                        <option value="pop">Popolarità (Voti alti)</option>
                        <option value="price_asc">Prezzo: Crescente</option>
                        <option value="price_desc">Prezzo: Decrescente</option>
                        <option value="name_asc">Nome: A-Z</option>
                    </select>
                </div>

                <div class="filter-group">
                    <h4>Prezzo</h4>
                    <div class="price-inputs">
                        <input type="number" name="prezzoMinimo" placeholder="Min &euro;" min="0" step="1">
                        <span>-</span>
                        <input type="number" name="prezzoMassimo" placeholder="Max &euro;" min="0" step="1">
                    </div>
                </div>

                <div class="filter-group">
                    <h4>Genere</h4>
                    <label class="filter-checkbox"><input type="checkbox" name="genere" value="Maschile"> Uomo</label>
                    <label class="filter-checkbox"><input type="checkbox" name="genere" value="Femminile"> Donna</label>
                    <label class="filter-checkbox"><input type="checkbox" name="genere" value="Unisex"> Unisex</label>
                </div>

                <div class="filter-group">
                    <h4>Concentrazione</h4>
                    <label class="filter-checkbox"><input type="checkbox" name="concentrazione" value="Eau de Parfum"> EDP</label>
                    <label class="filter-checkbox"><input type="checkbox" name="concentrazione" value="Eau de Toilette"> EDT</label>
                    <label class="filter-checkbox"><input type="checkbox" name="concentrazione" value="Extrait de Parfum"> Extrait</label>
                    <label class="filter-checkbox"><input type="checkbox" name="concentrazione" value="Acqua di Colonia"> Cologne</label>
                </div>

                <c:if test="${empty param.brandId}">
                <div class="filter-group">
                    <h4>Brand</h4>
                    <div class="brand-scroll-list">
                        <c:forEach items="${allBrands}" var="b">
                            <label class="filter-checkbox"><input type="checkbox" name="brandIds" value="${b.id}"> ${b.nome}</label>
                        </c:forEach>
                    </div>
                </div>
                </c:if>
            </form>
        </aside>


        
        <section class="catalog-content" id="catalog-content-wrapper">
            <jsp:include page="/include/catalog_results.jsp" />
        </section>


    </main>

    <jsp:include page="/include/footer.jsp" />
    
    <script src="${pageContext.request.contextPath}/js/catalog_filters.js?v=3"></script>
</body>

</html>

