<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Profumeria G² - Home</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/global.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/footer.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/home.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/product_cards.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/brands.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/responsive.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/custom-modal.css">
</head>
<body>

    <jsp:include page="/include/header.jsp" />
    <main class="home-content">

        <%-- === HERO BANNER === --%>
        <section class="hero-banner">
            <div class="banner-content fade-in">
                <span class="hero-eyebrow">Profumeria G<sup>2</sup> - Dal 1978</span>
                <h2>Scopri l'essenza<br>dell'esclusivit&agrave;</h2>
                <p class="hero-subtitle">Un viaggio sensoriale attraverso le fragranze pi&ugrave; rare e raffinate del panorama internazionale.</p>
                <a href="#prodotti" class="btn-scopri">Esplora le Fragranze</a>
            </div>
            <a href="#filosofia" class="scroll-indicator" aria-label="Scorri in basso">
                <span class="scroll-text">Scopri</span>
                <span class="scroll-arrow">
                    <svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M7 13l5 5 5-5M7 6l5 5 5-5"/></svg>
                </span>
            </a>
        </section>

        <%-- === SEZIONE STATISTICHE === --%>
        <section class="brand-stats reveal">
            <div class="stats-container">
                <div class="stat-item">
                    <div class="stat-num-box">
                        <span class="stat-number">45</span><span class="stat-suffix">+</span>
                    </div>
                    <span class="stat-label">Anni di esperienza</span>
                </div>
                <div class="stat-item">
                    <div class="stat-num-box">
                        <span class="stat-number">2000</span><span class="stat-suffix">+</span>
                    </div>
                    <span class="stat-label">Fragranze selezionate</span>
                </div>
                <div class="stat-item">
                    <div class="stat-num-box">
                        <span class="stat-number">80</span><span class="stat-suffix">+</span>
                    </div>
                    <span class="stat-label">Maison partner</span>
                </div>
                <div class="stat-item">
                    <div class="stat-num-box">
                        <span class="stat-number" data-target="8000">0</span><span class="stat-suffix">+</span>
                    </div>
                    <span class="stat-label">Clienti soddisfatti</span>
                </div>
            </div>
        </section>

        <%-- === SEZIONE FILOSOFIA === --%>
        <section id="filosofia" class="site-description reveal">
            <div class="description-container">
                <h2 class="section-title">La nostra filosofia</h2>
                <div class="trattino-divisorio"></div>
                <p>
                    Dal 1978, Profumeria G<sup>2</sup> seleziona con passione le fragranze pi&ugrave; esclusive e ricercate del panorama internazionale.
                    Non un semplice negozio, ma una vera e propria galleria olfattiva dove ogni profumo racconta una storia, evoca un ricordo
                    e svela la personalit&agrave; di chi lo indossa. Lasciati guidare in un viaggio sensoriale unico alla scoperta della vera Arte Profumiera.
                </p>
            </div>
        </section>

        <%-- === SEZIONE LA NOSTRA PROFUMERIA === --%>
        <section class="boutique-showcase reveal">
            <div class="boutique-container">
                <h2 class="section-title">La nostra profumeria</h2>
                <div class="trattino-divisorio"></div>
                <p class="section-subtitle-description">
                    Un'oasi olfattiva di puro lusso. Ambienti curati nei minimi dettagli, dove marmi pregiati si fondono con arredi di alta sartorialit&agrave; e caldi dettagli metallici.
                </p>
                <div class="boutique-gallery">
                    <div class="boutique-card">
                        <div class="boutique-img-wrapper">
                            <img src="${pageContext.request.contextPath}/images/boutique/boutique_1.png" alt="L'Atelier Olfattivo">
                        </div>
                        <div class="boutique-info">
                            <h3>L'Atelier Olfattivo</h3>
                            <p>Il cuore della nostra profumeria, dedicato all'esplorazione guidata delle fragranze pi&ugrave; rare.</p>
                        </div>
                    </div>
                    <div class="boutique-card">
                        <div class="boutique-img-wrapper">
                            <img src="${pageContext.request.contextPath}/images/boutique/boutique_2.png" alt="Il Salotto Priv&eacute;">
                        </div>
                        <div class="boutique-info">
                            <h3>Il Salotto Priv&eacute;</h3>
                            <p>Uno spazio intimo e accogliente riservato alle consulenze olfattive personalizzate.</p>
                        </div>
                    </div>
                    <div class="boutique-card">
                        <div class="boutique-img-wrapper">
                            <img src="${pageContext.request.contextPath}/images/boutique/boutique_3.png" alt="La Galleria delle Essenze">
                        </div>
                        <div class="boutique-info">
                            <h3>La Galleria delle Essenze</h3>
                            <p>Un percorso espositivo simmetrico e suggestivo che celebra l'arte della profumeria.</p>
                        </div>
                    </div>
                </div>
            </div>
        </section>

        <%-- === SEZIONE FAMIGLIE OLFATTIVE === --%>
        <section class="olfactive-section reveal">
            <div class="olfactive-container">
                <h2 class="section-title">Famiglie Olfattive: l'anima del profumo</h2>
                <div class="trattino-divisorio"></div>

                <%-- Tab di navigazione --%>
                <ul class="olfactive-tabs">
                    <li class="tab-item active" data-family="agrumate">Agrumate</li>
                    <li class="tab-item" data-family="floreali">Floreali</li>
                    <li class="tab-item" data-family="legnose">Legnose</li>
                    <li class="tab-item" data-family="ambrate">Ambrate</li>
                    <li class="tab-item" data-family="acquatiche">Acquatiche</li>
                    <li class="tab-item" data-family="aromatiche">Aromatiche</li>
                    <li class="tab-item" data-family="gourmand">Gourmand</li>
                    <li class="tab-item" data-family="cuoiate">Cuoiate</li>
                </ul>

                <%-- Card principale con immagine e descrizione --%>
                <div class="olfactive-card">
                    <div class="olfactive-visual-side">
                        <div class="olfactive-burst-container">
                            <img id="olfactive-burst-image" src="${pageContext.request.contextPath}/images/olfactive/citrus_burst.png" alt="Famiglia Olfattiva">
                        </div>
                    </div>
                    <div class="olfactive-text-side">
                        <div class="olfactive-text-content">
                            <p class="olfactive-description" id="olfactive-desc">
                                Fresche, luminose e frizzanti: le note agrumate risvegliano i sensi con energia e vitalit&agrave;.
                            </p>
                            <a href="${pageContext.request.contextPath}/catalogo?famigliaOlfattiva=Agrumate" class="btn-olfactive-explore" id="olfactive-btn">
                                Tutti i Profumi Agrumati
                            </a>
                        </div>
                    </div>
                </div>

                <div class="olfactive-footer">
                    <a href="${pageContext.request.contextPath}/catalogo" class="btn-scopri-tutte">Scoprile Tutte</a>
                </div>
            </div>
        </section>

        <%-- === SEZIONE PROMO CAMPIONCINI === --%>
        <section class="promo-campioncini reveal">
            <div class="promo-container">
                <div class="promo-image-side">
                    <img src="${pageContext.request.contextPath}/images/promo_samples_red.png" alt="Promo Campioncini Omaggio">
                </div>
                <div class="promo-text-side">
                    <span class="promo-eyebrow">10 FRAGRANZE DA 2ML IN OMAGGIO</span>
                    <h2 class="promo-title">PROMO<br>CAMPIONCINI</h2>
                    <p class="promo-desc">
                        Pi&ugrave; di un acquisto, un vero viaggio olfattivo: Ricevi <strong>10 campioncini da 2ml in omaggio</strong>, per ogni ordine a partire da &euro;90.
                    </p>
                    <p class="promo-desc">
                        Sono esclusi gli ordini che comprendono solo campioncini.
                    </p>
                    <p class="promo-desc">
                        Inserisci nelle <strong>Note dell'ordine</strong> i campioncini che preferisci, ne inseriremo 5 tra le tue preferenze.
                    </p>
                </div>
            </div>
        </section>

        <%-- === PRODOTTI IN EVIDENZA (NOVITÀ) === --%>
        <section id="prodotti" class="featured-products reveal">
            <h2 class="section-title">Novit&agrave;</h2>
            <div class="trattino-divisorio"></div>

            <div class="carousel-wrapper" style="margin-top: 40px; padding: 0 15px;">
                <button class="carousel-nav carousel-prev">&#10094;</button>
                <div class="carousel-track" id="homeNovitaCarousel" style="gap: 20px;">
                    <c:forEach items="${novita}" var="p">
                        <c:set var="currentProfumo" value="${p}" scope="request" />
                        <jsp:include page="/include/card_prodotto.jsp">
                            <jsp:param name="id" value="${p.idProfumo}" />
                            <jsp:param name="name" value="${p.nome}" />
                            <jsp:param name="brand" value="${p.nomeBrand}" />
                            <jsp:param name="price" value="${not empty p.prezzoScontato ? p.prezzoScontato : p.prezzoMinimo}" />
                            <jsp:param name="oldPrice" value="${not empty p.prezzoScontato ? p.prezzoMinimo : ''}" />
                            <jsp:param name="image" value="${pageContext.request.contextPath}/${p.fotoPrincipale}" />
                            <jsp:param name="hoverImage" value="${not empty p.hoverImage ? p.hoverImage : ''}" />
                            <jsp:param name="rating" value="${not empty p.mediaVoti ? p.mediaVoti : 4.5}" />
                            <jsp:param name="reviews" value="${not empty p.numeroVoti ? p.numeroVoti : 12}" />
                            <jsp:param name="format" value="${p.concentrazione}" />
                            <jsp:param name="ml" value="${p.formatoMl}" />
                            <jsp:param name="genere" value="${p.genere}" />
                            <jsp:param name="badge" value="${p.famigliaPrincipale}" />
                        </jsp:include>
                    </c:forEach>
                </div>
                <button class="carousel-nav carousel-next">&#10095;</button>
            </div>
        </section>

        <%-- === SEZIONE BRAND === --%>
        <section class="trusted-brands-section reveal">
            <h2 class="section-title">I nostri brand</h2>
            <div class="trattino-divisorio"></div>
            <h3 class="trusted-brands-heading">Scelti e approvati dai migliori marchi, tra cui...</h3>
            <div class="brand-wrapper">
                <div class="brand-slider" id="brand-slider" style="animation-duration: ${allBrands.size() * 2.5}s;">
                    <c:forEach begin="1" end="2">
                        <c:forEach items="${allBrands}" var="b">
                            <div class="brand-item" tabindex="0" role="link" aria-label="Vai ai prodotti del brand ${b.nome}" onclick="window.location.href='${pageContext.request.contextPath}/catalogo?brandId=${b.id}'" onkeydown="if(event.key === 'Enter'){this.click();}" style="cursor: pointer;">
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

    </main>
    <script>
        var contextPath = "${pageContext.request.contextPath}";
    </script>
    <script src="${pageContext.request.contextPath}/js/olfactive-guide.js"></script>
    <jsp:include page="/include/footer.jsp" />

    <script src="${pageContext.request.contextPath}/js/custom-modal.js"></script>
    <c:if test="${not empty param.success}">
        <script>
            document.addEventListener("DOMContentLoaded", function() {
                let msg = "Operazione completata con successo!";
                let title = "Successo";
                if ("${param.success}" === "registered") {
                    title = "Benvenuto!";
                    msg = "Registrazione completata con successo.";
                } else if ("${param.success}" === "logged_in") {
                    title = "Bentornato!";
                    msg = "Accesso effettuato con successo.";
                }
                CustomModal.show({
                    icon: 'success',
                    title: title,
                    text: msg,
                    confirmButtonColor: 'var(--color-brown-red)'
                });
            });
        </script>
    </c:if>
</body>
</html>
