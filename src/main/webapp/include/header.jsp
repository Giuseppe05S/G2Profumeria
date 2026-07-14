<%--
  Created by IntelliJ IDEA.
  User: Giuseppe
  Date: 11/05/2026
  Time: 21:52
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>

<link rel="stylesheet" href="${pageContext.request.contextPath}/css/header.css?v=<%= System.currentTimeMillis() %>">

<svg xmlns="http://www.w3.org/2000/svg" style="display: none;">
    <symbol id="icon-search" viewBox="0 0 24 24" stroke-width="1.5">
        <path stroke-linecap="round" stroke-linejoin="round" d="m21 21-5.197-5.197m0 0A7.5 7.5 0 1 0 5.196 5.196a7.5 7.5 0 0 0 10.607 10.607Z" fill="none" stroke="currentColor"/>
    </symbol>
    <symbol id="icon-close" viewBox="0 0 24 24" stroke-width="1.5">
        <path stroke-linecap="round" stroke-linejoin="round" d="M6 18 18 6M6 6l12 12" fill="none" stroke="currentColor"/>
    </symbol>
    <symbol id="icon-cart" viewBox="0 0 24 24" stroke-width="1.5">
        <path stroke-linecap="round" stroke-linejoin="round" d="M2.25 3h1.386c.51 0 .955.343 1.087.835l.383 1.437M7.5 14.25a3 3 0 0 0-3 3h15.75m-12.75-3h11.218c1.121-2.3 2.1-4.684 2.924-7.138a60.114 60.114 0 0 0-16.536-1.84M7.5 14.25 5.106 5.272M6 20.25a.75.75 0 1 1-1.5 0 .75.75 0 0 1 1.5 0Zm12.75 0a.75.75 0 1 1-1.5 0 .75.75 0 0 1 1.5 0Z" />
    </symbol>

    <symbol id="icon-heart" viewBox="0 0 24 24" stroke-width="1.5">
        <path stroke-linecap="round" stroke-linejoin="round" d="M21 8.25c0-2.485-2.099-4.5-4.688-4.5-1.935 0-3.597 1.126-4.312 2.733-.715-1.607-2.377-2.733-4.313-2.733C5.1 3.75 3 5.765 3 8.25c0 7.22 9 12 9 12s9-4.78 9-12Z" />
    </symbol>

    <symbol id="icon-user" viewBox="0 0 24 24" stroke-width="1.5">
        <path stroke-linecap="round" stroke-linejoin="round" d="M15.75 6a3.75 3.75 0 1 1-7.5 0 3.75 3.75 0 0 1 7.5 0ZM4.501 20.118a7.5 7.5 0 0 1 14.998 0A17.933 17.933 0 0 1 12 21.75c-2.676 0-5.216-.584-7.499-1.632Z" />
    </symbol>
</svg>

