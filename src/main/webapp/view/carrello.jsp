<%--
  Created by IntelliJ IDEA.
  User: Giuseppe
  Date: 22/05/2026
  Time: 14:37
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<%@ taglib uri="jakarta.tags.fmt" prefix="fmt" %>
<%@ taglib uri="jakarta.tags.functions" prefix="fn" %>
<!DOCTYPE html>
<html>
  <head>
      <title>Profumeria G² - Carrello</title>
      <meta charset="UTF-8">
      <meta name="viewport" content="width=device-width, initial-scale=1.0">
      <link rel="stylesheet" href="${pageContext.request.contextPath}/css/global.css">
      <link rel="stylesheet" href="${pageContext.request.contextPath}/css/footer.css">
      <link rel="stylesheet" href="${pageContext.request.contextPath}/css/cart.css?v=fix21">
      <link rel="stylesheet" href="${pageContext.request.contextPath}/css/responsive.css">
      <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
      <style>
          /* Nasconde il numeretto del carrello nella navbar quando si è già sulla pagina carrello */
          #cartBadgeCount, #overlayCartBadgeCount {
              display: none !important;
          }
      </style>
</head>  <body>
  <jsp:include page="/include/header.jsp" />

  <main class="cart-page-main">

      <c:if test="${not empty carrello and not empty carrello.voci}">
          <div class="cart-page-header">
              <h1>Il tuo Carrello</h1>
              <a href="${pageContext.request.contextPath}/catalogo" class="cart-continue-link">&#8592; Continua lo shopping</a>
          </div>
      </c:if>

      <div class="cart-layout">
          <c:choose>
              <c:when test="${empty carrello or empty carrello.voci}">
                  <div class="cart-empty-state" style="text-align: center; padding: 80px 20px; display: flex; flex-direction: column; align-items: center; justify-content: center; width: 100%; grid-column: 1 / -1;">
                      <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 32 32" width="6rem" style="margin-bottom: 25px; color: var(--color-ash-grey);">
                          <path fill="currentColor" d="M31.71,15.29c-4.09-4.08-4-4.07-4.28-4.19l-7-3.19a1,1,0,1,0-.82,1.82l5,2.27L16,15.9,7.42,12l5-2.27a1,1,0,0,0-.82-1.82c-4.87,2.21-7.13,3.25-7,3.19-.24.12-.13.05-4.28,4.19a1,1,0,0,0,.3,1.62l11,5a1,1,0,0,0,1.12-.2L15,19.41v10L6,25.36V22a1,1,0,0,0-2,0c0,4.42,0,4.2.18,4.54a.6.6,0,0,0,.3.29c.1.07,0,.05.13.09C16.59,32.36,15.69,32,16,32s-.5.32,11.41-5.09A1,1,0,0,0,28,26V18.46l3.41-1.55A1,1,0,0,0,31.71,15.29ZM11.78,19.8l-9-4.11L5.22,13.2l9.05,4.11ZM26,25.36l-9,4.09v-10C19.46,21.87,19.45,22,20,22c.33,0,.07.07,6-2.63ZM20.22,19.8l-2.49-2.49,9.05-4.11,2.49,2.49Z"></path>
                          <path fill="currentColor" d="M15,8.91a3.61,3.61,0,0,1,2-3.16,2,2,0,0,0,1-2.12,2,2,0,1,0-3.86,1,1,1,0,0,1-.6,1.27,1,1,0,0,1-1.28-.61,4,4,0,1,1,5.7,2.17A1.67,1.67,0,0,0,17,8.91,1,1,0,1,1,15,8.91Z"></path>
                          <path fill="currentColor" d="M16,13a1,1,0,1,1,1-1A1,1,0,0,1,16,13Z"></path>
                      </svg>
                      <h3 style="font-family: var(--font-primary), 'Philosopher', serif; font-size: 2rem; color: #000; margin-bottom: 15px;">Carrello Vuoto</h3>
                      <p style="color: #666; margin-bottom: 30px; font-size: 1.1rem; max-width: 400px; line-height: 1.5;">Puoi sfogliare i nostri prodotti ed effettuare i tuoi acquisti.</p>
                      <a href="${pageContext.request.contextPath}/catalogo" class="btn-continue" style="display: inline-block; padding: 15px 40px; font-size: 1rem; text-transform: uppercase; letter-spacing: 1px; border-radius: 8px; background: var(--color-brown-red); color: #fff; text-decoration: none; font-weight: 500; transition: background 0.3s ease;">Continua lo Shopping</a>
                  </div>
              </c:when>
              <c:otherwise>
                  <div class="cart-items-list">
                      <div class="cart-table-header">
                          <span class="col-product" style="display:flex; align-items:center;"><input type="checkbox" class="cart-select-all" checked style="margin-right: 15px; transform: scale(1.2); cursor: pointer; accent-color: var(--color-onyx);">Prodotto</span>
                          <span class="col-price">Prezzo</span>
                          <span class="col-qty">Quantit&agrave; </span>
                          <span class="col-total">Totale</span>
                      </div>

                      <c:forEach var="voce" items="${carrello.voci}">
                          <div class="cart-product-row" data-price="${voce.prezzo}">
                              <div class="cart-col-product" style="align-items: center;">
                                  <input type="checkbox" class="cart-item-select" checked style="margin-right: 15px; transform: scale(1.2); cursor: pointer; accent-color: var(--color-onyx);" onchange="recalculateCartTotal()">
                                  <c:set var="imgUrl" value="${pageContext.request.contextPath}/images/profumo-base.jpg" />
                                  <c:if test="${not empty voce.immagine}">
                                      <c:choose>
                                          <c:when test="${fn:startsWith(voce.immagine, 'http')}">
                                              <c:set var="imgUrl" value="${voce.immagine}" />
                                          </c:when>
                                          <c:when test="${fn:startsWith(voce.immagine, pageContext.request.contextPath)}">
                                              <c:set var="imgUrl" value="${voce.immagine}" />
                                          </c:when>
                                          <c:when test="${fn:startsWith(voce.immagine, '/')}">
                                              <c:set var="imgUrl" value="${pageContext.request.contextPath}${voce.immagine}" />
                                          </c:when>
                                          <c:otherwise>
                                              <c:set var="imgUrl" value="${pageContext.request.contextPath}/${voce.immagine}" />
                                          </c:otherwise>
                                      </c:choose>
                                  </c:if>
                                    <div class="cart-product-img-wrapper">
                                        <img src="${imgUrl}" alt="${voce.nomeProfumo}" class="cart-product-img">
                                    </div>
                                  <div class="cart-product-info">
                                      <h3>${voce.nomeProfumo}</h3>
                                      <c:if test="${not empty voce.concentrazione}">
                                          <div style="font-size: 0.85rem; color: #888; margin-top: 5px;">${voce.concentrazione}</div>
                                      </c:if>
                                      <div style="font-size: 0.85rem; color: #888; margin-top: 3px;">${voce.nomeFormato}</div>
                                      <button class="btn-remove-text" data-idformato="${voce.idFormato}" onclick="removeItemFullCart(${voce.idFormato})">Rimuovi</button>
                                  </div>
                              </div>
            
                              <div class="cart-col-price">
                                  <span class="mobile-label">Prezzo:</span>
                                  <c:set var="isDiscounted" value="${not empty voce.prezzoOriginale and voce.prezzoOriginale > voce.prezzo}" />
                                  <c:choose>
                                      <c:when test="${isDiscounted}">
                                          <div style="display: flex; align-items: center; gap: 6px; margin-bottom: 2px;">
                                              <span style="color: #999; text-decoration: line-through; font-size: 0.9rem;">
                                                  &euro; <fmt:formatNumber value="${voce.prezzoOriginale}" pattern="#,##0.00" />
                                              </span>
                                              <c:set var="scontoPerc" value="${(1 - (voce.prezzo / voce.prezzoOriginale)) * 100}" />
                                              <span style="background: var(--color-brown-red, #a52a2a); color: #fff; padding: 2px 5px; border-radius: 4px; font-size: 0.75rem; font-weight: bold;">
                                                  -<fmt:formatNumber value="${scontoPerc}" maxFractionDigits="0" />%
                                              </span>
                                          </div>
                                          <div style="font-weight: 600; color: var(--color-brown-red, #a52a2a); font-size: 1.15rem;">
                                              &euro; <fmt:formatNumber value="${voce.prezzo}" pattern="#,##0.00" />
                                          </div>
                                      </c:when>
                                      <c:otherwise>
                                          <div>&euro; <fmt:formatNumber value="${voce.prezzo}" pattern="#,##0.00" /></div>
                                      </c:otherwise>
                                  </c:choose>
                              </div>
            
                              <div class="cart-col-qty">
                                    <span class="mobile-label">Qt&agrave;:</span>
                                    <c:set var="stockDisponibile" value="${voce.stock != null ? voce.stock : 99}" />
                                    <c:set var="isMaxReached" value="${voce.quantita >= stockDisponibile}" />
                                    <div class="main-cart-quantity-wrapper">
                                        <button onclick="updateItemFullCart(${voce.idFormato}, ${voce.quantita - 1})" ${voce.quantita <= 1 ? 'disabled style="opacity: 0.5; cursor: not-allowed;"' : ''}>
                                            <svg fill="none" viewBox="0 0 10 2" width="10"><path fill-rule="evenodd" clip-rule="evenodd" d="M.5 1C.5.7.7.5 1 .5h8a.5.5 0 110 1H1A.5.5 0 01.5 1z" fill="currentColor"></path></svg>
                                        </button>
                                        <input type="number" value="${voce.quantita}" min="1" max="${stockDisponibile}" readonly>
                                        <button onclick="updateItemFullCart(${voce.idFormato}, ${voce.quantita + 1})" ${isMaxReached ? 'disabled style="opacity: 0.5; cursor: not-allowed;" title="Quantit&agrave; massima raggiunta"' : ''}>
                                            <svg fill="none" viewBox="0 0 10 10" width="10"><path fill-rule="evenodd" clip-rule="evenodd" d="M1 4.51a.5.5 0 000 1h3.5l.01 3.5a.5.5 0 001-.01V5.5l3.5-.01a.5.5 0 00-.01-1H5.5L5.49.99a.5.5 0 00-1 .01v3.5l-3.5.01H1z" fill="currentColor"></path></svg>
                                        </button>
                                    </div>
                                </div>
            
                              <div class="cart-col-total">
                                  <span class="mobile-label">Totale:</span>
                                  &euro; <fmt:formatNumber value="${voce.prezzo * voce.quantita}" pattern="#,##0.00" />
                              </div>
                          </div>
                      </c:forEach>
                  </div>
                  <div class="cart-summary-box">
                        <div class="cart-order-notes">
                            <label for="order-notes">Istruzioni speciali per l'ordine</label>
                            <textarea id="order-notes" rows="4" placeholder="" onchange="fetch(window.contextPath + '/cart-ajax', {method: 'POST', headers: {'Content-Type': 'application/x-www-form-urlencoded'}, body: new URLSearchParams({action: 'saveNote', note: this.value})})"><c:out value="${sessionScope.cart_notes}"/></textarea>
                        </div>
          
                        <div class="summary-total">
                            <span id="cart-selected-count">Totale <span style="font-size: 0.95rem; font-weight: normal; color: #666;">(${totalQty != null ? totalQty : 0} articoli)</span></span>
                            <span id="cart-total" style="white-space: nowrap;">&euro; <fmt:formatNumber value="${totalPrice != null ? totalPrice : 0}" pattern="#,##0.00" /></span>
                        </div>
          
                        <p class="tax-note">Tasse e <span style="color: var(--color-brown-red);">spedizione</span> calcolate al checkout.</p>
          
                        <button class="btn-checkout-large" id="btnProcediCheckout">PROCEDI AL CHECKOUT</button>
          
                        <div class="secure-checkout">
                            <svg viewBox="0 0 24 24" width="16" height="16" fill="none" stroke="currentColor" stroke-width="2"><rect x="3" y="11" width="18" height="11" rx="2" ry="2"></rect><path d="M7 11V7a5 5 0 0 1 10 0v4"></path></svg>
                            Pagamento Sicuro
                        </div>
                        
                        <div class="payment-icons">
                            <img src="${pageContext.request.contextPath}/images/payments/visa.svg" alt="Visa" title="Visa" class="payment-img">
                            <img src="${pageContext.request.contextPath}/images/payments/mastercard.svg" alt="Mastercard" title="Mastercard" class="payment-img">
                            <img src="${pageContext.request.contextPath}/images/payments/amex.svg" alt="American Express" title="American Express" class="payment-img">
                            <img src="${pageContext.request.contextPath}/images/payments/discover.svg" alt="Discover" title="Discover" class="payment-img">
                            <img src="${pageContext.request.contextPath}/images/payments/maestro.svg" alt="Maestro" title="Maestro" class="payment-img payment-img-boxed">
                            <img src="${pageContext.request.contextPath}/images/payments/paypal.svg" alt="PayPal" title="PayPal" class="payment-img">
                            <img src="${pageContext.request.contextPath}/images/payments/klarna.svg" alt="Klarna" title="Klarna" class="payment-img payment-img-boxed">
                            <img src="${pageContext.request.contextPath}/images/payments/applepay.svg" alt="Apple Pay" title="Apple Pay" class="payment-img payment-img-boxed">
                            <img src="${pageContext.request.contextPath}/images/payments/googlepay.svg" alt="Google Pay" title="Google Pay" class="payment-img payment-img-boxed">
                        </div>
                    </div>
              </c:otherwise>
          </c:choose>
      </div>
  </main>

  <jsp:include page="/include/footer.jsp" />

  <script>
    function initCartEvents() {
        const selectAllCheckbox = document.querySelector('.cart-select-all');
        if (selectAllCheckbox) {
            selectAllCheckbox.addEventListener('change', function() {
                const isChecked = this.checked;
                document.querySelectorAll('.cart-item-select').forEach(cb => {
                    cb.checked = isChecked;
                });
                recalculateCartTotal();
            });
        }
        
        const btnCheckout = document.getElementById('btnProcediCheckout');
        if (btnCheckout) {
            btnCheckout.addEventListener('click', function(e) {
                e.preventDefault();
                
                if (window.isUserLoggedIn === false) {
                    if (window.CustomModal) {
                        window.CustomModal.show({
                            title: 'Accesso Richiesto',
                            html: '<p style="color: var(--color-brown-red); font-weight: bold; margin-bottom: 10px;">Devi accedere per procedere al checkout.</p><p style="color: #666; font-size: 0.9rem; margin-bottom: 25px;">Accedi al tuo account oppure registrati per completare l\'ordine sul nostro sito.</p>',
                            icon: 'warning',
                            confirmButtonText: 'Accedi / Registrati',
                            showCancelButton: true,
                            cancelButtonText: 'Annulla'
                        }).then(result => {
                            if (result.isConfirmed) {
                                window.location.href = window.contextPath + "/login";
                            }
                        });
                    } else {
                        window.location.href = window.contextPath + "/login";
                    }
                    return;
                }
                
                let selectedItems = [];
                document.querySelectorAll('.cart-product-row').forEach(row => {
                    const checkbox = row.querySelector('.cart-item-select');
                    if (checkbox && checkbox.checked) {
                        const removeBtn = row.querySelector('.btn-remove-text');
                        if (removeBtn) {
                            const idFormato = removeBtn.getAttribute('data-idformato');
                            if (idFormato) selectedItems.push(idFormato);
                        }
                    }
                });
                
                if (selectedItems.length > 0) {
                    window.location.href = '${pageContext.request.contextPath}/checkout?items=' + selectedItems.join(',');
                } else {
                    alert("Seleziona almeno un prodotto per procedere.");
                }
            });
        }
        recalculateCartTotal();
    }

    document.addEventListener("DOMContentLoaded", function() {
        initCartEvents();
    });

    function recalculateCartTotal() {
        let subtotal = 0;
        let itemCount = 0;
        
        document.querySelectorAll('.cart-product-row').forEach(row => {
            const checkbox = row.querySelector('.cart-item-select');
            if (checkbox && checkbox.checked) {
                const price = parseFloat(row.dataset.price) || 0;
                const qtyInput = row.querySelector('.cart-qty-input');
                const qty = qtyInput ? parseInt(qtyInput.value) : 1;
                
                subtotal += (price * qty);
                itemCount += qty;
            }
        });
        
        const formattedTotal = '&euro; ' + subtotal.toLocaleString('it-IT', { minimumFractionDigits: 2, maximumFractionDigits: 2 });
        const cartTotalEl = document.getElementById('cart-total');
        if (cartTotalEl) cartTotalEl.innerHTML = formattedTotal;
        const cartSelectedCountEl = document.getElementById('cart-selected-count');
        if (cartSelectedCountEl) cartSelectedCountEl.innerHTML = 'Totale <span style="font-size: 0.95rem; font-weight: normal; color: #666;">(' + itemCount + ' articoli)</span>';
        
        const btnCheckout = document.getElementById('btnProcediCheckout');
        if (btnCheckout) {
            btnCheckout.disabled = (itemCount === 0);
            btnCheckout.style.opacity = (itemCount === 0) ? '0.5' : '1';
            btnCheckout.style.cursor = (itemCount === 0) ? 'not-allowed' : 'pointer';
        }
    }

    function reloadCartMain() {
        return fetch(window.location.href)
            .then(response => response.text())
            .then(html => {
                const parser = new DOMParser();
                const doc = parser.parseFromString(html, 'text/html');
                const newMain = doc.querySelector('.cart-page-main');
                if (newMain) {
                    document.querySelector('.cart-page-main').innerHTML = newMain.innerHTML;
                    initCartEvents();
                }
                
                // Aggiorniamo silenziosamente anche il carrello laterale in modo che sia sempre in sync
                fetch(window.contextPath + '/cart-ajax?action=list')
                    .then(r => r.text())
                    .then(t => {
                        const sideContainer = document.getElementById('cartItemsContainer');
                        if (sideContainer) {
                            sideContainer.innerHTML = t;
                            if (window.updateClientCartUI) window.updateClientCartUI();
                        }
                    });
            })
            .catch(err => console.error("Error refreshing cart DOM", err));
    }

    function removeItemFullCart(idFormato) {
        const formData = new URLSearchParams({ action: 'remove', id_formato: idFormato });
        fetch(window.contextPath + '/cart-ajax', {
            method: 'POST',
            headers: {'Content-Type': 'application/x-www-form-urlencoded'},
            body: formData.toString()
        }).then(() => reloadCartMain())
          .catch(err => console.error("Remove error", err));
    }

    function updateItemFullCart(idFormato, newQty) {
        const formData = new URLSearchParams({ action: 'update', id_formato: idFormato, qty: newQty });
        fetch(window.contextPath + '/cart-ajax', {
            method: 'POST',
            headers: {'Content-Type': 'application/x-www-form-urlencoded'},
            body: formData.toString()
        }).then(() => reloadCartMain())
          .catch(err => console.error("Update error", err));
    }
  </script>
</body>
</html>
