
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<%@ taglib uri="jakarta.tags.fmt" prefix="fmt" %>
<%@ taglib uri="jakarta.tags.functions" prefix="fn" %>

<html>
<head>
  <title>${profumo.nomeBrand} - ${profumo.nome}</title>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
  <link rel="stylesheet" href="${pageContext.request.contextPath}/css/global.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/footer.css">
  <link rel="stylesheet" href="${pageContext.request.contextPath}/css/home.css">
  <link rel="stylesheet" href="${pageContext.request.contextPath}/css/product_cards.css?v=fix6">
  <link rel="stylesheet" href="${pageContext.request.contextPath}/css/product.css?v=fix7">
  <link rel="stylesheet" href="${pageContext.request.contextPath}/css/responsive.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/brands.css">
</head>
<body>
  <jsp:include page="/include/header.jsp" />
  <main class="product-page">

    
    
    <div class="breadcrumbs">
      <a href="${pageContext.request.contextPath}/">Home</a> /
      <a href="${pageContext.request.contextPath}/catalogo">Profumi</a> /
      <span>${profumo.nome}</span>
    </div>

    <div class="product-split-container">
      <!-- SINISTRA: Colonna Immagini -->
      <div class="product-left-column">
          <!-- Galleria Immagini con Thumbnails -->
          <div class="product-gallery-left-thumbnails">
              <!-- Colonna Thumbnail a sinistra -->
              <div class="thumb-slider-container">
                    <div class="thumb-fade-overlay-top" id="thumbFadeTop" style="opacity: 0;"></div>
                    <button class="thumb-scroll-arrow-top" id="thumbArrowTop" onclick="scrollThumbs(-1)" style="opacity: 0;">
                        <i class="fa-solid fa-chevron-up"></i>
                    </button>
                    
                    <div class="thumb-slider" id="thumbSlider" onscroll="checkThumbScroll()">
                        <c:forEach items="${profumo.tutteLeImmagini}" var="img" varStatus="loop">
                            <img src="${img}" class="thumb ${loop.first ? 'active' : ''}" onclick="cambiaImmagine(this)">
                        </c:forEach>
                    </div>

                    <div class="thumb-fade-overlay" id="thumbFadeBottom"></div>
                    <button class="thumb-scroll-arrow" id="thumbArrowBottom" onclick="scrollThumbs(1)">
                        <i class="fa-solid fa-chevron-down"></i>
                    </button>
                </div>
                
              <!-- Immagine Principale -->
                            <div class="main-image-container">
                  <img id="mainImage" class="main-image" src="${profumo.tutteLeImmagini[0]}" alt="${profumo.nome}" style="object-fit: contain; width: 100%; height: 100%;">
              </div>
          </div>
      </div>

      <!-- DESTRA: Info e Acquisto -->
            <div class="product-info-column fade-in-section">
        
        <div class="product-info-header">
          <div class="product-titles">
              <p class="brand-title">${profumo.nomeBrand}</p>
              <h1 class="product-info-title" style="margin: 0; font-family: 'Philosopher', serif; display: flex; align-items: center; gap: 10px;">
                    ${profumo.nome}
                    <c:choose>
                        <c:when test="${profumo.genere eq 'maschile'}">
                            <i class="fa-solid fa-mars" style="color: #64b5f6;"></i>
                        </c:when>
                        <c:when test="${profumo.genere eq 'femminile'}">
                            <i class="fa-solid fa-venus" style="color: #f48fb1;"></i>
                        </c:when>
                        <c:otherwise>
                            <i class="fa-solid fa-venus-mars" style="background: linear-gradient(135deg, #f48fb1 50%, #64b5f6 50%); -webkit-background-clip: text; -webkit-text-fill-color: transparent; display: inline-block;"></i>
                        </c:otherwise>
                    </c:choose>
                </h1>
                  <c:if test="${not empty profumo.collezione}">
                      <div style="font-size: 1.1rem; color: #666; margin-top: 5px; font-family: 'Philosopher', serif; font-style: italic;">
                          ${profumo.collezione} Collection
                      </div>
                  </c:if>
                  <div style="font-size: 0.95rem; color: #888; margin-top: 5px; letter-spacing: 0.5px; text-transform: uppercase;">
                      ${not empty profumo.concentrazione ? profumo.concentrazione : ''} &mdash; ${not empty profumo.annoUscita ? profumo.annoUscita : 'N/D'}
                  </div>
              </div>
            <button class="product-info-wishlist add-to-wishlist-trigger" aria-label="Aggiungi alla wishlist">
              <svg viewBox="0 0 24 24" width="22" height="22" fill="none" stroke="currentColor" stroke-width="1.5" stroke-linecap="round" stroke-linejoin="round" class="heart-icon">
                  <path d="M20.84 4.61a5.5 5.5 0 0 0-7.78 0L12 5.67l-1.06-1.06a5.5 5.5 0 0 0-7.78 7.78l1.06 1.06L12 21.23l7.78-7.78 1.06-1.06a5.5 5.5 0 0 0 0-7.78z"></path>
              </svg>
            </button>
        </div>

                  <div class="product-info-reviews" style="display: flex; align-items: center;">
              <span class="stars-outer" style="position: relative; display: inline-block; color: #e0e0e0; font-size: 1.3rem;">
                &#9733;&#9733;&#9733;&#9733;&#9733;
                <span class="stars-inner" style="position: absolute; top: 0; left: 0; white-space: nowrap; overflow: hidden; color: var(--color-brown-red); width: ${fn:replace(profumo.mediaVoti * 20, ',', '.')}%;">
                  &#9733;&#9733;&#9733;&#9733;&#9733;
                </span>
              </span>
            <span class="reviews-text" style="margin-left: 8px; font-weight: 500; font-size: 0.95rem; color: #444;">
                <fmt:formatNumber value="${profumo.mediaVoti}" type="number" minFractionDigits="1" maxFractionDigits="2"/> 
                (${profumo.numeroVoti} recensioni)
            </span>
          </div>

                <c:set var="defFormato" value="${profumo.defaultFormato}" />
        
        <div class="product-info-price-wrapper">
          <div class="product-info-price">
            <c:choose>
                <c:when test="${not empty defFormato.prezzoScontato}">
                    <span class="price-current" id="mainPriceDisplay">&euro; ${defFormato.prezzoScontato}</span>
                    <span class="price-old" id="oldPriceDisplay">&euro; ${defFormato.prezzo}</span>
                </c:when>
                <c:otherwise>
                    <span class="price-current" id="mainPriceDisplay">&euro; ${defFormato.prezzo}</span>
                    <span class="price-old" id="oldPriceDisplay" style="display:none;"></span>
                </c:otherwise>
            </c:choose>
          </div>
          
          <c:choose>
              <c:when test="${not empty defFormato.prezzoScontato}">
                  <c:set var="prezzoNorm" value="${fn:replace(defFormato.prezzo, ',', '.')}" />
                  <c:set var="prezzoScontNorm" value="${fn:replace(defFormato.prezzoScontato, ',', '.')}" />
                  <c:set var="scontoPerc" value="${(1 - (prezzoScontNorm / prezzoNorm)) * 100}" />
                  <fmt:formatNumber var="scontoArrotondato" value="${scontoPerc}" maxFractionDigits="0" />
                  <div class="price-badge" id="discountBadge">
                    <span class="badge-label">SAVE</span>
                    <span class="badge-value" id="discountValue">${scontoArrotondato}%</span>
                  </div>
              </c:when>
              <c:otherwise>
                  <div class="price-badge" id="discountBadge" style="display:none;">
                    <span class="badge-label">SAVE</span>
                    <span class="badge-value" id="discountValue">0%</span>
                  </div>
              </c:otherwise>
          </c:choose>
        </div>

        

        <!-- RIGA PULSANTI ADDON -->
          <div class="addon-buttons-row" style="margin-bottom: 20px;">
            <button type="button" class="addon-btn" onclick="openAddonModal('modal-size')">
              <svg width="18" viewBox="0 0 18 19" fill="currentColor" xmlns="http://www.w3.org/2000/svg">
                <path d="M9.11538 0.5C4.96154 0.5 0.346154 3.26923 0 9.5C0 11.9231 0.923077 14.2308 2.65385 15.8462C4.38462 17.5769 6.69231 18.5 9 18.5C11.4231 18.5 13.7308 17.5769 15.3462 15.8462C17.0769 14.1154 18 11.8077 18 9.38461C17.8846 3.26923 13.2692 0.5 9.11538 0.5ZM9.11538 1.76923C11.1923 1.76923 13.1538 2.57692 14.5385 4.07692C15.1154 4.65385 15.5769 5.23077 15.9231 5.92308H2.30769C2.65385 5.23077 3.11538 4.53846 3.69231 4.07692C5.07692 2.57692 7.03846 1.76923 9.11538 1.76923ZM16.8462 9.5C16.7308 11.1154 16.3846 12.3846 15.8077 13.4231H15.3462V8.69231C15.3462 8.57692 15.3462 8.46154 15.2308 8.34615C15 8.11539 14.6538 8.11539 14.4231 8.34615C14.3077 8.46154 14.3077 8.57692 14.3077 8.69231V13.4231H12.5769V10.7692C12.5769 10.6538 12.4615 10.5385 12.4615 10.4231C12.2308 10.1923 11.8846 10.1923 11.6538 10.4231C11.5385 10.5385 11.5385 10.6538 11.5385 10.7692V13.4231H9.69231V8.69231C9.69231 8.57692 9.69231 8.46154 9.57692 8.34615C9.34615 8.11539 9 8.11539 8.76923 8.34615C8.65385 8.46154 8.53846 8.57692 8.53846 8.69231V13.4231H6.92308V10.7692C6.92308 10.6538 6.80769 10.5385 6.80769 10.4231C6.57692 10.1923 6.23077 10.1923 6 10.4231C5.88462 10.5385 5.76923 10.6538 5.76923 10.7692V13.4231H4.03846V8.69231C4.03846 8.57692 4.03846 8.46154 3.92308 8.34615C3.69231 8.11539 3.34615 8.11539 3.11538 8.34615C3 8.46154 3 8.57692 3 8.69231V13.4231H2.42308C1.84615 12.3846 1.5 11 1.38462 9.5C1.38462 8.69231 1.5 7.76923 1.84615 7.07692H16.5C16.7308 7.76923 16.8462 8.57692 16.8462 9.5ZM15 14.4615C13.5 16.3077 11.1923 17.1154 9.11538 17.1154C7.03846 17.1154 4.73077 16.3077 3.23077 14.4615H15Z" fill="currentColor"></path>
              </svg>
              <span>Guida ai Formati</span>
            </button>
            
            <button type="button" class="addon-btn compare-hover-btn" onclick="openAddonModal('modal-compare')">
              <svg class="compare-icon" style="width: 20px; height: 20px; transition: color 0.3s ease;" xmlns="http://www.w3.org/2000/svg" fill="none" viewBox="0 0 24 24" stroke-width="2" stroke="currentColor"><path stroke-linecap="round" stroke-linejoin="round" d="M7.5 21L3 16.5m0 0L7.5 12M3 16.5h13.5m0-13.5L21 7.5m0 0L16.5 12M21 7.5H7.5"></path></svg>
              <span class="compare-text">Confronta Formati</span>
            </button>
          </div>
  
          <!-- VARIANTI -->
        <div class="product-options">
          <label>Seleziona il formato:</label>
          <div class="variant-buttons-container">
              <input type="hidden" name="formato" id="formato-input" value="${defFormato.formatoMl}">
              
              <c:forEach var="f" items="${profumo.formati}">
                  <c:set var="isOutOfStock" value="${f.quantitaMagazzino == 0}" />
                  <c:set var="isActive" value="${f.id == defFormato.id}" />
                  <c:set var="currentPrice" value="${not empty f.prezzoScontato ? f.prezzoScontato : f.prezzo}" />
                  <c:set var="oldPrice" value="${not empty f.prezzoScontato ? f.prezzo : ''}" />
                  
                  <button type="button" class="variant-button ${isActive ? 'active' : ''}" 
                          ${isOutOfStock ? 'disabled style="opacity:0.5; cursor:not-allowed;"' : ''}
                          data-stock="${f.quantitaMagazzino}"
                          data-id-formato="${f.id}"
                          onclick="syncFormat(this, '${f.formatoMl}', '${currentPrice}', '${oldPrice}', ${f.quantitaMagazzino})">
                    <span class="variant-name">${f.formatoMl} ML</span>
                    <span class="variant-price" style="display: block; font-size: 0.85rem; color: #888; margin-top: 5px;">&euro; ${currentPrice}</span>
                  </button>
              </c:forEach>
            </div>
          </div>
  
          <!-- AZIONE ACQUISTO -->
          <div class="purchase-action-group" style="margin-bottom: 25px;">
            <div class="purchase-action" style="display: flex; flex-direction: row; gap: 15px; margin-bottom: 15px;" 
              data-id="${profumo.idProfumo}" 
              data-name="${profumo.nome}" 
              data-price="${not empty defFormato.prezzoScontato ? defFormato.prezzoScontato : defFormato.prezzo}" 
              data-brand="${profumo.nomeBrand}"
              data-collection="${profumo.collezione}"
              data-format="${defFormato.formatoMl} ML" 
              data-image="${not empty profumo.tutteLeImmagini ? profumo.tutteLeImmagini[0] : pageContext.request.contextPath.concat('/images/profumo-base.jpg')}" 
              id="mainProductCardData">
              
              <div class="qty-selector-custom">
                <button type="button" class="qty-btn minus" onclick="updateQty(-1)">&minus;</button>
                <input type="text" value="1" readonly class="qty-input-text" id="qtyInputMain">
                <button type="button" class="qty-btn plus" onclick="updateQty(1)">+</button>
              </div>
              
              <button class="btn-add-cart-custom add-to-cart-btn">Aggiungi al carrello</button>
            </div>
            
            <button class="btn-buy-now-custom">Acquista ora</button>
          </div>
          
          <!-- INFO PERKS (Spedizione e Campioncini) -->
          <div class="product-info-perks" style="display: flex; gap: 15px; margin-bottom: 30px; flex-wrap: wrap;">
            <div class="perk-box" style="flex: 1; min-width: 200px; display: flex; align-items: center; gap: 12px; padding: 15px; background: #fff; border: 1px solid var(--border-muted); border-radius: 8px; transition: transform 0.2s ease, box-shadow 0.2s ease;" onmouseover="this.style.transform='translateY(-2px)'; this.style.boxShadow='0 4px 12px rgba(0,0,0,0.05)';" onmouseout="this.style.transform='none'; this.style.boxShadow='none';">
                <div class="perk-icon" style="color: var(--color-brown-red); font-size: 1.5rem;">
                    <i class="fa-solid fa-truck-fast"></i>
                </div>
                <div class="perk-text">
                    <strong style="display: block; font-size: 0.95rem; color: var(--color-onyx); margin-bottom: 2px;">Spedizione Gratuita</strong>
                    <span style="font-size: 0.85rem; color: var(--color-ash-grey); line-height: 1.2;">Per ordini superiori a 50&euro;</span>
                </div>
            </div>
            <div class="perk-box" style="flex: 1; min-width: 200px; display: flex; align-items: center; gap: 12px; padding: 15px; background: #fff; border: 1px solid var(--border-muted); border-radius: 8px; transition: transform 0.2s ease, box-shadow 0.2s ease;" onmouseover="this.style.transform='translateY(-2px)'; this.style.boxShadow='0 4px 12px rgba(0,0,0,0.05)';" onmouseout="this.style.transform='none'; this.style.boxShadow='none';">
                <div class="perk-icon" style="color: var(--color-brown-red); font-size: 1.5rem;">
                    <i class="fa-solid fa-gift"></i>
                </div>
                <div class="perk-text">
                    <strong style="display: block; font-size: 0.95rem; color: var(--color-onyx); margin-bottom: 2px;">Campioncini Omaggio</strong>
                    <span style="font-size: 0.85rem; color: var(--color-ash-grey); line-height: 1.2;">Sempre inclusi in ogni ordine superiori a 90€</span>
                </div>
            </div>
          </div>
          
                      <c:if test="${not empty profumiSimili}">
              <!-- FRAGRANZE SIMILI -->
              <div class="pairs-well-with-section">
                <div style="display: flex; justify-content: space-between; align-items: center; margin-bottom: 20px;">
                    <h3 class="pairs-well-title">Fragranze simili</h3>
                    <div class="mini-slider-arrows" style="display: flex; gap: 8px;">
                        <button onclick="scrollMiniSlider(-1)" id="miniSliderLeftArrow" class="mini-slider-btn"><i class="fa-solid fa-chevron-left"></i></button>
                        <button onclick="scrollMiniSlider(1)" id="miniSliderRightArrow" class="mini-slider-btn"><i class="fa-solid fa-chevron-right"></i></button>
                    </div>
                </div>
                
                  <div class="mini-slider-container" id="miniSliderContainer" style="display: flex; gap: 15px; overflow-x: hidden; scroll-behavior: smooth; padding-top: 15px; padding-bottom: 15px;">
                      <c:forEach items="${profumiSimili}" var="simile">
                          <div style="flex: 0 0 280px; width: 280px; max-width: 100%;">
                              <c:set var="currentProfumo" value="${simile}" scope="request" />
                              <jsp:include page="/include/card_prodotto.jsp">
                                  <jsp:param name="id" value="${simile.idProfumo}" />
                                  <jsp:param name="name" value="${simile.nome}" />
                                  <jsp:param name="brand" value="${simile.nomeBrand}" />
                                  <jsp:param name="price" value="${not empty simile.prezzoScontato ? simile.prezzoScontato : simile.prezzoMinimo}" />
                                  <jsp:param name="oldPrice" value="${not empty simile.prezzoScontato ? simile.prezzoMinimo : ''}" />
                                  <jsp:param name="image" value="${pageContext.request.contextPath}/${simile.fotoPrincipale}" />
                                  <jsp:param name="hoverImage" value="${not empty simile.hoverImage ? simile.hoverImage : ''}" />
                                  <jsp:param name="ml" value="${simile.formatoMl}" />
                                  <jsp:param name="genere" value="${simile.genere}" />
                                  <jsp:param name="format" value="${simile.concentrazione}" />
                              </jsp:include>
                          </div>
                      </c:forEach>
                  </div>
              </div>
            </c:if>

        </div>
    </div>
  
    <!-- TRUST BADGES SOTTO LE COLONNE -->
    <div class="product-trust-badges-fullwidth fade-in-section">