<header>
    <!-- Overlay barra di ricerca -->
    <div class="search-overlay-header" id="searchOverlayHeader">
        <div class="header_logo main-nav-logo">
            <a href="${pageContext.request.contextPath}/" title="Profumeria G2">
                <div class="logo">
                    <img class="logo_profumeria" src="${pageContext.request.contextPath}/images/header/logo_profumeria_clear.png" alt="Logo Profumeria">
                </div>
            </a>
        </div>
        
        <form action="${pageContext.request.contextPath}/catalogo" method="GET" class="search-container overlay-search-container">
            <svg class="search-icon-svg" xmlns="http://www.w3.org/2000/svg" width="22" height="22" viewBox="0 0 30 30">
                <path d="M13 3C7.489 3 3 7.489 3 13s4.489 10 10 10a9.95 9.95 0 0 0 6.322-2.264l5.971 5.971a1 1 0 1 0 1.414-1.414l-5.97-5.97A9.95 9.95 0 0 0 23 13c0-5.511-4.489-10-10-10m0 2c4.43 0 8 3.57 8 8s-3.57 8-8 8-8-3.57-8-8 3.57-8 8-8"/>
            </svg>
            <input type="text" name="q" placeholder="Cerca una fragranza..." class="search-input" id="overlaySearchInput" required autocomplete="off">
            <button type="submit" class="search-btn">Cerca</button>
            <div id="searchResultsDropdown" class="search-results-dropdown"></div>
        </form>

        <div class="nav-actions overlay-actions">
            <a href="#" id="overlayWishlistBtn" aria-label="Wishlist" class="nav-icon-container">
                <svg class="navbar-icon"><use href="#icon-heart"></use></svg>
                <span class="wishlist-dot" id="overlayWishlistDot"></span>
            </a>
            <a href="${pageContext.request.contextPath}${empty sessionScope.utente ? '/login' : (sessionScope.utente.ruolo eq 'admin' ? '/view/admin_dashboard.jsp' : '/profilo')}"
               aria-label="${empty sessionScope.utente ? 'Accedi' : (sessionScope.utente.ruolo eq 'admin' ? 'Amministrazione' : 'Profilo')}"
               class="nav-icon-container user-nav-link">
                <svg class="navbar-icon"><use href="#icon-user"></use></svg>
            </a>
            <a href="#" id="overlayCartBtn" aria-label="Carrello" class="nav-icon-container">
                <svg class="navbar-icon"><use href="#icon-cart"></use></svg>
                <span class="cart-badge" id="overlayCartBadgeCount" style="display: none;">0</span>
            </a>
            <button id="closeSearchOverlay" class="close-search-btn" aria-label="Chiudi ricerca">
                <svg class="navbar-icon"><use href="#icon-close"></use></svg>
            </button>
        </div>
    </div>

    <nav class="navbar" style="position: relative;">
        <!-- Popup notifica di aggiunta al carrello -->
        <div class="cart-notification-banner" id="cartNotificationBanner">
            <button id="cartNotificationRemove" class="cart-notification-remove" title="Rimuovi">
                <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" width="16" height="16">
                    <polyline points="3 6 5 6 21 6"></polyline>
                    <path d="M19 6l-1 14a2 2 0 0 1-2 2H8a2 2 0 0 1-2-2L5 6"></path>
                    <path d="M10 11v6"></path>
                    <path d="M14 11v6"></path>
                    <path d="M9 6V4a1 1 0 0 1 1-1h4a1 1 0 0 1 1 1v2"></path>
                </svg>
            </button>
            <div class="cart-notification-img-container">
                <img id="cartNotificationImg" src="" alt="Prodotto Aggiunto">
            </div>
            <button id="cartNotificationOpen" class="cart-notification-link">VISUALIZZA CARRELLO</button>
        </div>

        <button class="mobile-menu-toggle" id="mobileMenuToggle" aria-label="Apri menu">
            <svg fill="none" stroke="currentColor" stroke-width="2" width="24" height="24" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" d="M4 6h16M4 12h16M4 18h16"></path>
            </svg>
        </button>

        <div class="header_logo main-nav-logo">
            <a href="${pageContext.request.contextPath}/" title="Profumeria G2">
                <div class="logo">
                    <img class="logo_profumeria" src="${pageContext.request.contextPath}/images/header/logo_profumeria_clear.png" alt="Logo Profumeria">
                </div>
            </a>
        </div>

        <div class="mobile-menu-overlay-backdrop" id="mobileMenuOverlay"></div>

        <div class="nav-links" id="nav-links">
            <div class="mobile-menu-header">
                <a href="${pageContext.request.contextPath}${empty sessionScope.utente ? '/login' : (sessionScope.utente.ruolo eq 'admin' ? '/view/admin_dashboard.jsp' : '/profilo')}"
                   class="mobile-user-link">
                    <svg class="navbar-icon" width="24" height="24"><use href="#icon-user"></use></svg>
                    <span>${empty sessionScope.utente ? 'Accedi' : (sessionScope.utente.ruolo eq 'admin' ? 'Amministrazione' : 'Profilo')}</span>
                </a>
                <button class="mobile-menu-close" id="mobileMenuClose" aria-label="Chiudi menu">
                    <svg class="navbar-icon" width="24" height="24"><use href="#icon-close"></use></svg>
                </button>
            </div>
            
            <div class="mobile-search-container">
                <form action="${pageContext.request.contextPath}/catalogo" method="GET" class="mobile-search-form">
                    <input type="text" name="q" placeholder="Cerca una fragranza..." class="mobile-search-input" required autocomplete="off">
                    <button type="submit" class="mobile-search-btn" aria-label="Cerca">
                        <svg class="navbar-icon" width="20" height="20"><use href="#icon-search"></use></svg>
                    </button>
                </form>
            </div>

            <ul class="category">
                <li class="links"><a href="#">Novit&agrave;</a></li>
                <li class="links"><a href="#">Best Seller</a></li>
                <li class="links"><a href="${pageContext.request.contextPath}/catalogo">Profumi</a></li>
                <li class="links"><a href="#">Linea Corpo</a></li>
                <li class="links"><a href="#">Cofanetti</a></li>
                <li class="links"><a href="${pageContext.request.contextPath}/brands">Brands</a></li>
            </ul>
        </div>

        <div class="nav-actions">
            <a href="#" id="openSearchOverlayBtn" aria-label="Cerca" class="nav-icon-container">
                <svg class="navbar-icon"><use href="#icon-search"></use></svg>
            </a>
            <a href="#" id="wishlistIconBtn" aria-label="Wishlist" class="nav-icon-container">
                <svg class="navbar-icon"><use href="#icon-heart"></use></svg>
                <span class="wishlist-dot" id="wishlistDot"></span>
            </a>
            <a href="${pageContext.request.contextPath}${empty sessionScope.utente ? '/login' : (sessionScope.utente.ruolo eq 'admin' ? '/view/admin_dashboard.jsp' : '/profilo')}"
               aria-label="${empty sessionScope.utente ? 'Accedi' : (sessionScope.utente.ruolo eq 'admin' ? 'Amministrazione' : 'Profilo')}"
               class="nav-icon-container user-nav-link">
                <svg class="navbar-icon"><use href="#icon-user"></use></svg>
            </a>
            <a href="#" id="cartIconBtn" aria-label="Carrello" class="nav-icon-container">
                <svg class="navbar-icon"><use href="#icon-cart"></use></svg>
                <span class="cart-badge" id="cartBadgeCount" style="display: none;">0</span>
            </a>
        </div>
    </nav>
