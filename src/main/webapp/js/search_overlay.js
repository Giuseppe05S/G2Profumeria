(function() {
    function initSearchOverlay() {
        var searchInput = document.getElementById('overlaySearchInput');
        var dropdown = document.getElementById('searchResultsDropdown');
        
        if (!searchInput || !dropdown) {
            return;
        }
        
        var debounceTimer;
        
        searchInput.addEventListener('input', function() {
            clearTimeout(debounceTimer);
            var query = this.value.trim();
            
            if (query.length < 2) {
                dropdown.innerHTML = '';
                dropdown.classList.remove('show');
                return;
            }
            
            dropdown.innerHTML = '<div class="search-result-item no-results"><p>Ricerca in corso...</p></div>';
            dropdown.classList.add('show');
            
            debounceTimer = setTimeout(async function() {
                var url = (window.contextPath || '') + '/ajax-search?q=' + encodeURIComponent(query);
                
                try {
                    const response = await fetch(url);
                    if (!response.ok) throw new Error('HTTP ' + response.status);
                    
                    const html = await response.text();
                    dropdown.innerHTML = html;
                    dropdown.classList.add('show');
                } catch (error) {
                    dropdown.innerHTML = '<div class="search-result-item no-results"><p>Errore di ricerca.</p></div>';
                }
            }, 300);
        });
        
        // Chiudi il menu a tendina cliccando fuori
        document.addEventListener('click', function(e) {
            if (!searchInput.contains(e.target) && !dropdown.contains(e.target)) {
                dropdown.classList.remove('show');
            }
        });
        
        // Riapri il menu a tendina cliccando sull'input se c'è del testo
        searchInput.addEventListener('focus', function() {
            if (this.value.trim().length >= 2 && dropdown.innerHTML.trim() !== '') {
                dropdown.classList.add('show');
            }
        });
        
        // Svuota il menu a tendina quando l'overlay viene chiuso
        var closeBtn = document.getElementById('closeSearchOverlay');
        if (closeBtn) {
            closeBtn.addEventListener('click', function() {
                dropdown.innerHTML = '';
                dropdown.classList.remove('show');
            });
        }
        
        // Intercetta l'invio del form (Tasto invio o bottone Cerca)
        var searchForm = searchInput.closest('form');
        if (searchForm) {
            searchForm.addEventListener('submit', function(e) {
                e.preventDefault();
                var query = searchInput.value.trim();
                var results = dropdown.querySelectorAll('a.search-result-item');
                if (query.length > 0) {
                    if (results.length === 1) {
                        window.location.href = results[0].href;
                    } else {
                        window.location.href = (window.contextPath || '') + '/catalogo?q=' + encodeURIComponent(query);
                    }
                }
            });
        }
    }
    
    // Esegui quando il DOM è pronto, con fallback
    if (document.readyState === 'loading') {
        document.addEventListener('DOMContentLoaded', initSearchOverlay);
    } else {
        initSearchOverlay();
    }
})();