<div class="trust-badges-container">
          <div class="trust-badge">
              <i class="fa-solid fa-certificate badge-icon"></i>
              <div class="badge-text">
                  <span class="badge-title">100% Originali</span>
                  <span class="badge-desc">Rivenditori ufficiali di tutti i marchi presenti sullo store</span>
              </div>
          </div>
          <div class="trust-badge">
              <i class="fa-solid fa-truck-fast badge-icon"></i>
              <div class="badge-text">
                  <span class="badge-title">Spedizione 24/48h</span>
                  <span class="badge-desc">In tutta Italia. Gratuita per ordini > 50&euro;</span>
              </div>
          </div>
          <div class="trust-badge">
              <i class="fa-solid fa-gift badge-icon"></i>
              <div class="badge-text">
                  <span class="badge-title">Campioncini Omaggio</span>
                  <span class="badge-desc">Per tutti gli ordini superiori a 90&euro;</span>
              </div>
          </div>
          <div class="trust-badge">
              <i class="fa-solid fa-shield-halved badge-icon"></i>
              <div class="badge-text">
                  <span class="badge-title">Pagamenti Sicuri</span>
                  <span class="badge-desc">Transazioni protette e crittografate al 100%</span>
              </div>
          </div>
      </div>
    </div>

        <!-- SEZIONE TAB ORIZZONTALI -->
    <div class="product-tabs-section fade-in-section">
        <div class="tabs-header" style="justify-content: center; flex-wrap: wrap; gap: 35px; border-bottom: 1px solid #ddd; margin-bottom: 0;">
            <button class="tab-btn active" onclick="openTab('tab-descrizione', this)" style="white-space: nowrap;">Descrizione</button>
            <button class="tab-btn" onclick="openTab('tab-piramide', this)" style="white-space: nowrap;">Piramide e Accordi</button>
            <button class="tab-btn" onclick="openTab('tab-performance', this)" style="white-space: nowrap;">Performance</button>
            <button class="tab-btn" onclick="openTab('tab-quando', this)" style="white-space: nowrap;">Quando indossarlo?</button>
            <button class="tab-btn" onclick="openTab('tab-pro-contro', this)" style="white-space: nowrap;">Pro e Contro</button>
            <button class="tab-btn" onclick="openTab('tab-nasi', this)" style="white-space: nowrap;">Nasi Profumieri</button>
        </div>
        
        <div class="tabs-content-container">
            
              <!-- TAB DESCRIZIONE -->
              <div id="tab-descrizione" class="tab-content active">
                  <div class="fragrantica-description-container" style="padding-top: 30px;">
                      <div class="read-more-wrapper" id="descWrapper">
                            <div class="read-more-content">
                                <div class="tech-description">
                                    ${profumo.descrizione}
                                </div>
                                <c:if test="${not empty profumo.citazione}">
                                    <div class="quote-divider">
                                        <span class="quote-icon">&ldquo;</span>
                                    </div>
                                    <div class="marketing-quote">
                                        ${profumo.citazione}
                                    </div>
                                </c:if>
                            </div>
                            <c:if test="${not empty profumo.citazione}">
                                <button class="read-more-toggle" id="readMoreBtn">Leggi di più</button>
                            </c:if>
                        </div>
                  </div>
              </div>


            <!-- TAB PIRAMIDE E ACCORDI -->
            <div id="tab-piramide" class="tab-content" style="display: none;">
                <div class="tab-split-layout" style="margin-top: 25px;">
                    <!-- COLONNA SINISTRA: PIRAMIDE -->
                    <div class="tab-half">
                        <h3 class="tab-section-title">Piramide Olfattiva</h3>
                        
                                                    <div class="pyramid-visual-section">
                               <c:choose>
                                   <c:when test="${not empty profumo.noteGeneriche}">
                                       <div class="pyramid-visual-level">
                                          <h4 class="level-title"><span>NOTE GENERICHE <span class="info-tooltip"><i class="fa-solid fa-circle-info info-icon"></i><span class="tooltip-text" style="font-weight: normal; text-transform: none; font-size: 0.85rem;">Le note di questo profumo non seguono una piramide ma si susseguono una dopo l'altra non appena viene vaporizzato.</span></span></span></h4>
                                          <div class="level-ingredients">
                                             <c:forEach items="${profumo.noteGeneriche}" var="nota">
                                                <div class="ingredient-card"><img src="${nota.iconaPrincipale}" alt="${nota.nome}"><span>${nota.nome}</span></div>
                                             </c:forEach>
                                          </div>
                                       </div>
                                   </c:when>
                                   <c:otherwise>
                                       <c:if test="${not empty profumo.noteTesta}">
                                       <div class="pyramid-visual-level">
                                          <h4 class="level-title"><span>NOTE DI TESTA <span class="info-tooltip"><i class="fa-solid fa-circle-info info-icon"></i><span class="tooltip-text" style="font-weight: normal; text-transform: none; font-size: 0.85rem;">Le note di testa sono i primi profumi che senti. Sono leggere ed evaporano rapidamente (5-30 minuti)</span></span></span></h4>
                                          <div class="level-ingredients">
                                             <c:forEach items="${profumo.noteTesta}" var="nota">
                                                <div class="ingredient-card"><img src="${nota.iconaPrincipale}" alt="${nota.nome}"><span>${nota.nome}</span></div>
                                             </c:forEach>
                                          </div>
                                       </div>
                                       </c:if>
                                       
                                       <c:if test="${not empty profumo.noteCuore}">
                                       <div class="pyramid-visual-level">
                                          <h4 class="level-title"><span>NOTE DI CUORE <span class="info-tooltip"><i class="fa-solid fa-circle-info info-icon"></i><span class="tooltip-text" style="font-weight: normal; text-transform: none; font-size: 0.85rem;">Le note di cuore formano il nucleo della fragranza. Emergono dopo le note di testa e durano 2-4 ore.</span></span></span></h4>
                                          <div class="level-ingredients">
                                             <c:forEach items="${profumo.noteCuore}" var="nota">
                                                <div class="ingredient-card"><img src="${nota.iconaPrincipale}" alt="${nota.nome}"><span>${nota.nome}</span></div>
                                             </c:forEach>
                                          </div>
                                       </div>
                                       </c:if>
                                       
                                       <c:if test="${not empty profumo.noteFondo}">
                                       <div class="pyramid-visual-level">
                                          <h4 class="level-title"><span>NOTE DI BASE <span class="info-tooltip"><i class="fa-solid fa-circle-info info-icon"></i><span class="tooltip-text" style="font-weight: normal; text-transform: none; font-size: 0.85rem;">Le note di base sono le fondamenta della fragranza. Sono le più ricche e persistono per ore (o giorni).</span></span></span></h4>
                                          <div class="level-ingredients">
                                             <c:forEach items="${profumo.noteFondo}" var="nota">
                                                <div class="ingredient-card"><img src="${nota.iconaPrincipale}" alt="${nota.nome}"><span>${nota.nome}</span></div>
                                             </c:forEach>
                                          </div>
                                       </div>
                                       </c:if>
                                   </c:otherwise>
                               </c:choose>
                          </div>
                      </div>
                    <!-- COLONNA DESTRA: ACCORDI -->
                    <div class="tab-half">
                        <h3 class="tab-section-title">Accordi Principali</h3>
                        
                          <div class="accords-container">
                              <c:forEach items="${profumo.accordi}" var="accordo">
                                  <div class="accord-row">
                                      <div class="accord-bar" style="color: ${accordo.coloreTesto}; background-color: ${accordo.coloreBarra}; opacity: 1; width: ${accordo.conteggioFragranze}%;">
                                          <span class="accord-text" style="text-transform: capitalize;">${accordo.nome}</span>
                                      </div>
                                  </div>
                              </c:forEach>
                          </div>

                      </div>
                  </div>
              </div>
                </div>
            </div>

            <!-- TAB PERFORMANCE -->
                                    <div id="tab-performance" class="tab-content" style="display: none;">
                <div class="community-stats-container" style="display: flex; flex-direction: column; gap: 20px; max-width: 800px; margin: -10px auto 0;">
                    <div class="community-stat-group">
                        <h5 class="stat-title" style="margin-top: 0; text-align: left; font-size: 1.1rem; margin-bottom: 15px; border-bottom: 1px solid #eee; padding-bottom: 5px;">Longevità<span class="info-tooltip"><i class="fa-solid fa-circle-info info-icon"></i><span class="tooltip-text">Indica quanto tempo il profumo rimane percettibile sulla pelle dopo l'applicazione.</span></span></h5>
                        <div style="display: inline-block; width: 100%;">
                            <div class="stat-cards-row" style="flex-wrap: nowrap; justify-content: flex-start; gap: 15px;">
                                <div class="stat-card" style="flex: 1;"><i class="fa-solid fa-battery-empty card-icon" style="color: #ccc;"></i><span class="card-title">Molto debole</span><span class="card-votes">306 voti</span></div>
                                <div class="stat-card" style="flex: 1;"><i class="fa-solid fa-battery-quarter card-icon" style="color: #e57373;"></i><span class="card-title">Debole</span><span class="card-votes">690 voti</span></div>
                                <div class="stat-card active-card" style="flex: 1;"><i class="fa-solid fa-battery-half card-icon" style="color: #ffb74d;"></i><span class="card-title">Moderata</span><span class="card-votes">1925 voti</span></div>
                                <div class="stat-card" style="flex: 1;"><i class="fa-solid fa-battery-three-quarters card-icon" style="color: #81c784;"></i><span class="card-title">Lunga</span><span class="card-votes">594 voti</span></div>
                                <div class="stat-card" style="flex: 1;"><i class="fa-solid fa-battery-full card-icon" style="color: #4caf50;"></i><span class="card-title">Eterna</span><span class="card-votes">128 voti</span></div>
                            </div>
                            <div class="stat-cards-slider-track">
                                <div class="stat-cards-slider-fill" style="width: 50%;"></div>
                            </div>
                        </div>
                    </div>
                    <div class="community-stat-group">
                        <h5 class="stat-title" style="margin-top: 0; text-align: left; font-size: 1.1rem; margin-bottom: 15px; border-bottom: 1px solid #eee; padding-bottom: 5px;">Proiezione <span class="info-tooltip"><i class="fa-solid fa-circle-info info-icon"></i><span class="tooltip-text">Indica la distanza a cui il profumo puÃ² essere percepito dalle altre persone attorno a te (scia).</span></span></h5>
                        <div class="stat-cards-row" style="flex-wrap: nowrap; justify-content: flex-start; gap: 15px;">
                            <div class="stat-card" style="flex: 1;">
                                <svg xmlns="http://www.w3.org/2000/svg" width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" class="card-icon" style="color: #e57373;"><path d="M12 20h.01"/><path d="M8.5 16.429a5 5 0 0 1 7 0" stroke="#c0c0c0"/><path d="M5 12.859a10 10 0 0 1 14 0" stroke="#c0c0c0"/><path d="M2 8.82a15 15 0 0 1 20 0" stroke="#c0c0c0"/></svg>
                                <span class="card-title">Intima</span><span class="card-votes">1051 voti</span>
                            </div>
                            <div class="stat-card active-card" style="flex: 1;">
                                <svg xmlns="http://www.w3.org/2000/svg" width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" class="card-icon" style="color: #ffb74d;"><path d="M12 20h.01"/><path d="M8.5 16.429a5 5 0 0 1 7 0"/><path d="M5 12.859a10 10 0 0 1 14 0" stroke="#c0c0c0"/><path d="M2 8.82a15 15 0 0 1 20 0" stroke="#c0c0c0"/></svg>
                                <span class="card-title">Moderata</span><span class="card-votes">2088 voti</span>
                            </div>
                            <div class="stat-card" style="flex: 1;">
                                <svg xmlns="http://www.w3.org/2000/svg" width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" class="card-icon" style="color: #81c784;"><path d="M12 20h.01"/><path d="M8.5 16.429a5 5 0 0 1 7 0"/><path d="M5 12.859a10 10 0 0 1 14 0"/><path d="M2 8.82a15 15 0 0 1 20 0" stroke="#c0c0c0"/></svg>
                                <span class="card-title">Forte</span><span class="card-votes">446 voti</span>
                            </div>
                            <div class="stat-card" style="flex: 1;">
                                <svg xmlns="http://www.w3.org/2000/svg" width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" class="card-icon" style="color: #4caf50;"><path d="M12 20h.01"/><path d="M8.5 16.429a5 5 0 0 1 7 0"/><path d="M5 12.859a10 10 0 0 1 14 0"/><path d="M2 8.82a15 15 0 0 1 20 0"/></svg>
                                <span class="card-title">Enorme</span><span class="card-votes">270 voti</span>
                            </div>
                        </div>
                    </div>
                    <div class="community-stat-group">
                        <h5 class="stat-title" style="margin-top: 0; text-align: left; font-size: 1.1rem; margin-bottom: 15px; border-bottom: 1px solid #eee; padding-bottom: 5px;">Target di Genere <span class="info-tooltip"><i class="fa-solid fa-circle-info info-icon"></i><span class="tooltip-text">Indica per quale genere il profumo Ã¨ maggiormente indicato secondo la community.</span></span></h5>
                        <div class="stat-cards-row" style="flex-wrap: nowrap; justify-content: flex-start; gap: 15px;">
                            <div class="stat-card" style="flex: 1;"><i class="fa-solid fa-venus card-icon" style="color: #f48fb1;"></i><span class="card-title" style="white-space: normal; text-align: center; font-size: 0.85em;">Femminile</span><span class="card-votes">182 voti</span></div>
                            <div class="stat-card" style="flex: 1;"><i class="fa-solid fa-venus card-icon" style="color: #f06292;"></i><span class="card-title" style="white-space: normal; text-align: center; font-size: 0.85em; line-height: 1.1;">Pi&ugrave; femminile</span><span class="card-votes">34 voti</span></div>
                            <div class="stat-card" style="flex: 1;"><i class="fa-solid fa-venus-mars card-icon" style="background: linear-gradient(135deg, #f48fb1 50%, #64b5f6 50%); -webkit-background-clip: text; -webkit-text-fill-color: transparent; display: inline-block;"></i><span class="card-title" style="white-space: normal; text-align: center; font-size: 0.85em;">Unisex</span><span class="card-votes">506 voti</span></div>
                            <div class="stat-card" style="flex: 1;"><i class="fa-solid fa-mars card-icon" style="color: #64b5f6;"></i><span class="card-title" style="white-space: normal; text-align: center; font-size: 0.85em; line-height: 1.1;">Pi&ugrave; maschile</span><span class="card-votes">48 voti</span></div>
                            <div class="stat-card active-card" style="flex: 1;"><i class="fa-solid fa-mars card-icon" style="color: #90caf9;"></i><span class="card-title">Maschile</span><span class="card-votes">2105 voti</span></div>
                          </div> <!-- Chiude stat-cards-row del Target di Genere -->
                      </div> <!-- Chiude community-stat-group del Target di Genere -->
                      
                      <div class="community-stat-group">
                          <h5 class="stat-title" style="margin-top: 0; text-align: left; font-size: 1.1rem; margin-bottom: 15px; border-bottom: 1px solid #eee; padding-bottom: 5px;">Prezzo <span class="info-tooltip"><i class="fa-solid fa-circle-info info-icon"></i><span class="tooltip-text">I dati fanno riferimento all'indice di bont&agrave; del rapporto qualit&agrave; prezzo.</span></span></h5>
                          <div class="stat-cards-row" style="flex-wrap: nowrap; justify-content: flex-start; gap: 15px;">
                              <div class="stat-card active-card" style="flex: 1;">
                                  <div class="card-icon" style="color: #b71c1c; display: flex; justify-content: center; gap: 0px; margin-bottom: 5px;">
                                      <svg fill="currentColor" viewBox="0 0 1024 1024" xmlns="http://www.w3.org/2000/svg" width="22" height="22" style="margin: 0 -2px;"><g id="SVGRepo_bgCarrier" stroke-width="0"></g><g id="SVGRepo_tracerCarrier" stroke-linecap="round" stroke-linejoin="round"></g><g id="SVGRepo_iconCarrier"><path d="M541.7 768v-45.3c46.3-2.4 81.5-15 108.7-37.8 27.2-22.8 40.8-53.1 40.8-88.2 0-37.8-11-65.7-35.3-83.4-24.6-20.1-59.8-35.4-111.6-45.3h-2.6V351.8c35.3 5.1 65.3 15 95.1 35.4l43.6-55.5c-43.6-27.9-89.9-42.9-138.8-45.3V256h-40.8v30.3c-40.8 2.4-76.3 15-103.5 37.8-27.2 22.8-40.8 53.1-40.8 88.2s11 63 35.3 80.7c21.7 17.7 59.8 32.7 108.7 42.9v118.5c-38.2-5.1-76.3-22.8-114.2-53.1l-48.9 53.1c48.9 40.5 103.5 63 163.3 68.1V768h41zm2.6-219.6c27.2 7.5 43.6 15 54.4 22.8 8.1 10.2 13.6 20.1 13.6 35.4s-5.5 25.2-19.1 35.4c-13.6 10.2-30.1 15-48.9 17.7V548.4zM449.2 440c-8.1-7.5-13.6-20.1-13.6-32.7 0-15 5.5-25.2 16.2-35.4 13.6-10.2 27.2-15 48.9-17.7v108.6c-27.2-7.8-43.4-15.3-51.5-22.8z"></path></g></svg><svg fill="currentColor" viewBox="0 0 1024 1024" xmlns="http://www.w3.org/2000/svg" width="22" height="22" style="margin: 0 -2px;"><g id="SVGRepo_bgCarrier" stroke-width="0"></g><g id="SVGRepo_tracerCarrier" stroke-linecap="round" stroke-linejoin="round"></g><g id="SVGRepo_iconCarrier"><path d="M541.7 768v-45.3c46.3-2.4 81.5-15 108.7-37.8 27.2-22.8 40.8-53.1 40.8-88.2 0-37.8-11-65.7-35.3-83.4-24.6-20.1-59.8-35.4-111.6-45.3h-2.6V351.8c35.3 5.1 65.3 15 95.1 35.4l43.6-55.5c-43.6-27.9-89.9-42.9-138.8-45.3V256h-40.8v30.3c-40.8 2.4-76.3 15-103.5 37.8-27.2 22.8-40.8 53.1-40.8 88.2s11 63 35.3 80.7c21.7 17.7 59.8 32.7 108.7 42.9v118.5c-38.2-5.1-76.3-22.8-114.2-53.1l-48.9 53.1c48.9 40.5 103.5 63 163.3 68.1V768h41zm2.6-219.6c27.2 7.5 43.6 15 54.4 22.8 8.1 10.2 13.6 20.1 13.6 35.4s-5.5 25.2-19.1 35.4c-13.6 10.2-30.1 15-48.9 17.7V548.4zM449.2 440c-8.1-7.5-13.6-20.1-13.6-32.7 0-15 5.5-25.2 16.2-35.4 13.6-10.2 27.2-15 48.9-17.7v108.6c-27.2-7.8-43.4-15.3-51.5-22.8z"></path></g></svg><svg fill="currentColor" viewBox="0 0 1024 1024" xmlns="http://www.w3.org/2000/svg" width="22" height="22" style="margin: 0 -2px;"><g id="SVGRepo_bgCarrier" stroke-width="0"></g><g id="SVGRepo_tracerCarrier" stroke-linecap="round" stroke-linejoin="round"></g><g id="SVGRepo_iconCarrier"><path d="M541.7 768v-45.3c46.3-2.4 81.5-15 108.7-37.8 27.2-22.8 40.8-53.1 40.8-88.2 0-37.8-11-65.7-35.3-83.4-24.6-20.1-59.8-35.4-111.6-45.3h-2.6V351.8c35.3 5.1 65.3 15 95.1 35.4l43.6-55.5c-43.6-27.9-89.9-42.9-138.8-45.3V256h-40.8v30.3c-40.8 2.4-76.3 15-103.5 37.8-27.2 22.8-40.8 53.1-40.8 88.2s11 63 35.3 80.7c21.7 17.7 59.8 32.7 108.7 42.9v118.5c-38.2-5.1-76.3-22.8-114.2-53.1l-48.9 53.1c48.9 40.5 103.5 63 163.3 68.1V768h41zm2.6-219.6c27.2 7.5 43.6 15 54.4 22.8 8.1 10.2 13.6 20.1 13.6 35.4s-5.5 25.2-19.1 35.4c-13.6 10.2-30.1 15-48.9 17.7V548.4zM449.2 440c-8.1-7.5-13.6-20.1-13.6-32.7 0-15 5.5-25.2 16.2-35.4 13.6-10.2 27.2-15 48.9-17.7v108.6c-27.2-7.8-43.4-15.3-51.5-22.8z"></path></g></svg><svg fill="currentColor" viewBox="0 0 1024 1024" xmlns="http://www.w3.org/2000/svg" width="22" height="22" style="margin: 0 -2px;"><g id="SVGRepo_bgCarrier" stroke-width="0"></g><g id="SVGRepo_tracerCarrier" stroke-linecap="round" stroke-linejoin="round"></g><g id="SVGRepo_iconCarrier"><path d="M541.7 768v-45.3c46.3-2.4 81.5-15 108.7-37.8 27.2-22.8 40.8-53.1 40.8-88.2 0-37.8-11-65.7-35.3-83.4-24.6-20.1-59.8-35.4-111.6-45.3h-2.6V351.8c35.3 5.1 65.3 15 95.1 35.4l43.6-55.5c-43.6-27.9-89.9-42.9-138.8-45.3V256h-40.8v30.3c-40.8 2.4-76.3 15-103.5 37.8-27.2 22.8-40.8 53.1-40.8 88.2s11 63 35.3 80.7c21.7 17.7 59.8 32.7 108.7 42.9v118.5c-38.2-5.1-76.3-22.8-114.2-53.1l-48.9 53.1c48.9 40.5 103.5 63 163.3 68.1V768h41zm2.6-219.6c27.2 7.5 43.6 15 54.4 22.8 8.1 10.2 13.6 20.1 13.6 35.4s-5.5 25.2-19.1 35.4c-13.6 10.2-30.1 15-48.9 17.7V548.4zM449.2 440c-8.1-7.5-13.6-20.1-13.6-32.7 0-15 5.5-25.2 16.2-35.4 13.6-10.2 27.2-15 48.9-17.7v108.6c-27.2-7.8-43.4-15.3-51.5-22.8z"></path></g></svg><svg fill="currentColor" viewBox="0 0 1024 1024" xmlns="http://www.w3.org/2000/svg" width="22" height="22" style="margin: 0 -2px;"><g id="SVGRepo_bgCarrier" stroke-width="0"></g><g id="SVGRepo_tracerCarrier" stroke-linecap="round" stroke-linejoin="round"></g><g id="SVGRepo_iconCarrier"><path d="M541.7 768v-45.3c46.3-2.4 81.5-15 108.7-37.8 27.2-22.8 40.8-53.1 40.8-88.2 0-37.8-11-65.7-35.3-83.4-24.6-20.1-59.8-35.4-111.6-45.3h-2.6V351.8c35.3 5.1 65.3 15 95.1 35.4l43.6-55.5c-43.6-27.9-89.9-42.9-138.8-45.3V256h-40.8v30.3c-40.8 2.4-76.3 15-103.5 37.8-27.2 22.8-40.8 53.1-40.8 88.2s11 63 35.3 80.7c21.7 17.7 59.8 32.7 108.7 42.9v118.5c-38.2-5.1-76.3-22.8-114.2-53.1l-48.9 53.1c48.9 40.5 103.5 63 163.3 68.1V768h41zm2.6-219.6c27.2 7.5 43.6 15 54.4 22.8 8.1 10.2 13.6 20.1 13.6 35.4s-5.5 25.2-19.1 35.4c-13.6 10.2-30.1 15-48.9 17.7V548.4zM449.2 440c-8.1-7.5-13.6-20.1-13.6-32.7 0-15 5.5-25.2 16.2-35.4 13.6-10.2 27.2-15 48.9-17.7v108.6c-27.2-7.8-43.4-15.3-51.5-22.8z"></path></g></svg>
                                  </div>
                                  <span class="card-title" style="font-size: 0.85rem;">Estremamente Sovrapprezzato</span><span class="card-votes">1136 voti</span>
                              </div>
                              <div class="stat-card" style="flex: 1;">
                                  <div class="card-icon" style="color: #f57c00; display: flex; justify-content: center; gap: 0px; margin-bottom: 5px;">
                                      <svg fill="currentColor" viewBox="0 0 1024 1024" xmlns="http://www.w3.org/2000/svg" width="22" height="22" style="margin: 0 -2px;"><g id="SVGRepo_bgCarrier" stroke-width="0"></g><g id="SVGRepo_tracerCarrier" stroke-linecap="round" stroke-linejoin="round"></g><g id="SVGRepo_iconCarrier"><path d="M541.7 768v-45.3c46.3-2.4 81.5-15 108.7-37.8 27.2-22.8 40.8-53.1 40.8-88.2 0-37.8-11-65.7-35.3-83.4-24.6-20.1-59.8-35.4-111.6-45.3h-2.6V351.8c35.3 5.1 65.3 15 95.1 35.4l43.6-55.5c-43.6-27.9-89.9-42.9-138.8-45.3V256h-40.8v30.3c-40.8 2.4-76.3 15-103.5 37.8-27.2 22.8-40.8 53.1-40.8 88.2s11 63 35.3 80.7c21.7 17.7 59.8 32.7 108.7 42.9v118.5c-38.2-5.1-76.3-22.8-114.2-53.1l-48.9 53.1c48.9 40.5 103.5 63 163.3 68.1V768h41zm2.6-219.6c27.2 7.5 43.6 15 54.4 22.8 8.1 10.2 13.6 20.1 13.6 35.4s-5.5 25.2-19.1 35.4c-13.6 10.2-30.1 15-48.9 17.7V548.4zM449.2 440c-8.1-7.5-13.6-20.1-13.6-32.7 0-15 5.5-25.2 16.2-35.4 13.6-10.2 27.2-15 48.9-17.7v108.6c-27.2-7.8-43.4-15.3-51.5-22.8z"></path></g></svg><svg fill="currentColor" viewBox="0 0 1024 1024" xmlns="http://www.w3.org/2000/svg" width="22" height="22" style="margin: 0 -2px;"><g id="SVGRepo_bgCarrier" stroke-width="0"></g><g id="SVGRepo_tracerCarrier" stroke-linecap="round" stroke-linejoin="round"></g><g id="SVGRepo_iconCarrier"><path d="M541.7 768v-45.3c46.3-2.4 81.5-15 108.7-37.8 27.2-22.8 40.8-53.1 40.8-88.2 0-37.8-11-65.7-35.3-83.4-24.6-20.1-59.8-35.4-111.6-45.3h-2.6V351.8c35.3 5.1 65.3 15 95.1 35.4l43.6-55.5c-43.6-27.9-89.9-42.9-138.8-45.3V256h-40.8v30.3c-40.8 2.4-76.3 15-103.5 37.8-27.2 22.8-40.8 53.1-40.8 88.2s11 63 35.3 80.7c21.7 17.7 59.8 32.7 108.7 42.9v118.5c-38.2-5.1-76.3-22.8-114.2-53.1l-48.9 53.1c48.9 40.5 103.5 63 163.3 68.1V768h41zm2.6-219.6c27.2 7.5 43.6 15 54.4 22.8 8.1 10.2 13.6 20.1 13.6 35.4s-5.5 25.2-19.1 35.4c-13.6 10.2-30.1 15-48.9 17.7V548.4zM449.2 440c-8.1-7.5-13.6-20.1-13.6-32.7 0-15 5.5-25.2 16.2-35.4 13.6-10.2 27.2-15 48.9-17.7v108.6c-27.2-7.8-43.4-15.3-51.5-22.8z"></path></g></svg><svg fill="currentColor" viewBox="0 0 1024 1024" xmlns="http://www.w3.org/2000/svg" width="22" height="22" style="margin: 0 -2px;"><g id="SVGRepo_bgCarrier" stroke-width="0"></g><g id="SVGRepo_tracerCarrier" stroke-linecap="round" stroke-linejoin="round"></g><g id="SVGRepo_iconCarrier"><path d="M541.7 768v-45.3c46.3-2.4 81.5-15 108.7-37.8 27.2-22.8 40.8-53.1 40.8-88.2 0-37.8-11-65.7-35.3-83.4-24.6-20.1-59.8-35.4-111.6-45.3h-2.6V351.8c35.3 5.1 65.3 15 95.1 35.4l43.6-55.5c-43.6-27.9-89.9-42.9-138.8-45.3V256h-40.8v30.3c-40.8 2.4-76.3 15-103.5 37.8-27.2 22.8-40.8 53.1-40.8 88.2s11 63 35.3 80.7c21.7 17.7 59.8 32.7 108.7 42.9v118.5c-38.2-5.1-76.3-22.8-114.2-53.1l-48.9 53.1c48.9 40.5 103.5 63 163.3 68.1V768h41zm2.6-219.6c27.2 7.5 43.6 15 54.4 22.8 8.1 10.2 13.6 20.1 13.6 35.4s-5.5 25.2-19.1 35.4c-13.6 10.2-30.1 15-48.9 17.7V548.4zM449.2 440c-8.1-7.5-13.6-20.1-13.6-32.7 0-15 5.5-25.2 16.2-35.4 13.6-10.2 27.2-15 48.9-17.7v108.6c-27.2-7.8-43.4-15.3-51.5-22.8z"></path></g></svg><svg fill="currentColor" viewBox="0 0 1024 1024" xmlns="http://www.w3.org/2000/svg" width="22" height="22" style="margin: 0 -2px;"><g id="SVGRepo_bgCarrier" stroke-width="0"></g><g id="SVGRepo_tracerCarrier" stroke-linecap="round" stroke-linejoin="round"></g><g id="SVGRepo_iconCarrier"><path d="M541.7 768v-45.3c46.3-2.4 81.5-15 108.7-37.8 27.2-22.8 40.8-53.1 40.8-88.2 0-37.8-11-65.7-35.3-83.4-24.6-20.1-59.8-35.4-111.6-45.3h-2.6V351.8c35.3 5.1 65.3 15 95.1 35.4l43.6-55.5c-43.6-27.9-89.9-42.9-138.8-45.3V256h-40.8v30.3c-40.8 2.4-76.3 15-103.5 37.8-27.2 22.8-40.8 53.1-40.8 88.2s11 63 35.3 80.7c21.7 17.7 59.8 32.7 108.7 42.9v118.5c-38.2-5.1-76.3-22.8-114.2-53.1l-48.9 53.1c48.9 40.5 103.5 63 163.3 68.1V768h41zm2.6-219.6c27.2 7.5 43.6 15 54.4 22.8 8.1 10.2 13.6 20.1 13.6 35.4s-5.5 25.2-19.1 35.4c-13.6 10.2-30.1 15-48.9 17.7V548.4zM449.2 440c-8.1-7.5-13.6-20.1-13.6-32.7 0-15 5.5-25.2 16.2-35.4 13.6-10.2 27.2-15 48.9-17.7v108.6c-27.2-7.8-43.4-15.3-51.5-22.8z"></path></g></svg>
                                  </div>
                                  <span class="card-title" style="font-size: 0.85rem;">Sovrapprezzato</span><span class="card-votes">717 voti</span>
                              </div>
                              <div class="stat-card" style="flex: 1;">
                                  <div class="card-icon" style="color: #fbc02d; display: flex; justify-content: center; gap: 0px; margin-bottom: 5px;">
                                      <svg fill="currentColor" viewBox="0 0 1024 1024" xmlns="http://www.w3.org/2000/svg" width="22" height="22" style="margin: 0 -2px;"><g id="SVGRepo_bgCarrier" stroke-width="0"></g><g id="SVGRepo_tracerCarrier" stroke-linecap="round" stroke-linejoin="round"></g><g id="SVGRepo_iconCarrier"><path d="M541.7 768v-45.3c46.3-2.4 81.5-15 108.7-37.8 27.2-22.8 40.8-53.1 40.8-88.2 0-37.8-11-65.7-35.3-83.4-24.6-20.1-59.8-35.4-111.6-45.3h-2.6V351.8c35.3 5.1 65.3 15 95.1 35.4l43.6-55.5c-43.6-27.9-89.9-42.9-138.8-45.3V256h-40.8v30.3c-40.8 2.4-76.3 15-103.5 37.8-27.2 22.8-40.8 53.1-40.8 88.2s11 63 35.3 80.7c21.7 17.7 59.8 32.7 108.7 42.9v118.5c-38.2-5.1-76.3-22.8-114.2-53.1l-48.9 53.1c48.9 40.5 103.5 63 163.3 68.1V768h41zm2.6-219.6c27.2 7.5 43.6 15 54.4 22.8 8.1 10.2 13.6 20.1 13.6 35.4s-5.5 25.2-19.1 35.4c-13.6 10.2-30.1 15-48.9 17.7V548.4zM449.2 440c-8.1-7.5-13.6-20.1-13.6-32.7 0-15 5.5-25.2 16.2-35.4 13.6-10.2 27.2-15 48.9-17.7v108.6c-27.2-7.8-43.4-15.3-51.5-22.8z"></path></g></svg><svg fill="currentColor" viewBox="0 0 1024 1024" xmlns="http://www.w3.org/2000/svg" width="22" height="22" style="margin: 0 -2px;"><g id="SVGRepo_bgCarrier" stroke-width="0"></g><g id="SVGRepo_tracerCarrier" stroke-linecap="round" stroke-linejoin="round"></g><g id="SVGRepo_iconCarrier"><path d="M541.7 768v-45.3c46.3-2.4 81.5-15 108.7-37.8 27.2-22.8 40.8-53.1 40.8-88.2 0-37.8-11-65.7-35.3-83.4-24.6-20.1-59.8-35.4-111.6-45.3h-2.6V351.8c35.3 5.1 65.3 15 95.1 35.4l43.6-55.5c-43.6-27.9-89.9-42.9-138.8-45.3V256h-40.8v30.3c-40.8 2.4-76.3 15-103.5 37.8-27.2 22.8-40.8 53.1-40.8 88.2s11 63 35.3 80.7c21.7 17.7 59.8 32.7 108.7 42.9v118.5c-38.2-5.1-76.3-22.8-114.2-53.1l-48.9 53.1c48.9 40.5 103.5 63 163.3 68.1V768h41zm2.6-219.6c27.2 7.5 43.6 15 54.4 22.8 8.1 10.2 13.6 20.1 13.6 35.4s-5.5 25.2-19.1 35.4c-13.6 10.2-30.1 15-48.9 17.7V548.4zM449.2 440c-8.1-7.5-13.6-20.1-13.6-32.7 0-15 5.5-25.2 16.2-35.4 13.6-10.2 27.2-15 48.9-17.7v108.6c-27.2-7.8-43.4-15.3-51.5-22.8z"></path></g></svg><svg fill="currentColor" viewBox="0 0 1024 1024" xmlns="http://www.w3.org/2000/svg" width="22" height="22" style="margin: 0 -2px;"><g id="SVGRepo_bgCarrier" stroke-width="0"></g><g id="SVGRepo_tracerCarrier" stroke-linecap="round" stroke-linejoin="round"></g><g id="SVGRepo_iconCarrier"><path d="M541.7 768v-45.3c46.3-2.4 81.5-15 108.7-37.8 27.2-22.8 40.8-53.1 40.8-88.2 0-37.8-11-65.7-35.3-83.4-24.6-20.1-59.8-35.4-111.6-45.3h-2.6V351.8c35.3 5.1 65.3 15 95.1 35.4l43.6-55.5c-43.6-27.9-89.9-42.9-138.8-45.3V256h-40.8v30.3c-40.8 2.4-76.3 15-103.5 37.8-27.2 22.8-40.8 53.1-40.8 88.2s11 63 35.3 80.7c21.7 17.7 59.8 32.7 108.7 42.9v118.5c-38.2-5.1-76.3-22.8-114.2-53.1l-48.9 53.1c48.9 40.5 103.5 63 163.3 68.1V768h41zm2.6-219.6c27.2 7.5 43.6 15 54.4 22.8 8.1 10.2 13.6 20.1 13.6 35.4s-5.5 25.2-19.1 35.4c-13.6 10.2-30.1 15-48.9 17.7V548.4zM449.2 440c-8.1-7.5-13.6-20.1-13.6-32.7 0-15 5.5-25.2 16.2-35.4 13.6-10.2 27.2-15 48.9-17.7v108.6c-27.2-7.8-43.4-15.3-51.5-22.8z"></path></g></svg>
                                  </div>
                                  <span class="card-title" style="font-size: 0.85rem;">Giusto</span><span class="card-votes">335 voti</span>
                              </div>
                              <div class="stat-card" style="flex: 1;">
                                  <div class="card-icon" style="color: #81c784; display: flex; justify-content: center; gap: 0px; margin-bottom: 5px;">
                                      <svg fill="currentColor" viewBox="0 0 1024 1024" xmlns="http://www.w3.org/2000/svg" width="22" height="22" style="margin: 0 -2px;"><g id="SVGRepo_bgCarrier" stroke-width="0"></g><g id="SVGRepo_tracerCarrier" stroke-linecap="round" stroke-linejoin="round"></g><g id="SVGRepo_iconCarrier"><path d="M541.7 768v-45.3c46.3-2.4 81.5-15 108.7-37.8 27.2-22.8 40.8-53.1 40.8-88.2 0-37.8-11-65.7-35.3-83.4-24.6-20.1-59.8-35.4-111.6-45.3h-2.6V351.8c35.3 5.1 65.3 15 95.1 35.4l43.6-55.5c-43.6-27.9-89.9-42.9-138.8-45.3V256h-40.8v30.3c-40.8 2.4-76.3 15-103.5 37.8-27.2 22.8-40.8 53.1-40.8 88.2s11 63 35.3 80.7c21.7 17.7 59.8 32.7 108.7 42.9v118.5c-38.2-5.1-76.3-22.8-114.2-53.1l-48.9 53.1c48.9 40.5 103.5 63 163.3 68.1V768h41zm2.6-219.6c27.2 7.5 43.6 15 54.4 22.8 8.1 10.2 13.6 20.1 13.6 35.4s-5.5 25.2-19.1 35.4c-13.6 10.2-30.1 15-48.9 17.7V548.4zM449.2 440c-8.1-7.5-13.6-20.1-13.6-32.7 0-15 5.5-25.2 16.2-35.4 13.6-10.2 27.2-15 48.9-17.7v108.6c-27.2-7.8-43.4-15.3-51.5-22.8z"></path></g></svg><svg fill="currentColor" viewBox="0 0 1024 1024" xmlns="http://www.w3.org/2000/svg" width="22" height="22" style="margin: 0 -2px;"><g id="SVGRepo_bgCarrier" stroke-width="0"></g><g id="SVGRepo_tracerCarrier" stroke-linecap="round" stroke-linejoin="round"></g><g id="SVGRepo_iconCarrier"><path d="M541.7 768v-45.3c46.3-2.4 81.5-15 108.7-37.8 27.2-22.8 40.8-53.1 40.8-88.2 0-37.8-11-65.7-35.3-83.4-24.6-20.1-59.8-35.4-111.6-45.3h-2.6V351.8c35.3 5.1 65.3 15 95.1 35.4l43.6-55.5c-43.6-27.9-89.9-42.9-138.8-45.3V256h-40.8v30.3c-40.8 2.4-76.3 15-103.5 37.8-27.2 22.8-40.8 53.1-40.8 88.2s11 63 35.3 80.7c21.7 17.7 59.8 32.7 108.7 42.9v118.5c-38.2-5.1-76.3-22.8-114.2-53.1l-48.9 53.1c48.9 40.5 103.5 63 163.3 68.1V768h41zm2.6-219.6c27.2 7.5 43.6 15 54.4 22.8 8.1 10.2 13.6 20.1 13.6 35.4s-5.5 25.2-19.1 35.4c-13.6 10.2-30.1 15-48.9 17.7V548.4zM449.2 440c-8.1-7.5-13.6-20.1-13.6-32.7 0-15 5.5-25.2 16.2-35.4 13.6-10.2 27.2-15 48.9-17.7v108.6c-27.2-7.8-43.4-15.3-51.5-22.8z"></path></g></svg>
                                  </div>
                                  <span class="card-title" style="font-size: 0.85rem;">Buon Prezzo</span><span class="card-votes">67 voti</span>
                              </div>
                              <div class="stat-card" style="flex: 1;">
                                  <div class="card-icon" style="color: #388e3c; display: flex; justify-content: center; gap: 0px; margin-bottom: 5px;">
                                      <svg fill="currentColor" viewBox="0 0 1024 1024" xmlns="http://www.w3.org/2000/svg" width="22" height="22" style="margin: 0 -2px;"><g id="SVGRepo_bgCarrier" stroke-width="0"></g><g id="SVGRepo_tracerCarrier" stroke-linecap="round" stroke-linejoin="round"></g><g id="SVGRepo_iconCarrier"><path d="M541.7 768v-45.3c46.3-2.4 81.5-15 108.7-37.8 27.2-22.8 40.8-53.1 40.8-88.2 0-37.8-11-65.7-35.3-83.4-24.6-20.1-59.8-35.4-111.6-45.3h-2.6V351.8c35.3 5.1 65.3 15 95.1 35.4l43.6-55.5c-43.6-27.9-89.9-42.9-138.8-45.3V256h-40.8v30.3c-40.8 2.4-76.3 15-103.5 37.8-27.2 22.8-40.8 53.1-40.8 88.2s11 63 35.3 80.7c21.7 17.7 59.8 32.7 108.7 42.9v118.5c-38.2-5.1-76.3-22.8-114.2-53.1l-48.9 53.1c48.9 40.5 103.5 63 163.3 68.1V768h41zm2.6-219.6c27.2 7.5 43.6 15 54.4 22.8 8.1 10.2 13.6 20.1 13.6 35.4s-5.5 25.2-19.1 35.4c-13.6 10.2-30.1 15-48.9 17.7V548.4zM449.2 440c-8.1-7.5-13.6-20.1-13.6-32.7 0-15 5.5-25.2 16.2-35.4 13.6-10.2 27.2-15 48.9-17.7v108.6c-27.2-7.8-43.4-15.3-51.5-22.8z"></path></g></svg>
                                  </div>
                                  <span class="card-title" style="font-size: 0.85rem;">Ottimo Prezzo</span><span class="card-votes">46 voti</span>
                              </div>
                          </div>
                      </div>
                  </div> <!-- chiude community-stats-container -->
              </div> <!-- chiude tab-performance -->
              
              <!-- TAB QUANDO INDOSSARLO -->

                    
            <div id="tab-quando" class="tab-content" style="display: none;">
                <div class="fragrantica-stats-container" style="justify-content: space-around; max-width: 800px; margin: -10px auto 0; overflow: visible;">
                    <div class="stat-column"><i class="fa-solid fa-snowflake stat-icon" style="color: #9bbcd0;"></i><span class="stat-label">inverno</span><div class="progress-track"><div class="progress-fill" style="width: 10%; background-color: #9bbcd0;"></div></div><span class="stat-votes" style="color: #9bbcd0;">362 voti</span></div>
                    <div class="stat-column"><i class="fa-solid fa-leaf stat-icon" style="color: #a8bfa1;"></i><span class="stat-label">primavera</span><div class="progress-track"><div class="progress-fill" style="width: 79%; background-color: #a8bfa1;"></div></div><span class="stat-votes" style="color: #a8bfa1;">2.7k voti</span></div>
                    <div class="stat-column"><i class="fa-solid fa-umbrella-beach stat-icon" style="color: #d99c8b; "></i><span class="stat-label">estate</span><div class="progress-track"><div class="progress-fill" style="width: 100%; background-color: #d99c8b;"></div></div><span class="stat-votes" style="color: #d99c8b;">3.4k voti</span></div>
                    <div class="stat-column"><i class="fa-brands fa-canadian-maple-leaf stat-icon" style="color: #d5b279;"></i><span class="stat-label">autunno</span><div class="progress-track"><div class="progress-fill" style="width: 25%; background-color: #d5b279;"></div></div><span class="stat-votes" style="color: #d5b279;">881 voti</span></div>
                    <div class="stat-spacer" style="width: 1px; background-color: #e0e0e0; margin: 0 30px;"></div>
                    <div class="stat-column"><i class="fa-solid fa-sun stat-icon" style="color: #e0bd70; "></i><span class="stat-label">giorno</span><div class="progress-track"><div class="progress-fill" style="width: 100%; background-color: #e0bd70;"></div></div><span class="stat-votes" style="color: #e0bd70;">3.1k voti</span></div>
                    <div class="stat-column"><i class="fa-solid fa-moon stat-icon" style="color: #82909e;"></i><span class="stat-label">notte</span><div class="progress-track"><div class="progress-fill" style="width: 29%; background-color: #82909e;"></div></div><span class="stat-votes" style="color: #82909e;">950 voti</span></div>
                </div>
            </div>

            



