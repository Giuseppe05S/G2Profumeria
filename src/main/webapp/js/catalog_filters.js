document.addEventListener('DOMContentLoaded', function() {
    const filterForm = document.getElementById('filter-form');
    const catalogContentWrapper = document.getElementById('catalog-content-wrapper');

    if (!filterForm || !catalogContentWrapper) return;

    // Funzione per inviare i filtri attraverso ajax
    async function applyFilters() {
        const formData = new FormData(filterForm);
        const params = new URLSearchParams();

        for (const [key, value] of formData.entries()) {
            if (value && value.trim() !== '') {
                params.append(key, value);
            }
        }
        
        // Aggiunge un parametro per dire alla servlet che è una richiesta AJAX
        params.append('ajax', 'true');

        try {
            const response = await fetch('catalogo?' + params.toString());
            const html = await response.text();
            catalogContentWrapper.innerHTML = html;
            rebindViewToggles();
            rebindPagination();
            if (typeof window.initProductCardsHover === 'function') { window.initProductCardsHover(); }
        } catch (error) {
            console.error('Errore durante il filtraggio:', error);
        }
    }

    // Ascolta i cambiamenti su input, select e checkbox
    filterForm.addEventListener('change', function(e) {
        // Se cambio filtro, torno a pagina 1
        if (e.target.name !== 'page') {
            document.getElementById('filter-page').value = 1;
        }
        applyFilters();
    });

    // Ascolta l'input di testo sui prezzi (debounce di 600ms)
    let priceTimeout;
    const priceInputs = filterForm.querySelectorAll('input[type="number"]');
    priceInputs.forEach(input => {
        input.addEventListener('input', function() {
            clearTimeout(priceTimeout);
            priceTimeout = setTimeout(() => {
                document.getElementById('filter-page').value = 1;
                applyFilters();
            }, 600);
        });
    });

    // Funzione per riassociare i bottoni List/Grid dopo il ricaricamento AJAX
    function rebindViewToggles() {
        const btnGrid = document.getElementById('btn-grid');
        const btnList = document.getElementById('btn-list');
        const catalogGrid = document.querySelector('.catalog-grid');

        if (btnGrid && btnList && catalogGrid) {
            btnList.addEventListener('click', function() {
                catalogGrid.classList.add('list-view');
                btnList.classList.add('active');
                btnGrid.classList.remove('active');
            });

            btnGrid.addEventListener('click', function() {
                catalogGrid.classList.remove('list-view');
                btnGrid.classList.add('active');
                btnList.classList.remove('active');
            });
        }
    }

    // Funzione per gestire i click sulla paginazione via AJAX
    function rebindPagination() {
        const pageBtns = document.querySelectorAll('.pagination a');
        pageBtns.forEach(btn => {
            btn.addEventListener('click', function(e) {
                e.preventDefault();
                const pageNum = this.getAttribute('data-page');
                if (pageNum) {
                    document.getElementById('filter-page').value = pageNum;
                    applyFilters();
                    window.scrollTo({ top: 0, behavior: 'smooth' });
                }
            });
        });
    }

    // Bind iniziale
    rebindViewToggles();
                rebindPagination();
                if (typeof window.initProductCardsHover === 'function') { window.initProductCardsHover(); }
});