</header>

<div class="cart-overlay" id="cartOverlay"></div>

<div class="side-cart" id="sideCart">
    <div class="cart-header">
        <h3>Shopping Cart</h3>
        <button class="close-cart" id="closeCartBtn">
            <svg class="m-svg-icon--large" fill="none" stroke="currentColor" stroke-width="2" width="18" viewBox="0 0 24 24">
              <path stroke-linecap="round" stroke-linejoin="round" d="M6 18L18 6M6 6l12 12"></path>
            </svg>
        </button>
    </div>

    <div class="cart-body xo-scrollbar">
        <div class="cart-items" id="cartItemsContainer">
            <!-- Il messaggio per carrello vuoto verrà inserito da JS se necessario -->
        </div>
    </div>

    <div class="cart-footer" id="cartFooter" style="display:none;">
        <div class="cart-order-note">
            <svg viewBox="0 0 24 24" width="18" fill="none" stroke="currentColor" stroke-width="1.5"><rect x="3" y="4" width="18" height="18" rx="2" ry="2"></rect><line x1="16" y1="2" x2="16" y2="6"></line><line x1="8" y1="2" x2="8" y2="6"></line><line x1="3" y1="10" x2="21" y2="10"></line></svg>
            <span>Aggiungi una nota all'ordine</span>
        </div>
        
        <div class="cart-total-section">
            <div class="cart-total">
                <span class="total-label">Totale</span>
                <span class="total-price" id="cartTotaleDisplay">&euro; 0,00</span>
            </div>
            <div class="cart-taxes-note">
                Tasse e <span style="color: var(--color-brown-red, #a52a2a);">spedizione</span> calcolati al checkout
            </div>
        </div>
        
        <div class="cart-buttons">
            <a href="#" class="btn-checkout">Procedi all'Ordine</a>
            <a href="${pageContext.request.contextPath}/carrello" class="btn-view-cart">Visualizza Carrello</a>
        </div>
    
    </div>
    
    <!-- Pannello note ordine -->
    <div id="orderNoteDrawer" class="order-note-drawer">
        <div class="order-note-drawer-header">
            <h4>Aggiungi una nota all'ordine</h4>
        </div>
        <div class="order-note-drawer-body">
            <textarea id="orderNoteText" rows="4" placeholder="Come possiamo aiutarti?"></textarea>
        </div>
        <div class="order-note-drawer-footer">
            <button class="btn-order-note-add" id="saveOrderNoteBtn">SALVA</button>
            <button class="btn-order-note-cancel" id="cancelOrderNoteBtn">ANNULLA</button>
        </div>
    </div>
