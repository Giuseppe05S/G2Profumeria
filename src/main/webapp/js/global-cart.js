const ctx = () => window.contextPath || '';

const resolveProductCard = trigger => trigger.closest('.product-card') || document.getElementById('mainProductCardData') || trigger.closest('.purchase-action') || trigger.closest('.product-info-header');

const getProfumoIdFromCard = card => card?.dataset?.id?.trim() || '';

window.loadClientWishlist = async () => {
    try {
        const res = await fetch(ctx() + '/wishlist-ajax?action=list');
        const text = await res.text();
        const container = document.getElementById('wishlistItemsContainer');
        if (container) {
            container.innerHTML = text;
            if (window.updateClientWishlistUI) window.updateClientWishlistUI();
            if (window.syncWishlistHearts) window.syncWishlistHearts();
        }
    } catch (err) {
        console.error('Errore caricamento wishlist', err);
    }
};

window.syncWishlistHearts = () => {
    const container = document.getElementById('wishlistItemsContainer');
    if (!container) return;
    const items = container.querySelectorAll('[data-wishlist-id]');
    const ids = new Set();
    items.forEach(el => ids.add(el.dataset.wishlistId));
    
    document.querySelectorAll('.add-to-wishlist-trigger').forEach(btn => {
        const id = getProfumoIdFromCard(resolveProductCard(btn));
        if (id) {
            const isAdded = ids.has(id);
            btn.classList.toggle('added', isAdded);
            btn.classList.toggle('active', isAdded);
            const textEl = btn.querySelector('.wishlist-text');
            if (textEl) {
                textEl.textContent = isAdded ? 'Rimuovi dalla Wishlist' : 'Aggiungi alla Wishlist';
            }
        }
    });
};

document.addEventListener("DOMContentLoaded", async () => {
    try {
        const res = await fetch(ctx() + '/cart-ajax?action=list');
        const text = await res.text();
        const container = document.getElementById('cartItemsContainer');
        if (container) {
            container.innerHTML = text;
            if (window.updateClientCartUI) window.updateClientCartUI();
        }
    } catch (err) {
        console.error("Errore caricamento carrello", err);
    }
    if (window.loadClientWishlist) window.loadClientWishlist();
});

window.updateClientCartUI = () => {
    const container = document.getElementById('cartItemsContainer');
    if (!container) return;

    const cartFooter = document.getElementById('cartFooter');
    const badges = [document.getElementById('cartBadgeCount'), document.getElementById('overlayCartBadgeCount')];
    
    const meta = document.getElementById('cart-ajax-meta');
    let count = 0;
    let total = 0;
    
    if (meta) {
        count = parseInt(meta.dataset.count) || 0;
        total = parseFloat(meta.dataset.total) || 0;
    }

    if (count === 0) {
        document.getElementById('cart-empty-message').style.display = 'flex';
        container.style.display = 'none';
        if (cartFooter) cartFooter.style.display = 'none';
        const tot = document.getElementById('cartTotaleDisplay');
        if (tot) tot.innerHTML = '&euro; 0,00';
        badges.forEach(b => { if (b) b.style.display = 'none'; });
    } else {
        document.getElementById('cart-empty-message').style.display = 'none';
        container.style.display = 'block';
        if (cartFooter) cartFooter.style.display = 'block';
        
        const tot = document.getElementById('cartTotaleDisplay');
        if (tot) tot.innerHTML = '&euro; ' + total.toFixed(2).replace('.', ',');
        badges.forEach(b => {
            if (b) {
                b.textContent = count;
                b.style.display = 'flex';
            }
        });
    }

    if (window.updateQty) {
        window.updateQty(0);
    }
};

window.updateClientCartQtyById = async (idFormato, delta, maxQty, currentQty) => {
    let max = maxQty ?? 99;
    let newQty = Math.max(1, Math.min(currentQty + delta, max));
    
    const formData = new URLSearchParams({ action: 'update', id_formato: idFormato, qty: newQty });
    try {
        const res = await fetch(ctx() + '/cart-ajax', { method: 'POST', headers: {'Content-Type': 'application/x-www-form-urlencoded'}, body: formData.toString() });
        const text = await res.text();
        try {
            const data = JSON.parse(text);
            if (data.error) { console.error(data.error); return; }
        } catch(e) {}
        
        const container = document.getElementById('cartItemsContainer');
        if (container) {
            container.innerHTML = text;
            window.updateClientCartUI();
        }
    } catch (err) {
        console.error("Update error", err);
    }
};

window.removeClientCartItemById = async idFormato => {
    const formData = new URLSearchParams({ action: 'remove', id_formato: idFormato });
    try {
        const res = await fetch(ctx() + '/cart-ajax', { method: 'POST', headers: {'Content-Type': 'application/x-www-form-urlencoded'}, body: formData.toString() });
        const text = await res.text();
        try {
            const data = JSON.parse(text);
            if (data.error) { console.error(data.error); return; }
        } catch(e) {}
        
        const container = document.getElementById('cartItemsContainer');
        if (container) {
            container.innerHTML = text;
            window.updateClientCartUI();
        }
    } catch (err) {
        console.error("Remove error", err);
    }
};

