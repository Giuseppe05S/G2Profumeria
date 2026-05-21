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
    /* =========================================
    7. PAGINA SINGOLO PRODOTTO
    ========================================= */
    .product-page {
      padding: 20px 5% 80px 5%;
      max-width: 1400px;
      margin: 0 auto;
    }

    .breadcrumbs {
      font-size: 0.85rem;
      color: #888;
      margin-bottom: 30px;
    }

    .breadcrumbs a { color: #888; text-decoration: none; transition: color 0.3s; }
    .breadcrumbs a:hover { color: var(--accent-gold); }

    /* Layout Superiore (Immagini + Acquisto) */
    .product-detail-container {
      display: grid;
      grid-template-columns: 1.2fr 1fr; /* Diamo un filo di spazio in più alle immagini */
      gap: 60px;
      align-items: start;
    }

    /* --- GALLERIA IMMAGINI STILE NIKE --- */
    .product-gallery {
      display: flex;
      gap: 20px;
    }

    .thumbnail-list {
      display: flex;
      flex-direction: column;
      gap: 15px;
      width: 80px; /* Larghezza delle miniature */
    }

    .thumb {
      width: 100%;
      border: 2px solid transparent;
      border-radius: 6px;
      cursor: pointer;
      background-color: #fcfcfc;
      transition: var(--transition-smooth);
    }

    .thumb:hover { border-color: #ddd; }
    .thumb.active { border-color: var(--accent-gold); }

    .main-image-container {
      flex: 1;
      background-color: #fcfcfc;
      border-radius: 8px;
      display: flex;
      align-items: center;
      justify-content: center;
      padding: 40px;
    }

    .main-image {
      width: 100%;
      max-width: 450px;
      object-fit: contain;
    }

    /* --- INFO PRODOTTO (Colonna Destra) --- */
    .product-info .brand-name { font-size: 1rem; color: #888; text-transform: uppercase; letter-spacing: 2px; margin-bottom: 5px; }
    .product-info .product-title { font-family: var(--font-title); font-size: 3rem; color: var(--text-dark); margin-bottom: 10px; font-weight: 400; }

    .product-rating { margin-bottom: 25px; display: flex; align-items: center; gap: 10px; }
    .product-rating .stars { color: #f5b301; font-size: 1.2rem; letter-spacing: 2px; }
    .product-rating .rating-count { color: #888; font-size: 0.9rem; }

    .product-info .product-price { font-size: 2.2rem; color: var(--accent-gold); font-weight: 600; margin-bottom: 30px; }

    /* Formato e Acquisto */
    .product-options { margin-bottom: 30px; }
    .product-options label { display: block; font-weight: 600; margin-bottom: 10px; font-size: 0.9rem; text-transform: uppercase; color: #555; }
    .product-options select { width: 100%; padding: 15px; border: 1px solid #ddd; border-radius: 4px; font-family: var(--font-body); font-size: 1rem; outline: none; cursor: pointer; }
    .product-options select:focus { border-color: var(--accent-gold); }

    .purchase-action { display: flex; gap: 15px; margin-bottom: 20px;}
    .qty-input { width: 80px; padding: 15px; border: 1px solid #ddd; border-radius: 4px; text-align: center; font-size: 1.2rem; font-family: var(--font-body); font-weight: bold; color: var(--text-dark); }
    .btn-add-cart-large { flex: 1; background-color: var(--text-dark); color: #fff; border: none; border-radius: 4px; font-size: 1.1rem; font-weight: bold; text-transform: uppercase; cursor: pointer; transition: background-color 0.3s ease; }
    .btn-add-cart-large:hover { background-color: var(--accent-gold); }

    .shipping-info { font-size: 0.85rem; color: #666; margin-top: 10px;}

    /* --- SEZIONE INFERIORE (Descrizione e Note) --- */
    .product-details-bottom {
      margin-top: 80px;
      padding-top: 50px;
      border-top: 1px solid #eee;
      display: grid;
      grid-template-columns: 1fr 1fr; /* Affianca descrizione e note */
      gap: 60px;
    }

    .product-details-bottom h3 {
      font-family: var(--font-title);
      font-size: 1.8rem;
      margin-bottom: 20px;
      color: var(--text-dark);
    }

    .description-section p { font-size: 1.05rem; line-height: 1.8; color: #555; }

    .olfactory-notes { background-color: #fcfcfc; padding: 30px; border-radius: 8px; border: 1px solid #eee;}
    .olfactory-notes ul { list-style: none; font-size: 1.05rem; line-height: 2; color: #555; }
    .olfactory-notes strong { color: var(--accent-gold); display: inline-block; width: 70px; }

    @media (max-width: 992px) {
      /* ... altre regole ... */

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
