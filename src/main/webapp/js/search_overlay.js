(() => {
    const initSearchOverlay = () => {
        const searchInput = document.getElementById('overlaySearchInput');
        const dropdown = document.getElementById('searchResultsDropdown');
        if (!searchInput || !dropdown) return;
        
        let debounceTimer;
        const ctx = window.contextPath || '';
        
        searchInput.addEventListener('input', e => {
            clearTimeout(debounceTimer);
            const query = e.target.value.trim();
            
            if (query.length < 2) {
                dropdown.innerHTML = '';
                dropdown.classList.remove('show');
                return;
            }
            
            dropdown.innerHTML = '<div class="search-result-item no-results"><p>Ricerca in corso...</p></div>';
            dropdown.classList.add('show');
            
            debounceTimer = setTimeout(async () => {
                try {
                    const res = await fetch(ctx + '/ajax-search?q=' + encodeURIComponent(query));
                    if (!res.ok) throw new Error('HTTP ' + res.status);
                    dropdown.innerHTML = await res.text();
                    dropdown.classList.add('show');
                } catch {
                    dropdown.innerHTML = '<div class="search-result-item no-results"><p>Errore di ricerca.</p></div>';
                }
            }, 300);
        });
        
        // Chiudi il menu a tendina cliccando fuori
        document.addEventListener('click', e => {
            if (!searchInput.contains(e.target) && !dropdown.contains(e.target)) dropdown.classList.remove('show');
        });
        
        // Riapri il menu a tendina cliccando sull'input se c'è del testo
        searchInput.addEventListener('focus', e => {
            if (e.target.value.trim().length >= 2 && dropdown.innerHTML.trim() !== '') dropdown.classList.add('show');
        });
        
        // Svuota il menu a tendina quando l'overlay viene chiuso
        document.getElementById('closeSearchOverlay')?.addEventListener('click', () => {
            dropdown.innerHTML = '';
            dropdown.classList.remove('show');
        });
        
        // Intercetta l'invio del form (Tasto invio o bottone Cerca)
        searchInput.closest('form')?.addEventListener('submit', e => {
            e.preventDefault();
            const query = searchInput.value.trim();
            if (!query) return;
            
            const results = dropdown.querySelectorAll('a.search-result-item');
            window.location.href = results.length === 1 ? results[0].href : ctx + '/catalogo?q=' + encodeURIComponent(query);
        });
    };
    
    // Esegui quando il DOM è pronto
    document.readyState === 'loading' ? document.addEventListener('DOMContentLoaded', initSearchOverlay) : initSearchOverlay();
})();