<!-- TAB PRO E CONTRO -->
            <div id="tab-pro-contro" class="tab-content" style="display: none;">
<div class="community-stats-container" style="display: flex; flex-direction: column; gap: 20px; max-width: 800px; margin: -10px auto 0;">
<div class="community-stat-group" style="margin-bottom: 30px; margin-top: 0px;">
                      <h5 class="stat-title" style="margin-top: 0; text-align: left; font-size: 1.1rem; margin-bottom: 15px; border-bottom: 1px solid #eee; padding-bottom: 5px;">Apprezzamenti <span class="info-tooltip"><i class="fa-solid fa-circle-info info-icon"></i><span class="tooltip-text">Questi rappresentano i voti di apprezzamento degli utenti</span></span></h5>
                      
                      <div class="fragrantica-stats-container" style="justify-content: space-around; max-width: 800px; margin: -10px auto 0; overflow: visible;">
                          <!-- Colonna 1: Lo amo -->
                          <div class="stat-column winner">
                              <svg viewBox="0 0 128 128" fill="currentColor" class="stat-icon" style="color: #f44336; width: 44px; height: 44px; margin: 0 auto 10px; filter: drop-shadow(0px 4px 6px rgba(244, 67, 54, 0.4));">
                                  <path d="M109.2,18.8C84-6.3,43.6-6.3,18.8,18.8c-25.1,25.1-25.1,65.6,0,90.3c25.1,25.1,65.6,25.1,90.3,0 C134.3,84.4,134.3,43.6,109.2,18.8z M102.3,102.3c-20.9,20.9-55.4,21.3-76.2,0C5.2,81.5,5.2,47,26.1,25.7 c20.9-20.9,55.4-20.9,76.7,0C123.2,47,123.2,81,102.3,102.3z"></path>
                                  <path d="M90,72.5c-1.7-0.9-3.8,0-4.7,1.7c-3.4,8.1-11.8,13.2-20.7,13.2c-0.3,0-0.6,0-0.6,0 c-9,0-17.6-5.1-21-13.2c-0.9-1.7-3.1-2.6-4.8-1.7c-1.7,0.9-2.4,2.8-1.6,4.9C41.3,87.9,52,94.7,64,94.7c0,0,0.1,0,0.2,0 c12.4,0,22.9-6.6,27.6-17.3C92.6,75.3,91.7,73.4,90,72.5z"></path>
                                  <path d="M44,60.5l2.1,2.1l2.1-2.1c8.1-7.2,13.2-11.9,13.2-17.5c0-4.7-3.8-8.5-8.5-8.5c-2.6,0-5.1,1.3-6.8,3.4 c-1.7-2.1-4.3-3.4-6.8-3.4c-4.7,0-8.5,3.8-8.5,8.5C30.8,49,35.9,53.7,44,60.5z"></path>
                                  <path d="M88.7,34.5c-2.6,0-5.1,1.3-6.8,3.4c-1.7-2.1-4.3-3.4-6.8-3.4c-4.7,0-8.5,3.8-8.5,8.5 c0,6,5.1,10.6,13.2,17.5l2.1,2.1l2.1-2.1c8.1-7.2,13.2-11.9,13.2-17.5C97.2,38.4,93.4,34.5,88.7,34.5z"></path>
                              </svg>
                              <span class="stat-label">Lo amo</span>
                              <div class="progress-track" style="margin-top: 5px;"><div class="progress-fill" style="width: 47.5%; background-color: #f44336;"></div></div>
                              <span class="stat-votes" style="color: #f44336;">3.9k voti</span>
                          </div>
                          
                          <!-- Colonna 2: Mi piace -->
                          <div class="stat-column">
                              <svg viewBox="0 0 128 128" fill="currentColor" class="stat-icon" style="color: #e91e63; width: 36px; height: 36px; margin: 0 auto 10px;">
                                  <path d="M109.2,18.8C84-6.3,43.6-6.3,18.8,18.8c-25.1,25.1-25.1,65.6,0,90.3c25.1,25.1,65.6,25.1,90.3,0 C134.3,84.4,134.3,43.6,109.2,18.8z M102.3,102.3c-20.9,20.9-55.4,21.3-76.2,0C5.2,81.5,5.2,47,26.1,25.7 c20.9-20.9,55.4-20.9,76.7,0C123.2,47,123.2,81,102.3,102.3z"></path>
                                  <circle cx="46.5" cy="47" r="7.7"></circle>
                                  <circle cx="81.5" cy="47" r="7.7"></circle>
                                  <path d="M90,72.5c-1.7-0.9-3.8,0-4.7,1.7c-3.4,8.1-11.8,13.2-20.7,13.2c-0.3,0-0.6,0-0.6,0 c-9,0-17.6-5.1-21-13.2c-0.9-1.7-3.1-2.6-4.8-1.7c-1.7,0.9-2.4,2.8-1.6,4.9C41.3,87.9,52,94.7,64,94.7c0,0,0.1,0,0.2,0 c12.4,0,22.9-6.6,27.6-17.3C92.6,75.3,91.7,73.4,90,72.5z"></path>
                              </svg>
                              <span class="stat-label">Mi piace</span>
                              <div class="progress-track" style="margin-top: 5px;"><div class="progress-fill" style="width: 23.1%; background-color: #e91e63;"></div></div>
                              <span class="stat-votes" style="color: #e91e63;">1.9k voti</span>
                          </div>
                          
                          <!-- Colonna 3: Ok -->
                          <div class="stat-column">
                              <svg viewBox="0 0 128 128" fill="currentColor" class="stat-icon" style="color: #f48fb1; width: 36px; height: 36px; margin: 0 auto 10px;">
                                  <path d="M109.2,18.8C84-6.3,43.6-6.3,18.8,18.8c-25.1,25.1-25.1,65.6,0,90.3c25.1,25.1,65.6,25.1,90.3,0 C134.3,84.4,134.3,43.6,109.2,18.8z M102.3,102.3c-20.9,20.9-55.4,21.3-76.2,0C5.2,81.5,5.2,47,26.1,25.7 c20.9-20.9,55.4-20.9,76.7,0C123.2,47,123.2,81,102.3,102.3z"></path>
                                  <circle cx="46.5" cy="47" r="7.7"></circle>
                                  <circle cx="81.5" cy="47" r="7.7"></circle>
                                  <path d="M36.7,85.7c0,2.3,1.9,4.2,4.2,4.2h46.2c2.3,0,4.2-1.9,4.2-4.2c0-2.3-1.9-4.2-4.2-4.2H40.9 C38.6,81.5,36.7,83.4,36.7,85.7L36.7,85.7z"></path>
                              </svg>
                              <span class="stat-label">Ok</span>
                              <div class="progress-track" style="margin-top: 5px;"><div class="progress-fill" style="width: 10.8%; background-color: #f48fb1;"></div></div>
                              <span class="stat-votes" style="color: #f48fb1;">879 voti</span>
                          </div>
                          
                          <!-- Colonna 4: Non mi piace -->
                          <div class="stat-column">
                              <svg viewBox="0 0 128 128" fill="currentColor" class="stat-icon" style="color: #ad1457; width: 36px; height: 36px; margin: 0 auto 10px;">
                                  <path d="M109.2,18.8C84-6.3,43.6-6.3,18.8,18.8c-25.1,25.1-25.1,65.6,0,90.3c25.1,25.1,65.6,25.1,90.3,0 C134.3,84.4,134.3,43.6,109.2,18.8z M102.3,102.3c-20.9,20.9-55.4,21.3-76.2,0C5.2,81.5,5.2,47,26.1,25.7 c20.9-20.9,55.4-20.9,76.7,0C123.2,47,123.2,81,102.3,102.3z"></path>
                                  <circle cx="46.5" cy="47" r="7.7"></circle>
                                  <circle cx="81.5" cy="47" r="7.7"></circle>
                                  <path d="M90,94.3c-1.7,0.9-3.8,0-4.7-1.7c-3.4-8.1-11.8-13.2-20.7-13.2c-0.3,0-0.6,0-0.6,0 c-9,0-17.6,5.1-21,13.2c-0.9,1.7-3.1,2.6-4.8,1.7c-1.7-0.9-2.4-2.5-1.6-4.7c4.6-10.5,15.3-17,27.3-17c0,0,0.1,0,0.2,0 c12.4,0,22.9,6.4,27.6,17C92.6,91.8,91.7,93.5,90,94.3z"></path>
                              </svg>
                              <span class="stat-label">Non mi piace</span>
                              <div class="progress-track" style="margin-top: 5px;"><div class="progress-fill" style="width: 9.1%; background-color: #ad1457;"></div></div>
                              <span class="stat-votes" style="color: #ad1457;">740 voti</span>
                          </div>
                          
                          <!-- Colonna 5: Lo Odio -->
                          <div class="stat-column">
                              <svg viewBox="0 0 128 128" fill="currentColor" class="stat-icon" style="color: #9c27b0; width: 36px; height: 36px; margin: 0 auto 10px;">
                                  <path d="M109.2,18.8C84-6.3,43.6-6.3,18.8,18.8c-25.1,25.1-25.1,65.6,0,90.3c25.1,25.1,65.6,25.1,90.3,0 C134.3,84.4,134.3,43.6,109.2,18.8z M102.3,102.3c-20.9,20.9-55.4,21.3-76.2,0C5.2,81.5,5.2,47,26.1,25.7 c20.9-20.9,55.4-20.9,76.7,0C123.2,47,123.2,81,102.3,102.3z"></path>
                                  <path d="M64.2,72.7c-0.1,0-0.2,0-0.2,0c-12,0-22.7,6.5-27.3,17c-0.9,2.1-0.1,3.8,1.6,4.7c1.7,0.9,3.9,0,4.8-1.7 c3.4-8.1,12-13.2,21-13.2c0,0,0.3,0,0.6,0c8.9,0,17.3,5.1,20.7,13.2c0.9,1.7,3,2.6,4.7,1.7c1.7-0.9,2.6-2.5,1.8-4.7 C87.1,79,76.5,72.7,64.2,72.7z"></path>
                                  <path d="M92.2,32.1c-0.2,0-4.3,1.1-8.5,3.2c-4.4,2.2-9.6,6-9.9,11.7c0,0.1,0,0.3,0,0.4c0,4.3,3.5,7.7,7.7,7.7 c4.3,0,7.7-3.5,7.7-7.7c0-2-0.8-3.9-2.1-5.3c2.2-1.1,4.8-2,6.9-2.6c2.1-0.5,3.3-2.6,2.8-4.7C96.4,32.8,94.3,31.5,92.2,32.1z"></path>
                                  <path d="M38.7,47.4c0,4.3,3.5,7.7,7.7,7.7c4.3,0,7.7-3.5,7.7-7.7c0-0.1,0-0.3,0-0.4c-0.2-5.7-5.5-9.5-9.9-11.7 c-4.2-2.1-8.3-3.1-8.5-3.2c-2.1-0.5-4.2,0.7-4.7,2.8c-0.5,2.1,0.7,4.2,2.8,4.7c2.1,0.5,4.6,1.5,6.9,2.6 C39.5,43.5,38.7,45.4,38.7,47.4z"></path>
                              </svg>
                              <span class="stat-label">Lo Odio</span>
                              <div class="progress-track" style="margin-top: 5px;"><div class="progress-fill" style="width: 9.4%; background-color: #9c27b0;"></div></div>
                              <span class="stat-votes" style="color: #9c27b0;">765 voti</span>
                          </div>
                      </div>
                  </div>
                
                <div class="pros-cons-container" style="display: flex; gap: 20px; justify-content: center; max-width: 900px; margin: 0 auto; flex-wrap: wrap;">
                    <div class="pros-box" style="flex: 1; min-width: 250px; border-top: 3px solid #1a1a1a; padding-top: 20px;">
                        <h4 class="pros-cons-title" style="margin-bottom: 20px; font-size: 1.2rem;">MOTIVI PER AMARLO</h4>
                        <ul class="pros-list">
                            <li><i class="fa-solid fa-check" style="color: #4caf50;"></i> Ideale per l'estate</li>
                            <li><i class="fa-solid fa-check" style="color: #4caf50;"></i> Mix rinfrescante di agrumi e note marine</li>
                            <li><i class="fa-solid fa-check" style="color: #4caf50;"></i> Aroma fruttato-salato di alta qualitÃ </li>
                            <li><i class="fa-solid fa-check" style="color: #4caf50;"></i> Vera fragranza unisex</li>
                        </ul>
                    </div>
                    <div class="cons-box">
                        <h4 class="pros-cons-title" style="margin-bottom: 20px; font-size: 1.2rem;">PUNTI DI ATTENZIONE</h4>
                        <ul class="cons-list">
                            <li><i class="fa-solid fa-xmark text-brand-red"></i> Scia debole</li>
                            <li><i class="fa-solid fa-xmark text-brand-red"></i> Proiezione e longevitÃ  ridotte per il prezzo</li>
                            <li><i class="fa-solid fa-xmark text-brand-red"></i> Variazioni di performance tra i vari batch</li>
                        </ul>
                    </div>
                </div>
            </div>

            
              </div>
              <!-- TAB NASI PROFUMIERI -->
              <div id="tab-nasi" class="tab-content" style="display: none;">
                  
                  <div class="perfumer-cards-container" style="display: flex; justify-content: center; gap: 50px; flex-wrap: wrap;">
                      <c:forEach items="${profumo.profumieri}" var="profumiere">
                          <div class="perfumer-card" style="text-align: center;">
                              <img src="${profumiere.urlFoto}" alt="${profumiere.nome}" class="nose-img">
                              <div style="font-weight: bold; font-size: 1.2rem; font-family: 'Playfair Display', serif;">${profumiere.nome}</div>
                          </div>
                      </c:forEach>
                  </div>
              </div>

  <div id="imageLightbox" class="lightbox-modal">
      <span class="lightbox-close" onclick="closeLightbox()">&times;</span>
      <button class="lightbox-nav lightbox-prev" id="lightboxPrev" onclick="changeLightboxImage(-1)">&#10094;</button>
      <div class="lightbox-content-container">
          <img id="lightboxImage" class="lightbox-image" src="">
      </div>
      <button class="lightbox-nav lightbox-next" id="lightboxNext" onclick="changeLightboxImage(1)">&#10095;</button>
      <div class="lightbox-counter" id="lightboxCounter">1 / 2</div>
  </div>