window.updateClientWishlistUI = () => {
    const container = document.getElementById('wishlistItemsContainer');
    const footer = document.getElementById('wishlistFooter');
    if (!container) return;
    
    const meta = document.getElementById('wishlist-ajax-meta');
    let count = 0;
    if (meta) {
        count = parseInt(meta.dataset.count) || 0;
    }
    
    if (count === 0) {
        document.getElementById('wishlist-empty-message').style.display = 'flex';
        container.style.display = 'none';
        if (footer) footer.style.display = 'none';
        updateWishlistDot(false);
        return;
    }
    
    document.getElementById('wishlist-empty-message').style.display = 'none';
    container.style.display = 'block';
    if (footer) footer.style.display = 'block';
    updateWishlistDot(true);
};

const updateWishlistDot = show => {
    const dot = document.getElementById('wishlistDot');
    if (dot) {
        dot.classList.toggle('show', show);
        dot.style.display = ''; 
    }
    const overlayDot = document.getElementById('overlayWishlistDot');
    if (overlayDot) {
        overlayDot.classList.toggle('show', show);
        overlayDot.style.display = ''; 
    }
    
    document.querySelectorAll('#wishlistIconBtn .navbar-icon, #overlayWishlistBtn .navbar-icon').forEach(icon => {
        icon.classList.toggle('icon-filled', show);
    });
};

window.removeClientWishlistItemById = async idProfumo => {
    try {
        const res = await fetch(ctx() + '/wishlist-ajax', { method: 'POST', headers: { 'Content-Type': 'application/x-www-form-urlencoded' }, body: new URLSearchParams({ action: 'remove', id_profumo: idProfumo }).toString() });
        const text = await res.text();
        
        try {
            const data = JSON.parse(text);
            if (data.error) throw new Error(data.error);
        } catch(e) {}
        
        const container = document.getElementById('wishlistItemsContainer');
        if (container) {
            container.innerHTML = text;
            if (window.updateClientWishlistUI) window.updateClientWishlistUI();
            if (window.syncWishlistHearts) window.syncWishlistHearts();
        }
    } catch (err) {
        console.error('Errore rimozione wishlist', err);
    }
};

