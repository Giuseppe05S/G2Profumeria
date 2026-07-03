<%--
  Created by IntelliJ IDEA.
  User: Giuseppe
  Date: 11/05/2026
  Time: 21:52
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<link rel="stylesheet" href="${pageContext.request.contextPath}/css/header.css?v=1783024345">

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
                    <img class="logo_profumeria" src="${pageContext.request.contextPath}/images/header/logo_profumeria.png" alt="Logo Profumeria">
                </div>
            </a>
        </div>
        
        <form action="${pageContext.request.contextPath}/ricerca" method="GET" class="search-container overlay-search-container">
            <svg class="search-icon-svg" xmlns="http://www.w3.org/2000/svg" width="22" height="22" viewBox="0 0 30 30">
                <path d="M13 3C7.489 3 3 7.489 3 13s4.489 10 10 10a9.95 9.95 0 0 0 6.322-2.264l5.971 5.971a1 1 0 1 0 1.414-1.414l-5.97-5.97A9.95 9.95 0 0 0 23 13c0-5.511-4.489-10-10-10m0 2c4.43 0 8 3.57 8 8s-3.57 8-8 8-8-3.57-8-8 3.57-8 8-8"/>
            </svg>
            <input type="text" name="q" placeholder="Cerca una fragranza..." class="search-input" id="overlaySearchInput" required>
            <button type="submit" class="search-btn">Cerca</button>
        </form>

        <div class="nav-actions overlay-actions">
            <a href="#" id="overlayWishlistBtn" aria-label="Wishlist" class="nav-icon-container">
                <svg class="navbar-icon"><use href="#icon-heart"></use></svg>
                <span class="wishlist-dot" id="overlayWishlistDot"></span>
            </a>
            <a href="${pageContext.request.contextPath}/login" aria-label="Profilo">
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
            <button id="cartNotificationRemove" class="cart-notification-remove" title="Rimuovi">&times;</button>
            <div class="cart-notification-img-container">
                <img id="cartNotificationImg" src="" alt="Prodotto Aggiunto">
            </div>
            <button id="cartNotificationOpen" class="cart-notification-link">VISUALIZZA CARRELLO</button>
        </div>

        <div class="header_logo main-nav-logo">
            <a href="${pageContext.request.contextPath}/" title="Profumeria G2">
                <div class="logo">
                    <img class="logo_profumeria" src="${pageContext.request.contextPath}/images/header/logo_profumeria.png" alt="Logo Profumeria">
                </div>
            </a>
        </div>

        <div class="nav-links" id="nav-links">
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
            <a href="${pageContext.request.contextPath}/login" aria-label="Profilo">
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
        <h3>Il tuo carrello</h3>
        <button class="close-cart" id="closeCartBtn">&times;</button>
    </div>

    <div class="cart-items">
        <div class="cart-item">
            <img src="${pageContext.request.contextPath}/images/profumo-base.jpg" alt="Profumo" class="cart-item-img">
            <div class="cart-item-details">
                <h4>Eternal Vanille</h4>
                <p class="cart-item-format">50 ML</p>
                <div class="cart-item-price-qty">
                    <span class="price">€ 150,00</span>
                    <span class="qty">Qtà: 1</span>
                </div>
            </div>
            <button class="remove-item" title="Rimuovi">&times;</button>
        </div>
    </div>

    <div class="cart-footer">
        <div class="cart-total">
            <span>Subtotale:</span>
            <span class="total-price">€ 150,00</span>
        </div>
        <p class="shipping-note">Spedizione calcolata al checkout.</p>
        <div class="cart-buttons">
            <a href="${pageContext.request.contextPath}/carrello" class="btn-view-cart">Vedi Carrello completo</a>
            <a href="#" class="btn-checkout">Checkout</a>
        </div>
    </div>
</div>

<div class="side-cart" id="sideWishlist">
    <div class="cart-header">
        <h3>La tua Wishlist</h3>
        <button class="close-cart" id="closeWishlistBtn">&times;</button>
    </div>

    <div class="cart-items" id="wishlistItemsContainer">
        <!-- Il js inietta qui dentro i preferiti -->
        <p style="padding: 20px; text-align: center; color: #888;">La tua wishlist è vuota.</p>
    </div>
</div>

<script src="${pageContext.request.contextPath}/js/shop-interactions.js?v=1783024345" defer></script>




