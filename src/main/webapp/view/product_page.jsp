<%--
  Created by IntelliJ IDEA.
  User: Giuseppe
  Date: 20/05/2026
  Time: 10:20
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
  <title>Prodotto</title>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <link rel="stylesheet" href="${pageContext.request.contextPath}/css/home-theme.css">
  <style>

    @media (max-width: 992px) {
      /* Il layout a due colonne diventa a colonna singola */
      .product-detail-container, .product-details-bottom {
        grid-template-columns: 1fr;
        gap: 40px;
      }

      /* Le miniature vanno sotto all'immagine principale nei tablet/telefoni */
      .product-gallery {
        flex-direction: column-reverse;
      }
      .thumbnail-list {
        flex-direction: row;
        width: 100%;
        justify-content: center;
      }
      .thumb { width: 70px; }
    }

  </style>
</head>
<body>
  <jsp:include page="/include/header.jsp" />
  <main class="product-page">

    <div class="breadcrumbs">
      <a href="${pageContext.request.contextPath}/">Home</a> /
      <a href="${pageContext.request.contextPath}/view/catalogo.jsp">Profumi</a> /
      <span>Eternal Vanille</span>
    </div>

    <div class="product-detail-container">

      <div class="product-gallery">
        <div class="thumbnail-list">
          <img src="${pageContext.request.contextPath}/images/profumo-base.jpg" class="thumb active" onclick="cambiaImmagine(this)">
          <img src="${pageContext.request.contextPath}/images/profumo-note.jpg" class="thumb" onclick="cambiaImmagine(this)">
          <img src="${pageContext.request.contextPath}/images/profumo-base.jpg" class="thumb" onclick="cambiaImmagine(this)">
        </div>
        <div class="main-image-container">
          <img id="mainImage" src="${pageContext.request.contextPath}/images/profumo-base.jpg" alt="Eternal Vanille" class="main-image">
        </div>
      </div>

      <div class="product-info">
        <h2 class="brand-name">Brand Lusso</h2>
        <h1 class="product-title">Eternal Vanille</h1>

        <div class="product-rating">
          <span class="stars">★★★★☆</span>
          <span class="rating-count">(24 recensioni)</span>
        </div>

        <p class="product-price">€ 150,00</p>

        <div class="product-options">
          <label for="formato">Seleziona il formato:</label>
          <select id="formato" name="formato">
            <option value="50">Eau de Parfum - 50 ML</option>
            <option value="100">Eau de Parfum - 100 ML (+ € 60,00)</option>
          </select>
        </div>

        <div class="purchase-action">
          <input type="number" value="1" min="1" max="10" class="qty-input" title="Quantità">
          <button class="btn-add-cart-large">Aggiungi al carrello</button>
        </div>

        <div class="shipping-info">
          <p>🚚 Spedizione gratuita per ordini superiori a 50€</p>
        </div>
      </div>
    </div>

    <div class="product-details-bottom">
      <div class="description-section">
        <h3>Descrizione del Prodotto</h3>
        <p>Una fragranza avvolgente e misteriosa. Le note dolci della vaniglia del Madagascar si fondono con accordi legnosi e ambrati, creando un sillage indimenticabile e profondamente lussuoso. Perfetta per chi ama lasciare il segno.</p>
      </div>

      <div class="olfactory-notes">
        <h3>Piramide Olfattiva</h3>
        <ul>
          <li><strong>Testa:</strong> Bergamotto, Pepe Rosa</li>
          <li><strong>Cuore:</strong> Assoluta di Vaniglia, Gelsomino</li>
          <li><strong>Fondo:</strong> Legno di Cedro, Muschio, Ambra</li>
        </ul>
      </div>
    </div>

  </main>

  <jsp:include page="/include/footer.jsp" />
  <script>
    function cambiaImmagine(elemento) {
      // Cambia l'immagine grande
      document.getElementById('mainImage').src = elemento.src;
      // Rimuove il bordo attivo da tutte le miniature
      let thumbs = document.querySelectorAll('.thumb');
      thumbs.forEach(t => t.classList.remove('active'));
      // Aggiunge il bordo attivo alla miniatura cliccata
      elemento.classList.add('active');
    }
  </script>
</body>
</html>
