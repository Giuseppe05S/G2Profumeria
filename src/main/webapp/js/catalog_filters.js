document.addEventListener('DOMContentLoaded', () => {
    const filterForm = document.getElementById('filter-form');
    const catalogContentWrapper = document.getElementById('catalog-content-wrapper');

    if (!filterForm || !catalogContentWrapper) return;

    // Invia i filtri tramite AJAX
    const applyFilters = async () => {
        const params = new URLSearchParams(new FormData(filterForm));
        params.append('ajax', 'true');
        // Rimuove parametri vuoti per mantenere l'URL pulito (opzionale)
        for (const [k, v] of [...params.entries()]) if (!v.trim()) params.delete(k);

        try {
            const res = await fetch('catalogo?' + params.toString());
            catalogContentWrapper.innerHTML = await res.text();
            window.initProductCardsHover?.();
        } catch (error) {
            console.error('Errore filtraggio:', error);
        }
    };

    // Cambiamenti form (select, checkbox)
    filterForm.addEventListener('change', e => {
        if (e.target.name !== 'page')
            document.getElementById('filter-page').value = 1;
        applyFilters();
    });

    // Debounce sugli input di prezzo ogni 600ms
    let priceTimeout;
    filterForm.querySelectorAll('input[type="number"]').forEach(input => {
        input.addEventListener('input', () => {
            clearTimeout(priceTimeout);
            priceTimeout = setTimeout(() => {
                document.getElementById('filter-page').value = 1;
                applyFilters();
            }, 600);
        });
    });

    // --- Funzioni globali esportate (richiamate da onclick inline in JSP) ---
    window.toggleView = viewType => {
        const isList = viewType === 'list';
        document.querySelector('.catalog-grid')?.classList.toggle('list-view', isList);
        document.getElementById('btn-list')?.classList.toggle('active', isList);
        document.getElementById('btn-grid')?.classList.toggle('active', !isList);
    };

    window.changePage = pageNum => {
        document.getElementById('filter-page').value = pageNum;
        applyFilters();
        window.scrollTo({ top: 0, behavior: 'smooth' });
    };

    window.initProductCardsHover?.();
    
    // Script per apertura e chiusura dei filtri
    const mobileFilterOpen = document.getElementById('mobile-filter-open');
    const mobileFilterClose = document.getElementById('mobile-filter-close');
    const mobileFilterOverlay = document.getElementById('mobile-filter-overlay');
    const catalogSidebar = document.getElementById('catalog-sidebar');
    
    const toggleFilters = () => {
        if(catalogSidebar) catalogSidebar.classList.toggle('open');
        if(mobileFilterOverlay) mobileFilterOverlay.classList.toggle('show');
    };
    
    if(mobileFilterOpen) mobileFilterOpen.addEventListener('click', toggleFilters);
    if(mobileFilterClose) mobileFilterClose.addEventListener('click', toggleFilters);
    if(mobileFilterOverlay) mobileFilterOverlay.addEventListener('click', toggleFilters);
});