<!-- CAROSELLO COLLEZIONE -->


  <c:if test="${not empty profumiCollezione}">
    <section class="collection-carousel-section">
        <h2 class="collection-carousel-title">Esplora la collezione <em class="text-brand-red-italic">${profumo.collezione}</em></h2>
        <div class="carousel-wrapper">
            <button class="carousel-nav carousel-prev" onclick="scrollCarousel(-1)">&#10094;</button>
            <div class="carousel-track" id="collectionCarousel">
                <c:forEach items="${profumiCollezione}" var="coll">
                    <c:set var="currentProfumo" value="${coll}" scope="request" />
                    
                    <c:set var="pMax" value="0" />
                    <c:forEach items="${coll.formati}" var="f">
                        <c:if test="${f.prezzo > pMax}"><c:set var="pMax" value="${f.prezzo}"/></c:if>
                    </c:forEach>
                    
                    <c:set var="currentProfumo" value="${coll}" scope="request" />
                    <jsp:include page="/include/card_prodotto.jsp">
                            <jsp:param name="id" value="${coll.idProfumo}" />
                            <jsp:param name="name" value="${coll.nome}" />
                            <jsp:param name="brand" value="${coll.nomeBrand}" />
                            <jsp:param name="price" value="${not empty coll.prezzoScontato ? coll.prezzoScontato : coll.prezzoMinimo}" />
                            <jsp:param name="priceMax" value="${pMax}" />
                            <jsp:param name="oldPrice" value="${not empty coll.prezzoScontato ? coll.prezzoMinimo : ''}" />
                            <jsp:param name="image" value="${pageContext.request.contextPath}/${coll.fotoPrincipale}" />
                            <jsp:param name="hoverImage" value="${coll.hoverImage}" />
                            <jsp:param name="rating" value="${coll.mediaVoti}" />
                            <jsp:param name="reviews" value="${coll.numeroVoti}" />
                            <jsp:param name="ml" value="${coll.formatoMl}" />
                            <jsp:param name="genere" value="${coll.genere}" />
                            <jsp:param name="format" value="${coll.concentrazione}" />
                        </jsp:include>
                </c:forEach>
            </div>
            <button class="carousel-nav carousel-next" onclick="scrollCarousel(1)">&#10095;</button>
        </div>
    </section>