</div>

<div class="side-cart" id="sideWishlist">
    <div class="cart-header">
        <h3>La tua Wishlist</h3>
        <button class="close-cart" id="closeWishlistBtn">
            <svg viewBox="0 0 24 24" width="24" height="24" fill="none" stroke="currentColor" stroke-width="2"><line x1="18" y1="6" x2="6" y2="18"></line><line x1="6" y1="6" x2="18" y2="18"></line></svg>
        </button>
    </div>

    <div class="cart-body xo-scrollbar" style="flex: 1; overflow-y: auto;">
        <div class="cart-items" id="wishlistItemsContainer">
            <!-- Il js inietta qui dentro i preferiti -->
        </div>
    </div>
    
    <div class="cart-footer" id="wishlistFooter" style="text-align: center; padding: 20px; display: none;">
        <p style="margin: 10px 0 20px; color: #555; font-size: 1rem; font-family: 'Philosopher', serif;">Ogni profumo &egrave; un ricordo in attesa di essere vissuto.</p>
        <button class="btn-checkout" style="width: 100%;" onclick="document.getElementById('closeWishlistBtn').click();">Continua lo Shopping</button>
    </div>
</div>
<script>
    window.contextPath = "${pageContext.request.contextPath}";
    window.isUserLoggedIn = ${not empty sessionScope.utente};
</script>
<script src="${pageContext.request.contextPath}/js/mock-cart.js?v=8" defer></script>
<script src="${pageContext.request.contextPath}/js/shop-interactions.js?v=3" defer></script>
<script src="${pageContext.request.contextPath}/js/search_overlay.js" defer></script>

<script>
    document.addEventListener("DOMContentLoaded", function() {
        const mobileMenuToggle = document.getElementById('mobileMenuToggle');
        const mobileMenuClose = document.getElementById('mobileMenuClose');
        const navLinks = document.getElementById('nav-links');
        const mobileMenuOverlay = document.getElementById('mobileMenuOverlay');
        const navbar = document.querySelector('nav.navbar');
        const navActions = document.querySelector('.nav-actions');

        function openMobileMenu() {
            // Spostiamo il menu nel body per evitare problemi di CSS (sticky/backdrop-filter bug)
            document.body.appendChild(mobileMenuOverlay);
            document.body.appendChild(navLinks);
            
            // Forza il reflow
            navLinks.offsetHeight; 
            
            navLinks.classList.add('active');
            mobileMenuOverlay.classList.add('active');
            document.body.style.overflow = 'hidden'; // Prevent scrolling
        }

        function closeMobileMenu() {
            navLinks.classList.remove('active');
            mobileMenuOverlay.classList.remove('active');
            document.body.style.overflow = '';
            
            // Riposizioniamo nell'header dopo l'animazione per non rompere il layout desktop
            setTimeout(() => {
                if (!navLinks.classList.contains('active')) {
                    navbar.insertBefore(mobileMenuOverlay, navActions);
                    navbar.insertBefore(navLinks, navActions);
                }
            }, 400); 
        }

        if(mobileMenuToggle) mobileMenuToggle.addEventListener('click', openMobileMenu);
        if(mobileMenuClose) mobileMenuClose.addEventListener('click', closeMobileMenu);
        if(mobileMenuOverlay) mobileMenuOverlay.addEventListener('click', closeMobileMenu);
    });
</script>
