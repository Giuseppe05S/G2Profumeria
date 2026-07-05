<%--
  Created by IntelliJ IDEA.
  User: Giuseppe
  Date: 11/05/2026
  Time: 21:52
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<link rel="stylesheet" href="${pageContext.request.contextPath}/css/header.css">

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
                    <img class="logo_profumeria" src="${pageContext.request.contextPath}/images/header/logo_profumeria_clear.png" alt="Logo Profumeria">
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
        <h3>Shopping Cart</h3>
        <button class="close-cart" id="closeCartBtn">
            <svg class="m-svg-icon--large" fill="none" stroke="currentColor" stroke-width="2" width="18" viewBox="0 0 24 24">
              <path stroke-linecap="round" stroke-linejoin="round" d="M6 18L18 6M6 6l12 12"></path>
            </svg>
        </button>
    </div>

    <div class="cart-body xo-scrollbar">
        <!-- Free Shipping -->
        <div class="cart-free-shipping">
            <div class="cart-free-shipping-text" id="freeShippingText">Aggiungi &euro; 90,00 per la spedizione GRATUITA</div>
            <div class="cart-free-shipping-progress">
                <div class="progress-fill" id="freeShippingProgress" style="width: 0%;">
                    <div class="progress-star">
                        <svg viewBox="0 0 24 24" fill="white" stroke="black" stroke-width="2"><path d="M12 2l3.09 6.26L22 9.27l-5 4.87 1.18 6.88L12 17.77l-6.18 3.25L7 14.14 2 9.27l6.91-1.01L12 2z"></path></svg>
                    </div>
                </div>
            </div>
        </div>



        

            <!-- Notify Cart -->
        <div id="cart-notify" class="cart-notify-popup">
            <svg class="m-svg-icon--large" width="20" fill="none" stroke="var(--color-brown-red)" viewBox="0 0 24 24">
              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M14.828 14.828a4 4 0 01-5.656 0M9 10h.01M15 10h.01M21 12a9 9 0 11-18 0 9 9 0 0118 0z"></path>
            </svg>
            <span>Prodotto aggiunto al carrello con successo</span>
        </div>          <div id="cart-empty-message" style="display: none; text-align: center; padding: 60px 20px; flex: 1; display: flex; flex-direction: column; align-items: center; justify-content: center;">
            <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 32 32" width="6rem" style="margin-bottom: 25px; color: var(--color-ash-grey);">
  <path fill="currentColor" d="M31.71,15.29c-4.09-4.08-4-4.07-4.28-4.19l-7-3.19a1,1,0,1,0-.82,1.82l5,2.27L16,15.9,7.42,12l5-2.27a1,1,0,0,0-.82-1.82c-4.87,2.21-7.13,3.25-7,3.19-.24.12-.13.05-4.28,4.19a1,1,0,0,0,.3,1.62l11,5a1,1,0,0,0,1.12-.2L15,19.41v10L6,25.36V22a1,1,0,0,0-2,0c0,4.42,0,4.2.18,4.54a.6.6,0,0,0,.3.29c.1.07,0,.05.13.09C16.59,32.36,15.69,32,16,32s-.5.32,11.41-5.09A1,1,0,0,0,28,26V18.46l3.41-1.55A1,1,0,0,0,31.71,15.29ZM11.78,19.8l-9-4.11L5.22,13.2l9.05,4.11ZM26,25.36l-9,4.09v-10C19.46,21.87,19.45,22,20,22c.33,0,.07.07,6-2.63ZM20.22,19.8l-2.49-2.49,9.05-4.11,2.49,2.49Z"></path><path fill="currentColor" d="M15,8.91a3.61,3.61,0,0,1,2-3.16,2,2,0,0,0,1-2.12,2,2,0,1,0-3.86,1,1,1,0,0,1-.6,1.27,1,1,0,0,1-1.28-.61,4,4,0,1,1,5.7,2.17A1.67,1.67,0,0,0,17,8.91,1,1,0,1,1,15,8.91Z"></path><path fill="currentColor" d="M16,13a1,1,0,1,1,1-1A1,1,0,0,1,16,13Z"></path>
