<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<%
    String id = request.getParameter("id");
    String name = request.getParameter("name");
    if (name == null) name = "Eternal Vanille";
    String brand = request.getParameter("brand");
    if (brand == null) brand = "Brand Lusso";
    String format = request.getParameter("format");
    if (format == null) format = "Eau de Parfum";
    String ml = request.getParameter("ml");
    if (ml == null) ml = "50";
    String price = request.getParameter("price");
    if (price == null) price = "150,00";
    String oldPrice = request.getParameter("oldPrice");
    String priceMax = request.getParameter("priceMax");
    String ratingStr = request.getParameter("rating");
    double rating = (ratingStr != null && !ratingStr.isEmpty() && !ratingStr.equals("null")) ? Double.parseDouble(ratingStr) : 4.5;
    String reviewsStr = request.getParameter("reviews");
    int reviews = (reviewsStr != null && !reviewsStr.isEmpty() && !reviewsStr.equals("null")) ? Integer.parseInt(reviewsStr) : 42;
    String image = request.getParameter("image");
    if (image == null) image = request.getContextPath() + "/images/profumo-base.jpg";
    String genere = request.getParameter("genere");
    if (genere == null) genere = "unisex";
    String iconHtml = "";
    if (genere.equalsIgnoreCase("maschile")) {
        iconHtml = "<i class=\"fa-solid fa-mars\" style=\"font-size: 0.9rem; color: #64b5f6;\"></i>";
    } else if (genere.equalsIgnoreCase("femminile")) {
        iconHtml = "<i class=\"fa-solid fa-venus\" style=\"font-size: 0.9rem; color: #f48fb1;\"></i>";
    } else {
        iconHtml = "<i class=\"fa-solid fa-venus-mars\" style=\"font-size: 0.9rem; background: linear-gradient(135deg, #f48fb1 50%, #64b5f6 50%); -webkit-background-clip: text; -webkit-text-fill-color: transparent; display: inline-block;\"></i>";
    }
    // Aggiungi hoverImage
    String hoverImage = request.getParameter("hoverImage");
    String badge = request.getParameter("badge");
    if (badge == null) badge = "LEGNOSO";
    String badgeIconSvg = "";
    if (badge != null) {
        String b = badge.toLowerCase();
        if (b.contains("best")) {
            // Stella rossa
            badgeIconSvg = "<polygon points=\"8 1 10.16 5.52 15 6.13 11.5 9.68 12.32 14.5 8 12 3.68 14.5 4.5 9.68 1 6.13 5.84 5.52 8 1\" fill=\"#d32f2f\" stroke=\"#d32f2f\" stroke-width=\"1.5\" stroke-linecap=\"round\" stroke-linejoin=\"round\"></polygon>";
        } else if (b.contains("novit")) {
            // Freccia
            badgeIconSvg = "<path d=\"M10.4997 4.5H14.1663V8.16667M13.8237 4.85L9.60914 9.05853C9.08834 9.5786 8.24467 9.57833 7.72421 9.05787L6.94247 8.27613C6.42178 7.75547 5.57757 7.75547 5.05687 8.27613L1.83301 11.5\" stroke=\"currentColor\" stroke-width=\"1.5\" stroke-linecap=\"round\" stroke-linejoin=\"round\"></path>";
        } else if (b.contains("agrumato")) {
            // Spicchio d'arancia
            badgeIconSvg = "<path d=\"M2 8a6 6 0 0 0 12 0H2Zm6 0v5M8 8L4.5 11.5M8 8l3.5 3.5\" stroke=\"currentColor\" stroke-width=\"1.5\" stroke-linecap=\"round\" stroke-linejoin=\"round\"/>";
        } else if (b.contains("legnoso")) {
            // Tronco di legno (cilindro log)
            badgeIconSvg = "<path d=\"M4 6c0 1.5 1.5 2 4 2s4-.5 4-2c0-1.5-1.5-2-4-2s-4 .5-4 2Zm0 0v6c0 1.5 1.5 2 4 2s4-.5 4-2V6\" stroke=\"currentColor\" stroke-width=\"1.5\" stroke-linecap=\"round\" stroke-linejoin=\"round\"/>";
        } else if (b.contains("cuoiato")) {
            // Goccia cuoio
            badgeIconSvg = "<path d=\"M8 15A5.5 5.5 0 0 0 13.5 9.5c0-3.5-5.5-8.5-5.5-8.5S2.5 6 2.5 9.5A5.5 5.5 0 0 0 8 15Z\" stroke=\"currentColor\" stroke-width=\"1.5\" stroke-linecap=\"round\" stroke-linejoin=\"round\"></path>";
        } else if (b.contains("floreal")) {
            // Fiore
            badgeIconSvg = "<path d=\"M8 8a3 3 0 1 0 0-6 3 3 0 1 0 0 6Zm0 0a3 3 0 1 0 0 6 3 3 0 1 0 0-6Zm0 0a3 3 0 1 0 6 0 3 3 0 1 0-6 0Zm0 0a3 3 0 1 0-6 0 3 3 0 1 0 6 0Z\" stroke=\"currentColor\" stroke-width=\"1.5\"/>";
        } else if (b.contains("aromatico")) {
            // Foglie con il vento
            badgeIconSvg = "<path d=\"M2 4a3 3 0 0 1 4 2 3 3 0 0 1 4-2M4 9a3 3 0 0 1 4 2M1 7h4M7 11h4\" stroke=\"currentColor\" stroke-width=\"1.5\" stroke-linecap=\"round\"/>";
        } else {
            badgeIconSvg = "<polygon points=\"8 1 10.16 5.52 15 6.13 11.5 9.68 12.32 14.5 8 12 3.68 14.5 4.5 9.68 1 6.13 5.84 5.52 8 1\" stroke=\"currentColor\" stroke-width=\"1.5\" stroke-linecap=\"round\" stroke-linejoin=\"round\"></polygon>";
        }
    }
