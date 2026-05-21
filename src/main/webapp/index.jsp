<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Profumeria G2 - Home</title>
    <!-- Bravissimo ad aver usato il contextPath qui! -->
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/home-theme.css">

</head>
<body>


    <jsp:include page="/include/header.jsp" />
    <main class="home-content">
        <section class="hero-banner">
            <div class="banner-content">
                <h2>Scopri l'essenza dell'esclusività</h2>
                <a href="#prodotti" class="btn-scopri">Esplora le Fragranze</a>
            </div>
        </section>
        <section class="site-description">
            <div class="description-container">
                <h2 class="section-title">La nostra filosofia</h2>
                <div class="trattino-divisorio"></div>
                <p>
                    Dal 1978, Profumeria G2 seleziona con passione le fragranze più esclusive e ricercate del panorama internazionale.
                    Non un semplice negozio, ma una vera e propria galleria olfattiva dove ogni profumo racconta una storia, evoca un ricordo
                    e svela la personalità di chi lo indossa. Lasciati guidare in un viaggio sensoriale unico alla scoperta della vera Arte Profumiera.
                </p>
            </div>
        </section>
        <section id="prodotti" class="featured-products">
            <h2 class="section-title">Prodotti in Evidenza</h2>
            <div class="trattino-divisorio"></div>

            <div class="products-grid">
                <jsp:include page="/include/card_prodotto.jsp" />
                <jsp:include page="/include/card_prodotto.jsp" />
                <jsp:include page="/include/card_prodotto.jsp" />
                <jsp:include page="/include/card_prodotto.jsp" />
                <jsp:include page="/include/card_prodotto.jsp" />
            </div>
        </section>
        <section class="trusted-brands-section">
            <h2 class="section-title">I nostri brand</h2>
            <div class="trattino-divisorio"></div>
            <h3 class="trusted-brands-heading">Scelti e approvati dai migliori marchi, tra cui —</h3>
            <div class="brand-wrapper">
                <div class="brand-slider" id="brand-slider">
                    <!-- I loghi verranno iniettati qui da JavaScript -->
                </div>
            </div>
        </section>
    </main>
    <script>
        var contextPath = "${pageContext.request.contextPath}";
    </script>
    <script src="${pageContext.request.contextPath}/js/brand-slider.js"></script>
    <jsp:include page="/include/footer.jsp" />

</body>
</html>