document.addEventListener('click', async e => {
    try {
        const addToCartBtn = e.target.closest(".add-to-cart-btn") || e.target.closest(".cart-carousel-add-btn") || e.target.closest(".btn-buy-now-custom");
        if (addToCartBtn) {
            e.preventDefault();
            e.stopPropagation();
            let imgSrc = "/Project_G2Profumeria/images/profumo-base.jpg", name = "Prodotto", price = 0, format = "50", qty = 1, collection = "", concentration = "";
            const card = addToCartBtn.closest(".product-card") || addToCartBtn.closest(".collection-product-footer") || addToCartBtn.closest(".purchase-action") || document.getElementById("mainProductCardData");
            
            if (card) {
                let isMain = card.id === 'mainProductCardData' || (card.classList && card.classList.contains('purchase-action'));
                imgSrc = card.dataset.image || card.querySelector('img')?.src || (isMain ? document.getElementById('mainImage')?.src : null) || imgSrc;
                name = card.dataset.name || (isMain ? document.querySelector('.product-info-title')?.textContent?.trim() : null) || document.querySelector('.modal-title')?.textContent?.trim() || name;
                
                let mainFmt = isMain ? (document.querySelector('.format-option.selected')?.textContent || document.querySelector('.sticky-format-btn.active')?.textContent) : null;
                format = card.dataset.format?.replace('ML', '').trim() || (mainFmt ? mainFmt.replace('ML', '').trim() : null) || format;
                
                collection = card.dataset.collection || "";
                concentration = card.dataset.concentration || "";
                stock = parseInt(card.dataset.stock) || 99;
                
                let pStr = card.dataset.price || card.querySelector('.price-new')?.textContent || (isMain ? (document.getElementById('priceDisplay')?.textContent || document.querySelector('.product-info-price')?.textContent) : null) || "0";
                pStr = pStr.replace(/[^0-9,\.]/g, '');
                if (pStr.includes(',') && pStr.includes('.')) pStr = pStr.replace('.', '').replace(',', '.');
                else if (pStr.includes(',')) pStr = pStr.replace(',', '.');
                price = parseFloat(pStr) || 0;
                
                qty = parseInt(card.querySelector('.inline-qty-input')?.value || card.querySelector('.qty-input-text')?.value || (isMain ? document.getElementById('qtyInputMain')?.value : null)) || 1;
            } else {
                imgSrc = document.querySelector('.main-image')?.src || document.querySelector('.main-image-container img')?.src || imgSrc;
                name = document.querySelector('.product-info-title')?.textContent?.trim() || name;
                format = document.querySelector('.format-option.selected')?.textContent?.replace('ML', '').trim() || format;
                price = parseFloat(document.getElementById('priceDisplay')?.textContent?.replace('€', '').replace(',', '.').trim()) || 0;
                qty = parseInt(document.getElementById('qtyInputMain')?.value) || 1;
                stock = 99;
            }
            if (name.replace) name = name.replace(/\n|\s+/g, ' ').trim();
            
            let isMainBtn = card?.id === 'mainProductCardData' || (card?.classList && card.classList.contains('purchase-action'));
            let selectedBtn = isMainBtn ? document.querySelector('.variant-button.active') : card?.querySelector('.variant-button.active');
            selectedBtn = selectedBtn || (isMainBtn ? document.querySelector('.sticky-format-btn.active') : null);
            
            let idFormato = selectedBtn?.dataset?.idFormato || addToCartBtn.dataset?.idFormato || card?.dataset?.idFormato || document.querySelector('.variant-button')?.dataset?.idFormato;
            
            if (selectedBtn && selectedBtn.dataset.stock) {
                stock = parseInt(selectedBtn.dataset.stock) || stock;
            }
            
            let idProfumo = getProfumoIdFromCard(card);
            
            if (!idFormato || idFormato === "0") {
                alert("Errore interno: impossibile determinare il formato del prodotto selezionato.");
                return;
            }

            const formData = new URLSearchParams({ action: 'add', id_formato: idFormato, id_profumo: idProfumo, qty, name, format, price, image: imgSrc, collection, concentration, stock });

            const response = await fetch(ctx() + '/cart-ajax', { method: 'POST', headers: { 'Content-Type': 'application/x-www-form-urlencoded' }, body: formData.toString() });
            if (!response.ok) throw new Error("HTTP " + response.status);
            const text = await response.text();
            if (!text?.trim()) {
                alert("Errore backend: Il server ha restituito una risposta vuota. Verifica che id_formato (" + idFormato + ") sia corretto.");
                return;
            }
            
            try {
                const data = JSON.parse(text);
                if (data.error) return alert("Server error: " + data.error);
            } catch(e) {}
            
            const container = document.getElementById('cartItemsContainer');
            if (container) {
                container.innerHTML = text;
                if (window.updateClientCartUI) window.updateClientCartUI();
            }
            
            if (addToCartBtn) {
                addToCartBtn.classList.add('added');
                setTimeout(() => addToCartBtn.classList.remove('added'), 2000);
                
                if (addToCartBtn.classList.contains('btn-buy-now-custom')) {
                    window.location.href = ctx() + '/carrello?buyNow=' + idFormato;
                }
            }
        }
    } catch(err) {
        alert("Errore critico Javascript durante aggiunta al carrello:\n" + err);
        console.error(err);
    }

    const wishlistBtn = e.target.closest(".add-to-wishlist-trigger");
    if (wishlistBtn) {
        e.preventDefault();
        e.stopPropagation();
        const idProfumo = getProfumoIdFromCard(resolveProductCard(wishlistBtn));
        if (!idProfumo) return console.error('ID profumo non trovato per wishlist');

        const isCurrentlyAdded = wishlistBtn.classList.contains('added');
        try {
            const res = await fetch(ctx() + '/wishlist-ajax', { method: 'POST', headers: { 'Content-Type': 'application/x-www-form-urlencoded' }, body: new URLSearchParams({ action: isCurrentlyAdded ? 'remove' : 'add', id_profumo: idProfumo }).toString() });
            const text = await res.text();
            
            try {
                const data = JSON.parse(text);
                if (data.error) throw new Error(data.error);
            } catch(e) {
                if (e.message !== "Unexpected token '<', \"<div id=\"wi\"... is not valid JSON" && !e.message.includes("Unexpected token")) {
                    throw e;
                }
            }
            
            const container = document.getElementById('wishlistItemsContainer');
            if (container) {
                container.innerHTML = text;
                if (window.updateClientWishlistUI) window.updateClientWishlistUI();
                if (window.syncWishlistHearts) window.syncWishlistHearts();
            }

            const navWishlistIcon = document.getElementById('wishlistIconBtn');
            if (navWishlistIcon && !isCurrentlyAdded) {
                navWishlistIcon.classList.remove('icon-bounce');
                void navWishlistIcon.offsetWidth;
                navWishlistIcon.classList.add('icon-bounce');
            }
        } catch (err) {
            console.error('Errore wishlist', err);
        }
    }
    
    const checkoutBtn = e.target.closest(".btn-checkout");
    if (checkoutBtn) {
        e.preventDefault();
        if (window.isUserLoggedIn === false) {
            document.getElementById('sideCart')?.classList.remove('open');
            document.getElementById('cartOverlay')?.classList.remove('active');
            document.body.style.overflow = '';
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
                        window.location.href = ctx() + "/login";
                    }
                });
            } else {
                window.location.href = ctx() + "/login";
            }
        } else {
            let selectedItems = [];
            document.querySelectorAll('.cart-mini-item').forEach(item => {
                const id = item.getAttribute('data-id-formato');
                if (id) selectedItems.push(id);
            });
            if (selectedItems.length > 0) {
                window.location.href = ctx() + "/checkout?items=" + selectedItems.join(',');
            } else {
                window.location.href = ctx() + "/checkout";
            }
        }
    }
});