%>
<div class="product-card" 
   data-id="<%= id %>" 
   data-name="<%= name %>" 
   data-price="<%= price.replace(",", ".") %>" 
   data-format="<%= format %>" 
   data-id-formato="${requestScope.currentProfumo.formati[0].id}"
   data-image="<%= image %>">
    <%-- Immagine e Azioni Hover --%>
    <div class="card-image-wrapper">
        <a href="${pageContext.request.contextPath}/prodotto?id=<%= id %>" class="card-image-link">
            <div class="product-image">
                <img src="<%= image %>" alt="<%= name %>" class="img-slide slide-active" data-index="0">
                <% if (hoverImage != null && !hoverImage.isEmpty() && !hoverImage.equals("null")) { %>
                <img src="${pageContext.request.contextPath}/<%= hoverImage %>" alt="<%= name %> Note" class="img-slide" data-index="1">
                <%-- Progress Bars per lo Slideshow Hover --%>
                <div class="card-progress-bars">
                    <div class="progress-bar" data-target="0"><div class="progress"></div></div>
                    <div class="progress-bar" data-target="1"><div class="progress"></div></div>
                </div>
                <% } %>
            </div>
        </a>
        <%-- Badges --%>
        <% if (oldPrice != null && !oldPrice.isEmpty() && !oldPrice.equals("null")) { %>
            <div class="card-ribbon"><span>Sale</span></div>
        <% } %>
        <div class="card-badges-container">
            <div class="card-badge">
                <svg viewBox="0 0 16 16" fill="none" xmlns="http://www.w3.org/2000/svg" class="badge-icon">
                    <%= badgeIconSvg %>
                </svg>
                <span class="badge-text"><%= badge %></span>
            </div>
        </div>
        <%-- Azioni Hover --%>
        <div class="card-hover-actions">
            <button class="action-btn add-to-cart-btn" aria-label="Aggiungi al carrello" title="Aggiungi al carrello">
                <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.5" class="icon-action"><path d="M6 2L3 6v14a2 2 0 0 0 2 2h14a2 2 0 0 0 2-2V6l-3-4z"></path><line x1="3" y1="6" x2="21" y2="6"></line><path d="M16 10a4 4 0 0 1-8 0"></path></svg>
            </button>
            <button class="action-btn add-to-wishlist-trigger" aria-label="Aggiungi alla Wishlist" title="Aggiungi alla Wishlist">
                <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.5" stroke-linecap="round" stroke-linejoin="round" class="icon-action"><path d="M20.84 4.61a5.5 5.5 0 0 0-7.78 0L12 5.67l-1.06-1.06a5.5 5.5 0 0 0-7.78 7.78l1.06 1.06L12 21.23l7.78-7.78 1.06-1.06a5.5 5.5 0 0 0 0-7.78z"></path></svg>
            </button>
        </div>
    </div>
    <%-- Container Inferiore con Testi e Aggiunta Rapida --%>
    <div class="card-bottom-container">
        <%-- Informazioni Prodotto (Visibili di default) --%>
        <div class="card-info-wrapper">
            <p class="brand"><%= brand %></p>
            <a href="${pageContext.request.contextPath}/prodotto?id=<%= id %>" class="title-link">
                <h3 style="font-family: 'Philosopher', serif; display: flex; align-items: center; justify-content: center; gap: 6px; margin: 0; margin-bottom: 5px;">
                    <%= name %>
                    <%= iconHtml %>
                </h3>
            </a>
            <c:if test="${not empty requestScope.currentProfumo.collezione}">
                <div class="list-view-extra list-view-collezione" style="display: none; font-family: 'Philosopher', serif; font-style: italic; color: #666; font-size: 0.95rem; margin-top: 2px;">
                    ${requestScope.currentProfumo.collezione} Collection
                </div>
            </c:if>
            <div class="list-view-extra list-view-concentrazione" style="display: none; text-transform: uppercase; letter-spacing: 0.5px; color: #888; font-size: 0.85rem; margin-top: 4px; margin-bottom: 8px;">
                ${not empty requestScope.currentProfumo.concentrazione ? requestScope.currentProfumo.concentrazione : ''}<c:if test="${empty requestScope.currentProfumo.concentrazione}"><%= format %></c:if> &mdash; ${not empty requestScope.currentProfumo.annoUscita ? requestScope.currentProfumo.annoUscita : ''}
            </div>
            <div class="card-rating" style="display: flex; align-items: center; gap: 4px;">
                <span class="rating-value" style="font-weight: 600; font-size: 0.9rem; color: var(--color-onyx);"><%= String.format(java.util.Locale.US, "%.1f", rating) %></span>
                <div class="stars" style="display: flex; margin-left: 2px;">
                <% for(int i=1; i<=5; i++) { 
                    if(rating >= i) { %>
                        <span class="star filled" style="color: var(--color-brown-red); font-size: 1.1rem;">&#9733;</span>
                    <% } else if(rating >= i - 0.5) { %>
                        <span class="star half" style="color: var(--color-brown-red); font-size: 1.1rem;">&#9733;</span>
                    <% } else { %>
                        <span class="star empty" style="color: #e0e0e0; font-size: 1.1rem;">&#9733;</span>
                    <% } 
                } %>
                </div>
                <span class="rating-count" style="font-size: 0.75rem; color: #999; margin-left: 4px;">(<%= reviews %>)</span>
            </div>
            <p class="format"><%= format %> - <%= ml %> ML</p>
            <div class="price-container">
                <% 
                boolean showRange = false;
                if (priceMax != null && !priceMax.isEmpty() && !priceMax.equals("null")) {
                    try {
                        double pVal = Double.parseDouble(price.replace(",", "."));
                        double pMaxVal = Double.parseDouble(priceMax.replace(",", "."));
                        if (pMaxVal > pVal) showRange = true;
                    } catch(Exception e) {}
                }
                if (showRange) { 
                %>
                    <span class="price-new">Da &euro; <%= price %> a &euro; <%= priceMax.replace(".", ",") %></span>
                <% } else { %>
                    <% if (oldPrice != null && !oldPrice.isEmpty() && !oldPrice.equals("null")) { %>
                    <span class="price-old">&euro; <%= oldPrice %></span>
                    <% } %>
                    <span class="price-new">&euro; <%= price %></span>
                <% } %>
            </div>
        </div>

    </div>
</div>

