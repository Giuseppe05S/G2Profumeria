<%--
  Created by IntelliJ IDEA.
  User: Giuseppe
  Date: 22/05/2026
  Time: 14:37
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
  <head>
      <title>Profumeria G² - Carrello</title>
      <meta charset="UTF-8">
      <meta name="viewport" content="width=device-width, initial-scale=1.0">
      <link rel="stylesheet" href="${pageContext.request.contextPath}/css/global.css">
    <link rel="stylesheet" href="/css/footer.css">
      <link rel="stylesheet" href="${pageContext.request.contextPath}/css/cart.css">
      <link rel="stylesheet" href="${pageContext.request.contextPath}/css/responsive.css">
      <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
</head>
  <body>

  <jsp:include page="/include/header.jsp" />

  <main class="cart-page-main">

      <div class="cart-page-header">
          <h1>Il tuo Carrello</h1>
          <a href="${pageContext.request.contextPath}/catalogo" class="continue-shopping">Continua lo shopping</a>
      </div>

      <div class="cart-layout">

          <div class="cart-items-list">

              <div class="cart-table-header">
                  <span class="col-product" style="display:flex; align-items:center;"><input type="checkbox" class="cart-select-all" checked style="margin-right: 15px; transform: scale(1.2); cursor: pointer; accent-color: var(--color-onyx);">Prodotto</span>
                  <span class="col-price">Prezzo</span>
                  <span class="col-qty">QuantitÃ </span>
                  <span class="col-total">Totale</span>
              </div>

              <div class="cart-product-row">
                  <div class="cart-col-product" style="align-items: center;">
                      <input type="checkbox" class="cart-item-select" checked style="margin-right: 15px; transform: scale(1.2); cursor: pointer; accent-color: var(--color-onyx);">
                      <img src="${pageContext.request.contextPath}/images/profumo-base.jpg" alt="Eternal Vanille" class="cart-product-img">
                      <div class="cart-product-info">
                          <h3>Eternal Vanille</h3>
                          <p class="brand">Brand Lusso</p>
                          <p class="format">Edp - 50 ML</p>
                          <button class="btn-remove-text">Rimuovi</button>
                      </div>
                  </div>

                  <div class="cart-col-price">
                      <span class="mobile-label">Prezzo:</span>
                      â‚¬ 150,00
                  </div>

                  <div class="cart-col-qty">
                      <span class="mobile-label">QtÃ :</span>
                      <input type="number" value="1" min="1" max="10" class="cart-qty-input">
                  </div>

                  <div class="cart-col-total">
                      <span class="mobile-label">Totale:</span>
                      â‚¬ 150,00
                  </div>
              </div>

              <div class="cart-product-row">
                  <div class="cart-col-product" style="align-items: center;">
                      <input type="checkbox" class="cart-item-select" checked style="margin-right: 15px; transform: scale(1.2); cursor: pointer; accent-color: var(--color-onyx);">
                      <img src="${pageContext.request.contextPath}/images/profumo-note.jpg" alt="Amouage Purpose" class="cart-product-img">
                      <div class="cart-product-info">
                          <h3>Amouage Purpose</h3>
                          <p class="brand">Amouage</p>
                          <p class="format">Edp - 100 ML</p>
                          <button class="btn-remove-text">Rimuovi</button>
                      </div>
                  </div>
                  <div class="cart-col-price"><span class="mobile-label">Prezzo:</span>â‚¬ 280,00</div>
                  <div class="cart-col-qty"><span class="mobile-label">QtÃ :</span><input type="number" value="1" min="1" max="10" class="cart-qty-input"></div>
                  <div class="cart-col-total"><span class="mobile-label">Totale:</span>â‚¬ 280,00</div>
              </div>

          </div>

          <div class="cart-summary-box">
              <h2>Riepilogo Ordine</h2>

              <div class="summary-line">
                  <span id="cart-selected-count">Subtotale (2 articoli)</span>
                  <span id="cart-subtotal">â‚¬ 430,00</span>
              </div>

              <div class="summary-line">
                  <span>Spedizione</span>
                  <span>Gratuita</span>
              </div>

              <div class="summary-total">
                  <span>Totale</span>
                  <span id="cart-total">â‚¬ 430,00</span>
              </div>

              <p class="tax-note">Tasse incluse. I codici sconto possono essere inseriti al momento del checkout.</p>

              <button class="btn-checkout-large">Procedi al Checkout</button>

              <div class="secure-checkout">
                  <svg viewBox="0 0 24 24" width="16" height="16" fill="none" stroke="currentColor" stroke-width="2"><rect x="3" y="11" width="18" height="11" rx="2" ry="2"></rect><path d="M7 11V7a5 5 0 0 1 10 0v4"></path></svg>
                  Pagamento Sicuro
              </div>
          </div>

      </div>
  </main>

  <jsp:include page="/include/footer.jsp" />

  
  <script src="${pageContext.request.contextPath}/js/cart.js"></script>
</body>
</html>
