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
                window.location.href = window.contextPath + '/checkout?items=' + selectedItems.join(',');
            } else {
                alert("Seleziona almeno un prodotto per procedere.");
            }
        });
    }
    
    const urlParams = new URLSearchParams(window.location.search);
    const buyNowId = urlParams.get('buyNow');
    if (buyNowId) {
        const allCbs = document.querySelectorAll('.cart-item-select');
        allCbs.forEach((cb, i) => {
            const btnRemove = cb.closest('.cart-product-row')?.querySelector('.btn-remove-text');
            if (btnRemove && btnRemove.getAttribute('data-idformato') === buyNowId) {
                cb.checked = true;
            } else if (buyNowId === 'true') {
                cb.checked = (i === allCbs.length - 1);
            } else {
                cb.checked = false;
            }
        });
        const selectAllCheckbox = document.querySelector('.cart-select-all');
        if (selectAllCheckbox) selectAllCheckbox.checked = false;
        
        const url = new URL(window.location);
        url.searchParams.delete('buyNow');
        window.history.replaceState({}, document.title, url);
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
