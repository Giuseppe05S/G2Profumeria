document.addEventListener('DOMContentLoaded', () => {
    const selectAllCheckbox = document.querySelector('.cart-select-all');
    const itemCheckboxes = document.querySelectorAll('.cart-item-select');
    const qtyInputs = document.querySelectorAll('.cart-qty-input');

    const updateCartSummary = () => {
        let totalItems = 0, totalPrice = 0;

        document.querySelectorAll('.cart-product-row').forEach(row => {
            const checkbox = row.querySelector('.cart-item-select');
            const qtyInput = row.querySelector('.cart-qty-input');
            const priceEl = row.querySelector('.cart-col-price');
            const totalEl = row.querySelector('.cart-col-total');

            if (!priceEl || !totalEl) return;

            const priceVal = parseFloat(priceEl.textContent.replace('Prezzo:', '').replace('€', '').trim().replace('.', '').replace(',', '.'));
            const qty = parseInt(qtyInput?.value) || 1;
            const rowTotal = priceVal * qty;
            const formattedRowTotal = '€ ' + rowTotal.toFixed(2).replace('.', ',');
            
            const mobileLabel = totalEl.querySelector('.mobile-label');
            if (mobileLabel) {
                totalEl.innerHTML = '';
                totalEl.appendChild(mobileLabel);
                totalEl.appendChild(document.createTextNode(formattedRowTotal));
            } else {
                totalEl.textContent = formattedRowTotal;
            }

            if (checkbox?.checked) {
                totalItems += qty;
                totalPrice += rowTotal;
            }
        });

        const formattedTotalPrice = '€ ' + totalPrice.toFixed(2).replace('.', ',');

        const countEl = document.getElementById('cart-selected-count');
        if (countEl) countEl.innerHTML = 'Totale <span style="font-size: 0.95rem; font-weight: normal; color: #666;">(' + totalItems + ' articoli)</span>';
        
        const subtotalEl = document.getElementById('cart-subtotal');
        if (subtotalEl) subtotalEl.textContent = formattedTotalPrice;

        const totalEl = document.getElementById('cart-total');
        if (totalEl) totalEl.textContent = formattedTotalPrice;

        if (selectAllCheckbox) {
            const allChecked = Array.from(itemCheckboxes).every(cb => cb.checked);
            selectAllCheckbox.checked = allChecked;
            selectAllCheckbox.indeterminate = Array.from(itemCheckboxes).some(cb => cb.checked) && !allChecked;
        }
    };

    selectAllCheckbox?.addEventListener('change', e => {
        itemCheckboxes.forEach(cb => cb.checked = e.target.checked);
        updateCartSummary();
    });

    itemCheckboxes.forEach(cb => cb.addEventListener('change', updateCartSummary));
    qtyInputs.forEach(input => {
        input.addEventListener('input', updateCartSummary);
        input.addEventListener('change', updateCartSummary);
    });
    
    if (window.location.search.includes('buyNow=true')) {
        itemCheckboxes.forEach((cb, i) => cb.checked = (i === 0));
    }

    updateCartSummary();
});
