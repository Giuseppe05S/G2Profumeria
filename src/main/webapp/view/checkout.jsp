<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>

<!DOCTYPE html>
<html lang="it">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Checkout - Profumeria G2</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/checkout.css">

    <link href="https://fonts.googleapis.com/css2?family=Philosopher:ital,wght@0,400;0,700;1,400;1,700&family=Poppins:wght@300;400;500;600&display=swap" rel="stylesheet">
</head>
<body class="checkout-page">

    <header class="checkout-header">
        <div class="checkout-header-inner">
            <a href="${pageContext.request.contextPath}/" class="checkout-logo">
                <img src="${pageContext.request.contextPath}/images/header/logo_profumeria_clear.png" alt="Logo Profumeria G2">
            </a>
            <a href="${pageContext.request.contextPath}/carrello" class="checkout-cart-link" title="Torna al carrello">
                <svg class="cart-icon" width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                    <circle cx="9" cy="21" r="1"></circle>
                    <circle cx="20" cy="21" r="1"></circle>
                    <path d="M1 1h4l2.68 13.39a2 2 0 0 0 2 1.61h9.72a2 2 0 0 0 2-1.61L23 6H6"></path>
                </svg>
                <span class="checkout-cart-count">${not empty sessionScope.carrello_guest ? sessionScope.carrello_guest.getTotaleQuantita() : (not empty requestScope.carrello ? requestScope.carrello.getTotaleQuantita() : 0)}</span>
            </a>
        </div>
    </header>

    <main class="checkout-container">
        <!-- Colonna Sinistra -->
        <div class="checkout-form-section">
            
            <div class="express-checkout">
                <h3>Pagamento Rapido</h3>
                <div class="express-buttons">
                    <button type="button" class="btn-express btn-apple-pay" onclick="CustomModal.show('Pagamento Rapido', 'Questa è una simulazione del pagamento con Apple Pay.', 'info')">
                        <img src="${pageContext.request.contextPath}/images/payments/applepay.svg" alt="Apple Pay" style="height: 24px; margin-right: 8px; vertical-align: middle;">
                        Apple Pay
                    </button>
                    <button type="button" class="btn-express btn-google-pay" onclick="CustomModal.show('Pagamento Rapido', 'Questa è una simulazione del pagamento con Google Pay.', 'info')">
                        <img src="${pageContext.request.contextPath}/images/payments/googlepay.svg" alt="Google Pay" style="height: 24px; margin-right: 8px; vertical-align: middle;">
                        Google Pay
                    </button>
                    <button type="button" class="btn-express btn-paypal" onclick="CustomModal.show('Pagamento Rapido', 'Questa è una simulazione del pagamento con PayPal.', 'info')">
                        <img src="${pageContext.request.contextPath}/images/payments/paypal.svg" alt="PayPal" style="height: 24px; margin-right: 8px; vertical-align: middle;">
                        PayPal
                    </button>
                </div>
                <div class="separator">
                    <span>oppure paga con carta</span>
                </div>
            </div>

            <form action="${pageContext.request.contextPath}/checkout" method="POST" id="checkoutForm">
                <!-- Spedizione -->
                <div class="checkout-section">
                    <h2>Indirizzo di Spedizione</h2>
                    <div class="section-content">
                        <c:choose>
                            <c:when test="${not empty requestScope.indirizzi}">
                                <div class="address-cards-container">
                                    <c:forEach var="ind" items="${requestScope.indirizzi}" varStatus="status">
                                        <label class="address-card ${status.first ? 'active' : ''}">
                                            <input type="radio" name="id_indirizzo" value="${ind.id}" ${status.first ? 'checked' : ''} onchange="toggleNewAddressForm(false)">
                                            <div class="address-card-content">
                                                <strong>${sessionScope.utente.nome} ${sessionScope.utente.cognome}</strong>
                                                <span>${ind.via}</span>
                                                <span>${ind.cap} ${ind.citta} (${ind.paese})</span>
                                            </div>
                                        </label>
                                    </c:forEach>
                                    
                                    <label class="address-card add-new-card">
                                        <input type="radio" name="id_indirizzo" value="nuovo" onchange="toggleNewAddressForm(true)">
                                        <div class="address-card-content add-new-content">
                                            <svg width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M12 5v14M5 12h14"></path></svg>
                                            <span>Aggiungi nuovo indirizzo</span>
                                        </div>
                                    </label>
                                </div>
                            </c:when>
                            <c:otherwise>
                                <input type="hidden" name="id_indirizzo" value="nuovo">
                            </c:otherwise>
                        </c:choose>

                        <div id="newAddressForm" style="display: ${empty requestScope.indirizzi ? 'block' : 'none'}; margin-top: 20px; margin-bottom: 30px;">
                            <div class="floating-label-group">
                                <input type="text" id="indirizzo" name="indirizzo" placeholder=" " ${empty requestScope.indirizzi ? 'required' : ''}>
                                <label for="indirizzo">Indirizzo (Via, civico)</label>
                            </div>
                            <div class="form-row">
                                <div class="floating-label-group">
                                    <input type="text" id="citta" name="citta" placeholder=" " ${empty requestScope.indirizzi ? 'required' : ''}>
                                    <label for="citta">Città</label>
                                </div>
                                <div class="floating-label-group">
                                    <input type="text" id="cap" name="cap" placeholder=" " ${empty requestScope.indirizzi ? 'required' : ''}>
                                    <label for="cap">CAP</label>
                                </div>
                                <div class="floating-label-group">
                                    <input type="text" id="paese" name="paese" placeholder=" " ${empty requestScope.indirizzi ? 'required' : ''}>
                                    <label for="paese">Paese</label>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>

                <c:if test="${not empty requestScope.error}">
                    <div style="background-color: #f8d7da; color: #721c24; padding: 15px; margin-bottom: 20px; border: 1px solid #f5c6cb; border-radius: 5px; font-weight: 500;">
                        ${requestScope.error}
                    </div>
                </c:if>

                <div class="checkout-section">
                    <h2>Pagamento</h2>
                    <p style="color: #666; font-size: 0.9rem; margin-bottom: 15px;">Tutte le transazioni sono sicure e criptate.</p>
                    
                    <div class="payment-box">
                        <div class="payment-box-header">
                            <label>
                                <input type="radio" name="payment_method" value="credit_card" checked>
                                Carta di Credito
                            </label>
                            <div class="card-icons" style="display:flex; gap:8px;">
                                <img src="${pageContext.request.contextPath}/images/payments/visa.svg" alt="Visa" style="height:20px;">
                                <img src="${pageContext.request.contextPath}/images/payments/mastercard.svg" alt="Mastercard" style="height:20px;">
                            </div>
                        </div>
                        <div class="payment-box-content">
                            <div class="floating-label-group">
                                <input type="text" id="cardNumber" name="cardNumber" required placeholder=" " maxlength="19">
                                <label for="cardNumber">Numero Carta</label>
                            </div>
                            <div class="form-row">
                                <div class="floating-label-group">
                                    <input type="text" id="cardExpiry" name="cardExpiry" required placeholder=" " maxlength="5">
                                    <label for="cardExpiry">Scadenza (MM/AA)</label>
                                </div>
                                <div class="floating-label-group">
                                    <input type="text" id="cardCvv" name="cardCvv" required placeholder=" " maxlength="4">
                                    <label for="cardCvv">Codice di sicurezza</label>
                                </div>
                            </div>
                            <div class="floating-label-group" style="margin-bottom:0;">
                                <input type="text" id="cardName" name="cardName" required placeholder=" ">
                                <label for="cardName">Nome sulla carta</label>
                            </div>
                        </div>
                    </div>
                </div>
                
                <input type="hidden" name="items" value="${param.items}">
                <button type="submit" class="btn-next-step">Paga ora</button>
            </form>
        </div>

        <!-- Colonna Destra (Riepilogo Ordine Sticky) -->
        <div class="checkout-sidebar">
            <div class="sticky-summary">
                <div class="summary-items">
                    <c:forEach var="voce" items="${requestScope.vociCheckout}">
                        <div class="summary-item">
                            <div class="item-img">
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
                                <img src="${imgUrl}" alt="${voce.nomeProfumo}">
                                <span class="item-qty-badge">${voce.quantita}</span>
                            </div>
                            <div class="item-details">
                                <span class="item-name">${voce.nomeProfumo}</span>
                                <span class="item-format">
                                    <c:if test="${not empty voce.concentrazione}">
                                        ${voce.concentrazione} &mdash; 
                                    </c:if>
                                    ${voce.nomeFormato}
                                </span>
                            </div>
                            <div class="item-price">
                                <c:choose>
                                    <c:when test="${not empty voce.prezzoOriginale && voce.prezzoOriginale > voce.prezzo}">
                                        <div style="display: flex; flex-direction: column; align-items: flex-end;">
                                            <span style="text-decoration: line-through; color: #999; font-size: 0.8rem;">&euro; <fmt:formatNumber value="${voce.prezzoOriginale}" pattern="#,##0.00" /></span>
                                            <span style="color: var(--color-brown-red); font-weight: 500;">&euro; <fmt:formatNumber value="${voce.prezzo}" pattern="#,##0.00" /></span>
                                        </div>
                                    </c:when>
                                    <c:otherwise>
                                        &euro; <fmt:formatNumber value="${voce.prezzo}" pattern="#,##0.00" />
                                    </c:otherwise>
                                </c:choose>
                            </div>
                        </div>
                    </c:forEach>
                </div>

                <div class="discount-row" style="display: flex; gap: 10px; align-items: stretch; border: none; padding: 0; margin-bottom: 20px;">
                    <div class="floating-label-group" style="flex: 1; margin-bottom: 0;">
                        <input type="text" id="discountCode" name="discountCode" placeholder=" ">
                        <label for="discountCode">Gift card o codice sconto</label>
                    </div>
                    <button type="button" class="btn-apply-sconto" onclick="CustomModal.show('Sconto', 'Codice sconto non valido o scaduto.', 'error')">Applica</button>
                </div>

                <div class="summary-totals">
                    <div class="tot-row">
                        <span>Subtotale</span>
                        <span>&euro; <fmt:formatNumber value="${requestScope.subtotaleCheckout}" pattern="#,##0.00" /></span>
                    </div>
                    <div class="tot-row">
                        <span>Spedizione</span>
                        <span>&euro; <fmt:formatNumber value="${requestScope.costoSpedizione}" pattern="#,##0.00" /></span>
                    </div>
                    <div class="tot-row total">
                        <span>Totale</span>
                        <span>&euro; <fmt:formatNumber value="${requestScope.totaleCheckout}" pattern="#,##0.00" /></span>
                    </div>
                </div>
                
                <c:if test="${not empty sessionScope.cart_notes}">
                    <div class="checkout-notes">
                        <h4>Note all'ordine:</h4>
                        <p><c:out value="${sessionScope.cart_notes}"/></p>
                    </div>
                </c:if>

                <div class="trust-badges">
                    <svg viewBox="0 0 24 24" width="16" height="16" fill="none" stroke="currentColor" stroke-width="2"><rect x="3" y="11" width="18" height="11" rx="2" ry="2"></rect><path d="M7 11V7a5 5 0 0 1 10 0v4"></path></svg>
                    <span>Pagamento sicuro criptato a 256-bit</span>
                </div>
            </div>
        </div>
    </main>
    <script src="${pageContext.request.contextPath}/js/global-cart.js"></script>
    <script src="${pageContext.request.contextPath}/js/checkout.js"></script>
    
    <c:if test="${not empty requestScope.outOfStockError}">
    <script>
        document.addEventListener("DOMContentLoaded", function() {
            if (window.CustomModal) {
                const modalHtml = `
                    <div style="text-align: center;">
                        <p style="margin-bottom: 15px; font-size: 1.05rem;">Siamo spiacenti, il prodotto richiesto ha superato la nostra disponibilità in magazzino.</p>
                        <div style="background: #f9f9f9; padding: 15px; border-radius: 8px; margin-bottom: 20px;">
                            <strong>Profumo:</strong> ${requestScope.outOfStockName} <br>
                            <strong>Formato:</strong> ${requestScope.outOfStockFormat} <br>
                            <strong>Disponibilità max:</strong> ${requestScope.outOfStockMax}
                        </div>
                        <a href="${pageContext.request.contextPath}/carrello" class="btn-continue" style="display: inline-block; padding: 12px 25px; background: var(--color-brown-red); color: #fff; text-decoration: none; border-radius: 5px; font-weight: bold;">Torna al carrello</a>
                    </div>
                `;
                window.CustomModal.show('Quantità non disponibile', modalHtml, 'error');
            }
        });
    </script>
    </c:if>

</body>
</html>