</c:if>


<!-- SEZIONE STORIA BRAND -->
<section class="brand-story-section fade-in-section">
    <div class="brand-story-header" style="margin-bottom: 60px;">
        <p class="brand-story-subtitle">Scopri la storia</p>
        <h2 class="brand-story-title" itemprop="name">Chi &egrave; <c:out value="${brand != null ? brand.nome : profumo.nomeBrand}" /></h2>
      </div>
    <div class="brand-story-image-container" id="brandBannersContainer" style="position: relative;" data-brand-id="${brand != null ? brand.id : profumo.idMarchio}" data-ctx="${pageContext.request.contextPath}">
        <c:choose>
            <c:when test="${not empty brandBanners}">
                <c:forEach items="${brandBanners}" var="banner" varStatus="status">
                    <img alt="Brand story banner" src="${pageContext.request.contextPath}${banner}" class="brand-story-image brand-banner-slide ${status.first ? 'active' : ''}">
                </c:forEach>
            </c:when>
            <c:otherwise>
                <img alt="Brand story and heritage" src="${pageContext.request.contextPath}/images/banner-home.png" class="brand-story-image active" id="fallbackBrandBanner">
            </c:otherwise>
        </c:choose>
        <div class="brand-story-overlay"></div>
    </div>
    <div class="brand-story-content-box">
        <div class="brand-story-logo-circle">
            <img src="${brand != null && not empty brand.urlLogo ? brand.urlLogo : pageContext.request.contextPath += '/images/header/logo_profumeria_clear.png'}" alt="Brand Logo">
        </div>
        
        <div class="brand-story-meta">
            <span class="meta-item"><i class="fa-solid fa-bottle-droplet"></i> <c:out value="${brand != null ? brand.conteggioProfumi : 0}" /> prodotti</span>
            <span class="brand-story-meta-divider"></span>
            <span class="meta-item"><i class="fa-solid fa-earth-europe"></i> <span id="brandCountry"><c:out value="${brand != null ? brand.paese : 'Sconosciuto'}" /></span></span>
        </div>
        
        <style>#brandDescWrapper .read-more-content::after { background: linear-gradient(to bottom, rgba(255, 255, 255, 0), #ffffff); }</style>
              <div class="read-more-wrapper" id="brandDescWrapper" style="margin-top: 20px; margin-bottom: 30px; text-align: left;">
              <div class="read-more-content">
                  <div class="tech-description" style="font-size: 1.05rem; line-height: 1.8; color: var(--color-onyx, #222); font-family: 'Open Sans', sans-serif;">
                      <c:out value="${brand != null ? brand.descrizione : 'Scopri la storia di questo affascinante brand...'}" escapeXml="false" />
                  </div>
              </div>
              <button class="read-more-toggle" onclick="toggleReadMore('brandDescWrapper', this)">Leggi di pi&ugrave;</button>
          </div>
                <div class="brand-story-actions" style="margin-top: 30px;">
                <a href="${pageContext.request.contextPath}/catalogo?brand=${profumo.idMarchio}" class="brand-story-btn">Scopri di pi&ugrave; su <c:out value="${brand != null ? brand.nome : profumo.nomeBrand}" /></a>
            </div>
    </div>
