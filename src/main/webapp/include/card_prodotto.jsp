<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<%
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
    if (oldPrice == null) oldPrice = "187,50";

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
    
    // Add hoverImage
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
   data-id="1" 
   data-name="<%= name %>" 
   data-price="<%= price.replace(",", ".") %>" 
   data-format="<%= format %>" 
   data-image="<%= image %>">
    
    <!-- Immagine e Azioni Hover -->
    <div class="card-image-wrapper">
        <a href="${pageContext.request.contextPath}/prodotto?id=${requestScope.currentProfumo.idProfumo}" class="card-image-link">
            <div class="product-image">
                <img src="<%= image %>" alt="<%= name %>" class="img-slide slide-active" data-index="0">
                <% if (hoverImage != null && !hoverImage.isEmpty() && !hoverImage.equals("null")) { %>
                <img src="${pageContext.request.contextPath}/<%= hoverImage %>" alt="<%= name %> Note" class="img-slide" data-index="1">
                
                <!-- Progress Bars per lo Slideshow Hover -->
                <div class="card-progress-bars">
                    <div class="progress-bar" data-target="0"><div class="progress"></div></div>
                    <div class="progress-bar" data-target="1"><div class="progress"></div></div>
                </div>
                <% } %>
            </div>
        </a>

        <!-- Badges -->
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

        <!-- Hover Actions -->
        <div class="card-hover-actions">
            <button class="action-btn inline-add-to-cart-trigger" aria-label="Aggiungi al carrello" title="Aggiungi al carrello">
                <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.5" class="icon-action"><path d="M6 2L3 6v14a2 2 0 0 0 2 2h14a2 2 0 0 0 2-2V6l-3-4z"></path><line x1="3" y1="6" x2="21" y2="6"></line><path d="M16 10a4 4 0 0 1-8 0"></path></svg>
            </button>
            <button class="action-btn quick-view-trigger" aria-label="Quick View" title="Quick View">
                <i class="fa-regular fa-eye icon-action" style="font-size: 1.1rem; display: flex; align-items: center; justify-content: center;"></i>
            </button>
            <button class="action-btn add-to-wishlist-trigger" aria-label="Aggiungi alla Wishlist" title="Aggiungi alla Wishlist">
                <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.5" stroke-linecap="round" stroke-linejoin="round" class="icon-action"><path d="M20.84 4.61a5.5 5.5 0 0 0-7.78 0L12 5.67l-1.06-1.06a5.5 5.5 0 0 0-7.78 7.78l1.06 1.06L12 21.23l7.78-7.78 1.06-1.06a5.5 5.5 0 0 0 0-7.78z"></path></svg>
            </button>
        </div>
    </div>

    <!-- Container Inferiore con Testi e Quick Add -->
    <div class="card-bottom-container">
        
        <!-- Informazioni Prodotto (Visibili di default) -->
        <div class="card-info-wrapper">
            <p class="brand"><%= brand %></p>
            <a href="${pageContext.request.contextPath}/prodotto?id=${requestScope.currentProfumo.idProfumo}" class="title-link">
                <h3 style="font-family: 'Philosopher', serif; display: flex; align-items: center; justify-content: center; gap: 6px; margin: 0; margin-bottom: 5px;">
                    <%= name %>
                    <%= iconHtml %>
                </h3>
            </a>
            
            <div class="card-rating">
                <span class="star filled">&#9733;</span>
                <span class="star filled">&#9733;</span>
                <span class="star filled">&#9733;</span>
                <span class="star filled">&#9733;</span>
                <span class="star half">&#9733;</span>
                <span class="rating-count">(42)</span>
            </div>

            <p class="format"><%= format %> - <%= ml %> ML</p>

            <div class="price-container">
                <% if (oldPrice != null && !oldPrice.isEmpty() && !oldPrice.equals("null")) { %>
                <span class="price-old">&euro; <%= oldPrice %></span>
                <% } %>
                <span class="price-new">&euro; <%= price %></span>
            </div>
        </div>

        <!-- Inline Quick Add (Nascosto di default) -->
        <div class="inline-quick-add">
            <button class="inline-close-btn">&times;</button>
            <div class="inline-format-options">
                <c:if test="${not empty requestScope.currentProfumo}">
                    <c:forEach items="${requestScope.currentProfumo.formati}" var="formato">
                        <button class="inline-format-option ${not empty requestScope.currentProfumo.defaultFormato and formato.id == requestScope.currentProfumo.defaultFormato.id ? 'selected' : ''}" 
                                data-price="${not empty formato.prezzoScontato ? formato.prezzoScontato : formato.prezzo}" 
                                data-old-price="${not empty formato.prezzoScontato ? formato.prezzo : ''}"
                                data-id-formato="${formato.id}"
                                ${formato.quantitaMagazzino == 0 ? 'disabled style="opacity: 0.5; cursor: not-allowed;"' : ''}>
                            ${formato.formatoMl} ML
                        </button>
                    </c:forEach>
                </c:if>
                <c:if test="${empty requestScope.currentProfumo}">
                    <button class="inline-format-option selected" data-price="<%= price %>"><%= ml %> ML</button>
                    <button class="inline-format-option" data-price="250,00">100 ML</button>
                </c:if>
            </div>
            <div class="inline-qty-cart-row">
                <div class="inline-qty-selector">
                    <button class="inline-qty-btn minus">&minus;</button>
                    <input type="number" class="inline-qty-input" value="1" min="1" readonly>
                    <button class="inline-qty-btn plus">&plus;</button>
                </div>
                <button class="inline-add-btn add-to-cart-btn"><i class="fa-solid fa-cart-plus"></i> &mdash; &euro; <span class="inline-btn-price"><%= price %></span></button>
            </div>
        </div>

    </div>
</div>