</svg>
            <h4 style="font-family: var(--font-primary), 'Philosopher', serif; font-size: 1.6rem; color: #000; margin-bottom: 15px;">Carrello Vuoto</h4>
            <p style="color: #666; margin-bottom: 30px; font-size: 1rem; max-width: 300px; line-height: 1.5;">Puoi sfogliare i nostri prodotti ed effettuare i tuoi acquisti.</p>
            <a href="${pageContext.request.contextPath}/catalogo" class="btn-checkout" style="flex: 0 0 auto; display: inline-block; padding: 15px 30px; font-size: 0.95rem; text-transform: uppercase; letter-spacing: 1px; border-radius: 8px;">Continua lo Shopping</a>
        </div>
        <div class="cart-items" id="cartItemsContainer">

            <!-- Esempio di Prodotto 1 -->
            <div class="cart-mini-item">
                <a href="#" class="cart-mini-item-image">
                    <img src="${pageContext.request.contextPath}/images/profumo-base.jpg" alt="Dream Essence" />
                </a>
                <div class="cart-mini-item-content">
                    <div class="cart-mini-item-header">
                        <a href="#" class="cart-mini-item-title">Dream Essence</a>
                        <div class="cart-mini-item-price">&euro; 70,00</div>
                    </div>
                    <div class="cart-mini-item-actions">
                        <div class="cart-quantity-wrapper">
                            <button class="cart-quantity-btn cart-quantity-minus">
                                <svg fill="none" viewBox="0 0 10 2" width="10"><path fill-rule="evenodd" clip-rule="evenodd" d="M.5 1C.5.7.7.5 1 .5h8a.5.5 0 110 1H1A.5.5 0 01.5 1z" fill="currentColor"></path></svg>
                            </button>
                            <input class="cart-quantity-number" type="number" value="1" min="1" readonly>
                            <button class="cart-quantity-btn cart-quantity-plus">
                                <svg fill="none" viewBox="0 0 10 10" width="10"><path fill-rule="evenodd" clip-rule="evenodd" d="M1 4.51a.5.5 0 000 1h3.5l.01 3.5a.5.5 0 001-.01V5.5l3.5-.01a.5.5 0 00-.01-1H5.5L5.49.99a.5.5 0 00-1 .01v3.5l-3.5.01H1z" fill="currentColor"></path></svg>
                            </button>
                        </div>
                        <div class="cart-mini-item-remove-wrapper">
                            <button class="cart-mini-item-remove">Remove</button>
                        </div>
                    </div>
                </div>
            </div>
            
            <!-- Esempio di Prodotto 2 -->
            <div class="cart-mini-item">
                <a href="#" class="cart-mini-item-image">
                    <img src="${pageContext.request.contextPath}/images/profumo-base.jpg" alt="Pure Essence" />
                </a>
                <div class="cart-mini-item-content">
                    <div class="cart-mini-item-header">
                        <a href="#" class="cart-mini-item-title">Pure Essence</a>
                        <div class="cart-mini-item-price">&euro; 70,00</div>
                    </div>
                    <div class="cart-mini-item-actions">
                        <div class="cart-quantity-wrapper">
                            <button class="cart-quantity-btn cart-quantity-minus">
                                <svg fill="none" viewBox="0 0 10 2" width="10"><path fill-rule="evenodd" clip-rule="evenodd" d="M.5 1C.5.7.7.5 1 .5h8a.5.5 0 110 1H1A.5.5 0 01.5 1z" fill="currentColor"></path></svg>
                            </button>
                            <input class="cart-quantity-number" type="number" value="1" min="1" readonly>
                            <button class="cart-quantity-btn cart-quantity-plus">
                                <svg fill="none" viewBox="0 0 10 10" width="10"><path fill-rule="evenodd" clip-rule="evenodd" d="M1 4.51a.5.5 0 000 1h3.5l.01 3.5a.5.5 0 001-.01V5.5l3.5-.01a.5.5 0 00-.01-1H5.5L5.49.99a.5.5 0 00-1 .01v3.5l-3.5.01H1z" fill="currentColor"></path></svg>
                            </button>
                        </div>
                        <div class="cart-mini-item-remove-wrapper">
                            <button class="cart-mini-item-remove">Remove</button>
                        </div>
                    </div>
                </div>
            </div>
        </div>
        
        <div class="cart-header-separator"></div>
        
        <div class="cart-recommendations js-carousel-wrapper">
            <div class="cart-recommendations-header">
                <h5 class="title-collection-cart">Potrebbe piacerti anche</h5>
                <div class="cart-carousel-arrows">
                    <button class="cart-carousel-btn carousel-prev">
                        <svg viewBox="0 0 24 24" width="14" fill="none" stroke="currentColor" stroke-width="2"><path d="M15 18l-6-6 6-6"></path></svg>
                    </button>
                    <button class="cart-carousel-btn carousel-next">
                        <svg viewBox="0 0 24 24" width="14" fill="none" stroke="currentColor" stroke-width="2"><path d="M9 18l6-6-6-6"></path></svg>
                    </button>
                </div>
            </div>
            
            <div class="cart-carousel-wrapper">
                <div class="cart-carousel-track carousel-track">
                    <div class="collection-product-footer">
                        <a href="#"><img src="${pageContext.request.contextPath}/images/profumo-base.jpg" alt="Silky Aroma" /></a>
                        <div class="collection-product-footer__content">
                            <h2 class="collection-product-footer__name-product"><a href="#">Silky Aroma</a></h2>
                            <div style="font-size: 0.75rem; color: #888; margin-bottom: 2px;">Eau de Parfum &middot; 50ml</div>
                            <div class="cart-carousel-price">
                                <span class="cart-carousel-price-item">&euro; 60,00</span>
                                <span class="cart-carousel-price-item-del">&euro; 70,00</span>
                            </div>
                            <button class="cart-carousel-add-btn">+ Aggiungi al Carrello</button>
                        </div>
                    </div>
                    <div class="collection-product-footer">
                        <a href="#"><img src="${pageContext.request.contextPath}/images/profumo-base.jpg" alt="Dream Essence" /></a>
                        <div class="collection-product-footer__content">
                            <h2 class="collection-product-footer__name-product"><a href="#">Dream Essence</a></h2>
                            <div style="font-size: 0.75rem; color: #888; margin-bottom: 2px;">Eau de Parfum &middot; 50ml</div>
                            <div class="cart-carousel-price">
                                <span class="cart-carousel-price-item">&euro; 70,00</span>
                            </div>
                            <button class="cart-carousel-add-btn">+ Aggiungi al Carrello</button>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
    


    <div class="cart-footer">
        <div class="cart-order-note">
            <svg viewBox="0 0 24 24" width="18" fill="none" stroke="currentColor" stroke-width="1.5"><rect x="3" y="4" width="18" height="18" rx="2" ry="2"></rect><line x1="16" y1="2" x2="16" y2="6"></line><line x1="8" y1="2" x2="8" y2="6"></line><line x1="3" y1="10" x2="21" y2="10"></line></svg>
            <span>Aggiungi una nota all'ordine</span>
        </div>
        
        <div class="cart-total-section">
            <div class="cart-total">
                <span class="total-label">Totale</span>
                <span class="total-price" id="cartTotaleDisplay">&euro; 140,00</span>
            </div>
            <div class="cart-taxes-note">
                Tasse e <span style="color: var(--color-brown-red, #a52a2a);">spedizione</span> calcolati al checkout
            </div>
        </div>
        
        <div class="cart-buttons">
            <a href="#" class="btn-checkout">Procedi all'Ordine</a>
            <a href="${pageContext.request.contextPath}/carrello" class="btn-view-cart">Visualizza Carrello</a>
        </div>
    
    </div> <!-- end cart-footer -->
    
    <!-- Order Note Drawer -->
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
</div> <!-- end sideCart -->

<div class="side-cart" id="sideWishlist">
    <div class="cart-header">
        <h3>La tua Wishlist</h3>
        <button class="close-cart" id="closeWishlistBtn">
            <svg viewBox="0 0 24 24" width="24" height="24" fill="none" stroke="currentColor" stroke-width="2"><line x1="18" y1="6" x2="6" y2="18"></line><line x1="6" y1="6" x2="18" y2="18"></line></svg>
        </button>
    </div>

    <div class="cart-items" id="wishlistItemsContainer">
        <!-- Il js inietta qui dentro i preferiti -->
        <p style="padding: 20px; text-align: center; color: #888;">La tua wishlist &egrave; vuota.</p>
    </div>
</div>

<script src="${pageContext.request.contextPath}/js/shop-interactions.js" defer></script>






