</section>

<!-- CAROSELLO FRAGRANZE BRAND -->
<c:if test="${not empty profumiBrand}">
    <section class="collection-carousel-section fade-in-section" style="margin-top: 50px;">
        <h2 class="collection-carousel-title" style="margin-bottom: 5px;">Scopri altri profumi di <c:out value="${brand != null ? brand.nome : profumo.nomeBrand}" /></h2>
        <p class="collection-carousel-subtitle" style="text-align: center; margin-bottom: 20px;">Queste sono le fragranze pi&ugrave; apprezzate del brand.</p>
        
        <div class="carousel-wrapper" style="max-width: 1200px; margin: 0 auto; overflow: hidden; position: relative; padding: 15px 40px;">
            <button class="carousel-nav carousel-prev" onclick="scrollSimilarCarousel(-1)" style="left: 0;">&#10094;</button>
            
            <div class="carousel-track" id="similarCarouselTrack" style="display: flex; gap: 20px; overflow-x: auto; scrollbar-width: none; scroll-behavior: smooth;">
                <c:forEach var="pBrand" items="${profumiBrand}">
                    <c:set var="currentProfumo" value="${pBrand}" scope="request" />
                    
                    <c:set var="pMax" value="0" />
                    <c:forEach items="${pBrand.formati}" var="f">
                        <c:if test="${f.prezzo > pMax}"><c:set var="pMax" value="${f.prezzo}"/></c:if>
                    </c:forEach>
                    
                    <c:set var="currentProfumo" value="${pBrand}" scope="request" />
                    <jsp:include page="/include/card_prodotto.jsp">
                            <jsp:param name="id" value="${pBrand.idProfumo}" />
                            <jsp:param name="name" value="${pBrand.nome}" />
                            <jsp:param name="brand" value="${pBrand.nomeBrand}" />
                            <jsp:param name="price" value="${not empty pBrand.prezzoScontato ? pBrand.prezzoScontato : pBrand.prezzoMinimo}" />
                            <jsp:param name="priceMax" value="${pMax}" />
                            <jsp:param name="oldPrice" value="${not empty pBrand.prezzoScontato ? pBrand.prezzoMinimo : ''}" />
                            <jsp:param name="image" value="${pageContext.request.contextPath}/${pBrand.fotoPrincipale}" />
                            <jsp:param name="hoverImage" value="${pBrand.hoverImage}" />
                            <jsp:param name="rating" value="${pBrand.mediaVoti != null ? pBrand.mediaVoti : 4.5}" />
                            <jsp:param name="reviews" value="${pBrand.numeroVoti != null ? pBrand.numeroVoti : 12}" />
                            <jsp:param name="ml" value="${pBrand.formatoMl != null ? pBrand.formatoMl : 50}" />
                            <jsp:param name="genere" value="${pBrand.genere}" />
                    </jsp:include>
                </c:forEach>
            </div>
            
            <button class="carousel-nav carousel-next" onclick="scrollSimilarCarousel(1)" style="right: 0;">&#10095;</button>
        </div>
        
        <c:if test="${hasMoreBrandPerfumes}">
            <div class="brand-slider-header" style="text-align: center; margin-bottom: 25px; margin-top: 25px;">
                <a href="${pageContext.request.contextPath}/catalogo?brand=${profumo.idMarchio}" class="brand-story-btn" style="display: inline-block;">Scopri tutti i profumi di <c:out value="${profumo.nomeBrand}"/></a>
            </div>
        </c:if>
    </section>
