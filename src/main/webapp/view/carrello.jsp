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
      <title>Profumeria G2 - Carrello</title>
      <meta charset="UTF-8">
      <meta name="viewport" content="width=device-width, initial-scale=1.0">
      <link rel="stylesheet" href="${pageContext.request.contextPath}/css/home-theme.css">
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
                  <span class="col-product">Prodotto</span>
                  <span class="col-price">Prezzo</span>
                  <span class="col-qty">Quantità</span>
                  <span class="col-total">Totale</span>
              </div>

              <div class="cart-product-row">
                  <div class="cart-col-product">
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
                      € 150,00
                  </div>

                  <div class="cart-col-qty">
                      <span class="mobile-label">Qtà:</span>
                      <input type="number" value="1" min="1" max="10" class="cart-qty-input">
                  </div>

                  <div class="cart-col-total">
                      <span class="mobile-label">Totale:</span>
                      € 150,00
                  </div>
              </div>

              <div class="cart-product-row">
                  <div class="cart-col-product">
                      <img src="${pageContext.request.contextPath}/images/profumo-note.jpg" alt="Amouage Purpose" class="cart-product-img">
                      <div class="cart-product-info">
                          <h3>Amouage Purpose</h3>
                          <p class="brand">Amouage</p>
                          <p class="format">Edp - 100 ML</p>
                          <button class="btn-remove-text">Rimuovi</button>
                      </div>
                  </div>
                  <div class="cart-col-price"><span class="mobile-label">Prezzo:</span>€ 280,00</div>
                  <div class="cart-col-qty"><span class="mobile-label">Qtà:</span><input type="number" value="1" min="1" max="10" class="cart-qty-input"></div>
                  <div class="cart-col-total"><span class="mobile-label">Totale:</span>€ 280,00</div>
              </div>

          </div>

          <div class="cart-summary-box">
              <h2>Riepilogo Ordine</h2>

              <div class="summary-line">
                  <span>Subtotale (2 articoli)</span>
                  <span>€ 430,00</span>
              </div>

              <div class="summary-line">
                  <span>Spedizione</span>
                  <span>Gratuita</span>
              </div>

              <div class="summary-total">
                  <span>Totale</span>
                  <span>€ 430,00</span>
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

  </body>
</html>
