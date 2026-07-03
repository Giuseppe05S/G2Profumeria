<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<footer class="custom-footer">
    <div class="footer-container">
        
        <!-- Box newsletter -->
        <div class="footer-newsletter">
            <h3 class="footer-title">Iscriviti alla Newsletter</h3>
            <p>Ricevi aggiornamenti sulle nuove fragranze, promozioni esclusive e consigli dai nostri esperti profumieri.</p>
            <form class="newsletter-form" action="#" method="POST">
                <input type="email" placeholder="Il tuo indirizzo email" required>
                <button type="submit">Iscriviti</button>
            </form>
        </div>

        <div class="footer-grid">
            <!-- Logo e testi -->
            <div class="footer-col brand-col">
                <img src="${pageContext.request.contextPath}/images/footer/logo_profumeria.png" alt="G2 Profumeria Logo" class="footer-logo">
                <p class="brand-tagline">
                    Esplora l'arte della profumeria. Selezioniamo le migliori fragranze per farti esprimere la tua vera essenza.
                </p>
                <div class="footer-socials">
                    <a href="#" class="social-icon facebook" title="Facebook">
                        <svg viewBox="0 0 24 24" width="16" height="16" fill="currentColor">
                            <path d="M24 12.073c0-6.627-5.373-12-12-12s-12 5.373-12 12c0 5.99 4.388 10.954 10.125 11.854v-8.385H7.078v-3.469h3.047V9.43c0-3.007 1.792-4.669 4.533-4.669 1.312 0 2.686.235 2.686.235v2.953H15.83c-1.491 0-1.956.925-1.956 1.874v2.25h3.328l-.532 3.469h-2.796v8.385C19.612 23.027 24 18.062 24 12.073z"/>
                        </svg>
                    </a>
                    <a href="#" class="social-icon instagram" title="Instagram">
                        <svg viewBox="0 0 24 24" width="16" height="16" fill="currentColor">
                            <path d="M12 2.163c3.204 0 3.584.012 4.85.07 3.252.148 4.771 1.691 4.919 4.919.058 1.265.069 1.645.069 4.849 0 3.205-.012 3.584-.069 4.849-.149 3.225-1.664 4.771-4.919 4.919-1.266.058-1.644.07-4.85.07-3.204 0-3.584-.012-4.849-.07-3.26-.149-4.771-1.699-4.919-4.92-.058-1.265-.07-1.644-.07-4.849 0-3.204.013-3.583.07-4.849.149-3.227 1.664-4.771 4.919-4.919 1.266-.057 1.645-.069 4.849-.069zM12 0C8.741 0 8.333.014 7.053.072 2.695.272.273 2.69.073 7.052.014 8.333 0 8.741 0 12c0 3.259.014 3.668.072 4.948.2 4.358 2.618 6.78 6.98 6.98C8.333 23.986 8.741 24 12 24c3.259 0 3.668-.014 4.948-.072 4.354-.2 6.782-2.618 6.979-6.98.059-1.28.073-1.689.073-4.948 0-3.259-.014-3.667-.072-4.947-.196-4.354-2.617-6.78-6.979-6.98C15.668.014 15.259 0 12 0zm0 5.838a6.162 6.162 0 100 12.324 6.162 6.162 0 000-12.324zM12 16a4 4 0 110-8 4 4 0 010 8zm6.406-11.845a1.44 1.44 0 100 2.881 1.44 1.44 0 000-2.881z"/>
                        </svg>
                    </a>
                    <a href="#" class="social-icon tiktok" title="TikTok">
                        <svg viewBox="0 0 24 24" width="16" height="16" fill="currentColor">
                            <path d="M12.525.02c1.31-.02 2.61-.01 3.91-.02.08 1.53.63 3.09 1.75 4.17 1.12 1.11 2.7 1.62 4.24 1.79v4.03c-1.44-.05-2.89-.35-4.2-.97-.57-.26-1.1-.59-1.62-.93v7.2c0 1.61-.34 3.25-1.26 4.58-1.07 1.55-2.79 2.59-4.66 2.92-1.9.34-3.92.1-5.61-.83-1.72-.94-3-2.58-3.51-4.47-.51-1.89-.25-3.98.67-5.67.92-1.69 2.58-2.94 4.45-3.41 1.83-.46 3.82-.24 5.48.65v4.2c-1.12-.66-2.56-.81-3.79-.34-1.2.46-2.13 1.51-2.45 2.75-.32 1.25-.01 2.65.81 3.65.82 1.01 2.2 1.51 3.49 1.34 1.28-.18 2.4-1.04 2.92-2.19.28-.62.4-1.32.41-2.01v-16.2z"/>
                        </svg>
                    </a>
                    <a href="#" class="social-icon x-twitter" title="X">
                        <svg viewBox="0 0 24 24" width="16" height="16" fill="currentColor">
                            <path d="M18.244 2.25h3.308l-7.227 8.26 8.502 11.24H16.17l-5.214-6.817L4.99 21.75H1.68l7.73-8.835L1.254 2.25H8.08l4.713 6.231zm-1.161 17.52h1.833L7.084 4.126H5.117z"/>
                        </svg>
                    </a>
                </div>
            </div>

            <!-- Link utili 1 -->
            <div class="footer-col">
                <h4 class="footer-subtitle">Esplora</h4>
                <ul class="footer-links">
                    <li><a href="/">Home</a></li>
                    <li><a href="/catalogo">Catalogo</a></li>
                    <li><a href="#">Collezioni</a></li>
                    <li><a href="#">Brand</a></li>
                </ul>
            </div>

            <!-- Link utili 2 -->
            <div class="footer-col">
                <h4 class="footer-subtitle">Assistenza</h4>
                <ul class="footer-links">
                    <li><a href="#">Contattaci</a></li>
                    <li><a href="#">Spedizioni</a></li>
                    <li><a href="#">Resi & Rimborsi</a></li>
                    <li><a href="#">FAQ</a></li>
                </ul>
            </div>

            <!-- Link utili 3 -->
            <div class="footer-col">
                <h4 class="footer-subtitle">Info Legali</h4>
                <ul class="footer-links">
                    <li><a href="#">Privacy Policy</a></li>
                    <li><a href="#">Cookie Policy</a></li>
                    <li><a href="#">Termini e Condizioni</a></li>
                </ul>
            </div>
        </div>

        <div class="footer-bottom">
            <div class="footer-copyright">
                &copy; 2026 Profumeria G2. Tutti i diritti riservati.
            </div>
            <div class="footer-payments">
                <img src="${pageContext.request.contextPath}/images/payments/amex.svg" alt="American Express" title="American Express" class="payment-img">
                <img src="${pageContext.request.contextPath}/images/payments/mastercard.svg?v=3" alt="Mastercard" title="Mastercard" class="payment-img">
                <img src="${pageContext.request.contextPath}/images/payments/maestro.svg?v=4" alt="Maestro" title="Maestro" class="payment-img">
                <img src="${pageContext.request.contextPath}/images/payments/visa.svg" alt="Visa" title="Visa" class="payment-img">
                <img src="${pageContext.request.contextPath}/images/payments/paypal.svg" alt="PayPal" title="PayPal" class="payment-img">
                <img src="${pageContext.request.contextPath}/images/payments/klarna.svg?v=4" alt="Klarna" title="Klarna" class="payment-img">
                <img src="${pageContext.request.contextPath}/images/payments/googlepay.svg?v=5" alt="Google Pay" title="Google Pay" class="payment-img">
                <img src="${pageContext.request.contextPath}/images/payments/applepay.svg?v=3" alt="Apple Pay" title="Apple Pay" class="payment-img">
                <img src="${pageContext.request.contextPath}/images/payments/amazonpay.svg?v=3" alt="Amazon Pay" title="Amazon Pay" class="payment-img">
                <img src="${pageContext.request.contextPath}/images/payments/satispay.svg" alt="Satispay" title="Satispay" class="payment-img">
            </div>
        </div>
    </div>
</footer>

<script>
// Gestione aggiunta ai preferiti
document.addEventListener("click", function(e) {
    const wishlistTrigger = e.target.closest(".add-to-wishlist-trigger");
    if (wishlistTrigger) {
        e.preventDefault();
        e.stopPropagation();
        
        // Aggiungo o tolgo il cuore pieno
        wishlistTrigger.classList.toggle("added");
        
        // Fa partire l'animazione solo se l'ho aggiunto (non se rimosso)
        if (wishlistTrigger.classList.contains("added")) {
            const navWishlistIcon = document.getElementById("wishlistIconBtn");
            if (navWishlistIcon) {
                navWishlistIcon.classList.remove("wishlist-bounce");
                void navWishlistIcon.offsetWidth; // Forza il reflow del browser
                navWishlistIcon.classList.add("wishlist-bounce");
            }
            
            // Mostra il pallino di notifica e lo spegne poco dopo
            const wishlistDot = document.getElementById("wishlistDot");
            if (wishlistDot) {
                wishlistDot.style.display = "block";
                setTimeout(() => {
                    wishlistDot.style.display = "none";
                }, 3000);
            }
        }
    }
});
</script>