</c:if>




  </main>



  <!-- MODALI ADDON -->
  
  <!-- MODALE GUIDA FORMATI -->
  <div id="modal-size" class="addon-modal">
    <div class="addon-modal-backdrop" onclick="closeAddonModal('modal-size')"></div>
    <div class="addon-modal-content">
      <div class="addon-modal-header">
        <h3>Guida ai Formati</h3>
        <button class="addon-modal-close" onclick="closeAddonModal('modal-size')"><i class="fa-solid fa-xmark"></i></button>
      </div>
      <div class="addon-modal-body">
        <p style="margin-bottom: 15px;">Scegli la quantit&agrave; ideale per te. Ecco una stima della durata dei nostri formati:</p>
        <table class="size-guide-table">
          <thead>
            <tr>
              <th>Formato</th>
              <th>Spruzzi (stima)</th>
              <th>Durata Media</th>
            </tr>
          </thead>
          <tbody>
            <tr>
              <td><strong>50 ML</strong></td>
              <td>~ 500</td>
              <td>2 - 3 Mesi</td>
            </tr>
            <tr>
              <td><strong>100 ML</strong></td>
              <td>~ 1000</td>
              <td>4 - 6 Mesi</td>
            </tr>
            <tr>
              <td><strong>250 ML</strong></td>
              <td>~ 2500</td>
              <td>10 - 12 Mesi</td>
            </tr>
            <tr>
              <td><strong>500 ML</strong></td>
              <td>~ 5000</td>
              <td>Oltre 1 anno</td>
            </tr>
          </tbody>
        </table>
      </div>
    </div>
  </div>

  <!-- MODALE CONFRONTA -->
  <div id="modal-compare" class="addon-modal">
    <div class="addon-modal-backdrop" onclick="closeAddonModal('modal-compare')"></div>
    <div class="addon-modal-content">
      <div class="addon-modal-header">
        <h3>Confronta Formati</h3>
        <button class="addon-modal-close" onclick="closeAddonModal('modal-compare')"><i class="fa-solid fa-xmark"></i></button>
      </div>
      <div class="addon-modal-body">
        <p>I formati pi&ugrave; grandi garantiscono un notevole risparmio sul costo al millilitro:</p>
        <ul style="line-height: 1.8; margin-top: 15px; padding-left: 20px;">
            <li><strong>50 ML:</strong> &euro; 4,40 / ml</li>
            <li><strong>100 ML:</strong> &euro; 3,20 / ml <span class="format-discount">(-27%)</span></li>
            <li><strong>250 ML:</strong> &euro; 1,98 / ml <span class="format-discount">(-55%)</span></li>
            <li><strong>500 ML:</strong> &euro; 1,69 / ml <span class="format-discount">(-61%)</span></li>
        </ul>
      </div>
    </div>
  </div>



  
        <!-- SEZIONE SLIDER BRAND -->
        <section class="trusted-brands-section reveal" style="margin-top: -50px; padding-top: 0;">
            <h2 class="section-title">I nostri brand</h2>
            <div class="trattino-divisorio"></div>
            <h3 class="trusted-brands-heading">Non soffermarti su ${profumo.nomeBrand}, scopri gli altri brand di cui siamo rivenditori ufficiali</h3>
            <div class="brand-wrapper">
                <div class="brand-slider" id="brand-slider" style="animation-duration: ${allBrands.size() * 2.5}s;">
                    <c:forEach begin="1" end="2">
                        <c:forEach items="${allBrands}" var="b">
                            <div class="brand-item" onclick="window.location.href='${pageContext.request.contextPath}/catalogo?brand=${b.id}'" style="cursor: pointer;">
                                <img src="${pageContext.request.contextPath}/${b.urlLogo}" alt="${b.nome}" class="brand-logo" draggable="false">
                                <span class="brand-name">${b.nome}</span>
                            </div>
                        </c:forEach>
                    </c:forEach>
                </div>
            </div>

            <div class="discover-all-brands-container">
                <a href="${pageContext.request.contextPath}/brands" class="discover-all-brands-btn">
                    <span class="btn-text">Scoprili tutti!</span>
                    <span class="btn-icon"><i class="fa-solid fa-arrow-right"></i></span>
                </a>
            </div>

        </section>

  <jsp:include page="/include/footer.jsp" />
  <script src="${pageContext.request.contextPath}/js/product-interactions.js"></script>

    <script>
        if (typeof contextPath === 'undefined') {
            var contextPath = "${pageContext.request.contextPath}";
        }
        

    </script>
    <script src="${pageContext.request.contextPath}/js/brand-slider.js"></script>


