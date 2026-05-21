<%--
  Created by IntelliJ IDEA.
  User: Giuseppe
  Date: 11/05/2026
  Time: 21:52
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<svg xmlns="http://www.w3.org/2000/svg" style="display: none;">
    <symbol id="icon-cart" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.5">
        <path stroke-linecap="round" stroke-linejoin="round" d="M2.25 3h1.386c.51 0 .955.343 1.087.835l.383 1.437M7.5 14.25a3 3 0 0 0-3 3h15.75m-12.75-3h11.218c1.121-2.3 2.1-4.684 2.924-7.138a60.114 60.114 0 0 0-16.536-1.84M7.5 14.25 5.106 5.272M6 20.25a.75.75 0 1 1-1.5 0 .75.75 0 0 1 1.5 0Zm12.75 0a.75.75 0 1 1-1.5 0 .75.75 0 0 1 1.5 0Z" />
    </symbol>

    <symbol id="icon-heart" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.5">
        <path stroke-linecap="round" stroke-linejoin="round" d="M21 8.25c0-2.485-2.099-4.5-4.688-4.5-1.935 0-3.597 1.126-4.312 2.733-.715-1.607-2.377-2.733-4.313-2.733C5.1 3.75 3 5.765 3 8.25c0 7.22 9 12 9 12s9-4.78 9-12Z" />
    </symbol>

    <symbol id="icon-user" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.5">
        <path stroke-linecap="round" stroke-linejoin="round" d="M15.75 6a3.75 3.75 0 1 1-7.5 0 3.75 3.75 0 0 1 7.5 0ZM4.501 20.118a7.5 7.5 0 0 1 14.998 0A17.933 17.933 0 0 1 12 21.75c-2.676 0-5.216-.584-7.499-1.632Z" />
    </symbol>
</svg>

<main id="page">
    <header>
        <div class="top-header">
            <div class="header_logo" id="header_logo">
                <a href="${pageContext.request.contextPath}/" title="Profumeria G2">
                    <div class="logo">
                        <img class="logo_profumeria" src="${pageContext.request.contextPath}/images/header/logo_profumeria.png" alt="Logo Profumeria">
                    </div>
                    <span>Profumeria artistica dal 1978</span>
                </a>
            </div>
            <form action="${pageContext.request.contextPath}/ricerca" method="GET" class="search-container">
                <svg class="search-icon" xmlns="http://www.w3.org/2000/svg" width="22" height="22" viewBox="0 0 30 30">
                    <path d="M13 3C7.489 3 3 7.489 3 13s4.489 10 10 10a9.95 9.95 0 0 0 6.322-2.264l5.971 5.971a1 1 0 1 0 1.414-1.414l-5.97-5.97A9.95 9.95 0 0 0 23 13c0-5.511-4.489-10-10-10m0 2c4.43 0 8 3.57 8 8s-3.57 8-8 8-8-3.57-8-8 3.57-8 8-8"/>
                </svg>

                <input type="text" name="q" placeholder="Cerca una fragranza..." class="search-input" required>

                <button type="submit" class="search-btn">Cerca</button>
            </form>
        </div>

        <nav class="navbar">
            <div class="nav-links" id="nav-links">
                <ul class="category">
                    <li class="links"><a href="#">Novità</a></li>
                    <li class="links"><a href="#">Best Seller</a></li>
                    <li class="links"><a href="${pageContext.request.contextPath}/catalogo">Profumi</a></li>
                    <li class="links"><a href="#">Linea Corpo</a></li>
                    <li class="links"><a href="#">Cofanetti</a></li>
                </ul>
            </div>

            <div class="nav-actions">
                <a href="#" aria-label="Wishlist">
                    <svg class="navbar-icon"><use href="#icon-heart"></use></svg>
                </a>
                <a href="${pageContext.request.contextPath}/login" aria-label="Profilo">
                    <svg class="navbar-icon"><use href="#icon-user"></use></svg>
                </a>
                <a href="#" id="cartIconBtn" aria-label="Carrello">
                    <svg class="navbar-icon"><use href="#icon-cart"></use></svg>
                </a>
            </div>
        </nav>
    </header>
</main>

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
            <a href="${pageContext.request.contextPath}/view/carrello.jsp" class="btn-view-cart">Vedi Carrello completo</a>
            <a href="#" class="btn-checkout">Checkout</a>
        </div>
    </div>
</div>

<script>
    document.addEventListener('DOMContentLoaded', function() {
        const cartBtn = document.getElementById('cartIconBtn');
        const sideCart = document.getElementById('sideCart');
        const cartOverlay = document.getElementById('cartOverlay');
        const closeBtn = document.getElementById('closeCartBtn');

        function openCart(e) {
            e.preventDefault();
            sideCart.classList.add('open');
            cartOverlay.classList.add('active');
            document.body.style.overflow = 'hidden';
        }

        function closeCart() {
            sideCart.classList.remove('open');
            cartOverlay.classList.remove('active');
            document.body.style.overflow = '';
        }

        if (cartBtn) cartBtn.addEventListener('click', openCart);
        if (closeBtn) closeBtn.addEventListener('click', closeCart);
        if (cartOverlay) cartOverlay.addEventListener('click', closeCart);
    });
</script>