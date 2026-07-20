(() => {
    const ctx = window.contextPath || '';
    const _b = document.body.dataset;
    let currentUser = {
        nome: _b.nome || '', cognome: _b.cognome || '', telefono: _b.telefono || '', email: _b.email || ''
    };

    const switchTab = tabId => {
        document.querySelectorAll('.profile-nav a').forEach(a => a.classList.remove('active'));
        document.getElementById('nav-' + tabId)?.classList.add('active');

        document.querySelectorAll('.profile-section').forEach(s => s.classList.remove('active'));
        document.getElementById('tab-' + tabId)?.classList.add('active');

        if (tabId === 'indirizzi') loadIndirizzi();
        if (tabId === 'ordini') loadOrdini();
    };

    window.toggleView = viewId => {
        if (viewId === 'view-dati') {
            document.getElementById('view-dati').style.display = 'block';
            document.getElementById('form-dati-container').style.display = 'none';
            document.getElementById('form-password-container').style.display = 'none';
        } else if (viewId === 'edit-dati') {
            document.getElementById('view-dati').style.display = 'none';
            document.getElementById('form-dati-container').style.display = 'block';
        } else if (viewId === 'edit-password') {
            document.getElementById('view-dati').style.display = 'none';
            document.getElementById('form-password-container').style.display = 'block';
        } else if (viewId === 'view-indirizzi') {
            document.getElementById('view-indirizzi').style.display = 'block';
            document.getElementById('form-indirizzo-container').style.display = 'none';
        } else if (viewId === 'add-indirizzo') {
            document.getElementById('view-indirizzi').style.display = 'none';
            document.getElementById('form-indirizzo-container').style.display = 'block';
        }
    };

    // FORM DATI PERSONALI
    document.getElementById('edit-dati-form')?.addEventListener('submit', async e => {
        e.preventDefault();
        const fd = new FormData(e.target);
        fd.append('action', 'updateDati');
        try {
            const res = await fetch(ctx + '/profilo/ajax', { method: 'POST', body: new URLSearchParams(fd) });
            const response = await res.json();
            if (response.status === 'success') {
                currentUser = Object.fromEntries(fd.entries());
                document.getElementById('disp-nome').textContent = currentUser.nome + ' ' + currentUser.cognome;
                document.getElementById('disp-telefono').textContent = currentUser.telefono || '—';
                document.getElementById('disp-email').textContent = currentUser.email;
                document.getElementById('sidebarFullName').textContent = currentUser.nome + ' ' + currentUser.cognome;
                document.querySelector('.user-email').textContent = currentUser.email;
                toggleView('view-dati');
                CustomModal.fire('Salvato!', 'I tuoi dati sono stati aggiornati.', 'success');
            } else CustomModal.fire('Errore', response.message, 'error');
        } catch (error) { CustomModal.fire('Errore', 'Errore di rete', 'error'); }
    });

    // FORM PASSWORD
    document.getElementById('edit-password-form')?.addEventListener('submit', async e => {
        e.preventDefault();
        const fd = new FormData(e.target);
        fd.append('action', 'updatePassword');
        try {
            const res = await fetch(ctx + '/profilo/ajax', { method: 'POST', body: new URLSearchParams(fd) });
            const response = await res.json();
            if (response.status === 'success') {
                e.target.reset();
                toggleView('view-dati');
                CustomModal.fire('Aggiornata!', 'Password modificata.', 'success');
            } else CustomModal.fire('Errore', response.message, 'error');
        } catch (error) { CustomModal.fire('Errore', 'Errore di rete', 'error'); }
    });

    // INDIRIZZI
    const loadIndirizzi = async () => {
        const c = document.getElementById('addresses-container');
        if (!c) return;
        c.innerHTML = '<div style="text-align:center;padding:40px;color:#888;"><i class="fa-solid fa-spinner fa-spin"></i> Caricamento...</div>';
        try {
            const r = await fetch(ctx + '/profilo/ajax?action=getIndirizzi');
            if (!r.ok) { c.innerHTML = '<div style="color:red;padding:20px;">Errore caricamento.</div>'; return; }
            const text = await r.text();
            
            c.innerHTML = '';
            const addCard = document.createElement('div');
            addCard.className = 'address-add-card';
            addCard.innerHTML = '<i class="fa-solid fa-plus"></i><span>Aggiungi un indirizzo</span>';
            addCard.addEventListener('click', () => toggleView('add-indirizzo'));
            c.appendChild(addCard);
            
            const tempDiv = document.createElement('div');
            tempDiv.innerHTML = text;
            while (tempDiv.firstChild) {
                c.appendChild(tempDiv.firstChild);
            }
        } catch(err) { c.innerHTML = '<div style="text-align:center;padding:40px;color:#c0392b;"><i class="fa-solid fa-triangle-exclamation"></i><br>Errore di rete: ' + err.message + '</div>'; }
    };

    // FORM AGGIUNGI INDIRIZZO
    document.getElementById('add-indirizzo-form')?.addEventListener('submit', async e => {
        e.preventDefault();
        const fd = new FormData(e.target);
        fd.append('action', 'addIndirizzo');
        // Se la checkbox non è spuntata, inviamo false per sicurezza
        if (!fd.has('predefinito')) fd.append('predefinito', 'false');
        
        try {
            const res = await fetch(ctx + '/profilo/ajax', { method: 'POST', body: new URLSearchParams(fd) });
            const response = await res.json();
            if (response.status === 'success') {
                e.target.reset();
                toggleView('view-indirizzi');
                loadIndirizzi();
                CustomModal.fire('Aggiunto!', 'Indirizzo salvato.', 'success');
            } else CustomModal.fire('Errore', response.message, 'error');
        } catch (error) { CustomModal.fire('Errore', 'Errore di rete', 'error'); }
    });

    window.deleteIndirizzo = id => {
        CustomModal.fire({ title: "Rimuovere l'indirizzo?", icon: 'warning', showCancelButton: true, confirmButtonColor: '#c0392b', confirmButtonText: 'Si, rimuovi', cancelButtonText: 'Annulla' }).then(async r => {
            if (!r.isConfirmed) return;
            try {
                const res = await fetch(ctx + '/profilo/ajax?action=deleteIndirizzo&id=' + id, { method: 'POST' });
                const response = await res.json();
                if (response.status === 'success') loadIndirizzi();
            } catch (error) { CustomModal.fire('Errore', 'Errore di rete', 'error'); }
        });
    };

    window.setDefaultAddress = id => {
        CustomModal.fire({ title: "Impostare come predefinito?", icon: 'question', showCancelButton: true, confirmButtonColor: '#3085d6', confirmButtonText: 'Si, imposta', cancelButtonText: 'Annulla' }).then(async r => {
            if (!r.isConfirmed) return;
            try {
                const res = await fetch(ctx + '/profilo/ajax?action=setDefaultAddress&id=' + id, { method: 'POST' });
                const response = await res.json();
                if (response.status === 'success') loadIndirizzi();
            } catch (error) { CustomModal.fire('Errore', 'Errore di rete', 'error'); }
        });
    };

    const loadOrdini = async () => {
        const c = document.getElementById('orders-container');
        if (!c) return;
        c.innerHTML = '<div style="text-align:center;padding:40px;color:#888;"><i class="fa-solid fa-spinner fa-spin"></i> Caricamento...</div>';
        try {
            const sortVal = document.getElementById('order-sort')?.value || 'desc';
            const r = await fetch(ctx + '/profilo/ajax?action=getOrdini&sort=' + sortVal);
            if (!r.ok) { c.innerHTML = '<div style="color:red;padding:20px;">Errore caricamento.</div>'; return; }
            const text = await r.text();
            c.innerHTML = text;
        } catch(err) { c.innerHTML = '<div style="text-align:center;padding:40px;color:#c0392b;"><i class="fa-solid fa-triangle-exclamation"></i><br>Errore di rete: ' + err.message + '</div>'; }
    };

    window.toggleOrder = header => {
        const body = header.nextElementSibling;
        const icon = header.querySelector('.order-chevron');
        const isOpen = body.style.display === 'block';
        body.style.display = isOpen ? 'none' : 'block';
        icon.style.transform = isOpen ? 'rotate(0deg)' : 'rotate(180deg)';
    };

    document.addEventListener('DOMContentLoaded', () => {
        document.getElementById('order-sort')?.addEventListener('change', loadOrdini);
    });

    // Event Delegation per i click globali del profilo
    document.addEventListener('click', e => {
        const tabLink = e.target.closest('.profile-nav a[data-tab]');
        if (tabLink) {
            e.preventDefault();
            switchTab(tabLink.dataset.tab);
        }
        
        if (e.target.closest('#address-add-trigger')) toggleView('add-indirizzo');
        if (e.target.closest('[data-action="edit-dati"]')) toggleView('edit-dati');
        if (e.target.closest('[data-action="edit-password"]')) toggleView('edit-password');
    });

    window.switchTab = switchTab;
    window.toggleView = toggleView;
})();

// Intercetta il form di logout
document.getElementById('logoutForm')?.addEventListener('submit', async e => {
    e.preventDefault();
    try {
        const res = await fetch(e.target.action, { method: 'POST', headers: { 'X-Requested-With': 'XMLHttpRequest' } });
        const data = await res.json();
        if (data.success) {
            CustomModal.show({
                title: 'Logout', text: 'Logout eseguito con successo!', icon: 'success', confirmButtonText: 'Ok'
            }).then((result) => {
                if (result.isConfirmed) {
                    window.location.href = e.target.action.replace('/common/logout', '/view/home.jsp');
                }
            });
        }
    } catch (err) { console.error('Errore durante il logout', err); }
});