<script>
    // Inietta i dati JSON in variabili globali JS se disponibili
    const profumoStatsJSON = ${empty profumo.statisticheCommunity ? 'null' : profumo.statisticheCommunity};
    const profumoProControJSON = ${empty profumo.proEContro ? 'null' : profumo.proEContro};
</script>
<script src="${pageContext.request.contextPath}/js/product-stats.js"></script>


<script>
document.addEventListener("DOMContentLoaded", function() {
    const countryEl = document.getElementById("brandCountry");
    if(countryEl) {
        const text = countryEl.textContent.trim();
        const flags = {
            "Italia": "it",
            "Francia": "fr",
            "Regno Unito": "gb",
            "Stati Uniti": "us",
            "Spagna": "es",
            "Germania": "de",
            "Emirati Arabi Uniti": "ae",
            "Oman": "om",
            "Svizzera": "ch",
            "Svezia": "se"
        };
        if(flags[text]) {
            countryEl.innerHTML = text + " <img src='https://flagcdn.com/w20/" + flags[text] + ".png' alt='flag' style='width: 20px; vertical-align: middle; margin-left: 6px; margin-bottom: 2px; border-radius: 2px; box-shadow: 0 1px 3px rgba(0,0,0,0.1);'>";
        }
    }
});
</script>
<script>
    // Inizializza hover slideshow sulle card delle fragranze simili
    // Usa load event per essere sicuri che shop-interactions.js (defer) sia già eseguito
    window.addEventListener('load', function() {
        if (typeof window.initProductCardsHover === 'function') {
            window.initProductCardsHover();
        }
    });
</script>
</body>

</html>
