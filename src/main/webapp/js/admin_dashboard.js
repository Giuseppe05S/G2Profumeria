/**
 * ADMIN DASHBOARD LOGIC
 * Architettura Configuration-Driven per facile integrazione con i DAO (presenti e futuri).
 */

// ==========================================
// 1. CONFIGURAZIONE ENTITÀ (Configuration-Driven)
// ==========================================
// Qui definisci le tabelle del database. Per aggiungere una nuova tabella dal DAO, 
// basta aggiungere un nuovo oggetto a questo dizionario.
const adminConfig = {
    profumi: {
        name: "Profumi",
        singular: "Profumo",
        icon: "fa-bottle-droplet",
        endpoint: contextPath + "/admin/ajax/profumi",
        primaryKey: "idProfumo",
        fields: [
            { key: "idProfumo", label: "ID Profumo", type: "text", required: true },
            { key: "nome", label: "Nome", type: "text", required: true },
            { key: "idMarchio", label: "Brand", type: "fk", fkEntity: "brands", required: true },
            { key: "annoUscita", label: "Anno", type: "text" },
            { key: "genere", label: "Genere", type: "select", options: ["Uomo", "Donna", "Unisex", "Neutro"] },
            { key: "concentrazione", label: "Concentrazione", type: "text" },
            { key: "collezione", label: "Collezione", type: "text" },
            { key: "formati", label: "Formati", type: "custom", render: function(row) {
                if (!row.formati || row.formati.length === 0) return '-';
                return row.formati.map(f => {
                    let priceHtml = f.prezzoScontato > 0 ? `<del>&euro;${f.prezzo.toFixed(2)}</del> <strong style="color:var(--color-brown-red);">&euro;${f.prezzoScontato.toFixed(2)}</strong>` : `&euro;${f.prezzo.toFixed(2)}`;
                    return `<span style="white-space: nowrap;"><b>${f.formatoMl}ml</b> - ${priceHtml}</span>`;
                }).join('<br>');
            }},
            { key: "fotoPrincipale", label: "Foto Principale", type: "text" },
            { key: "descrizione", label: "Descrizione", type: "text", hidden: true },
            { key: "mediaVoti", label: "Media Voti", type: "number" },
            { key: "numeroVoti", label: "Numero Voti", type: "number" }
        ],
        canAdd: true,
        canEdit: true,
        servletPath: "/admin/GestioneProfumoServlet"
    },
    ordini: {
        name: "Ordini",
        singular: "Ordine",
        icon: "fa-shopping-cart",
        endpoint: contextPath + "/admin/ajax/ordini",
        primaryKey: "id",
        fields: [
            { key: "id", label: "ID Ordine", type: "text", required: true },
            { key: "idUtente", label: "Utente", type: "fk", fkEntity: "utenti", required: true },
            { key: "stato", label: "Stato", type: "select", options: ["in_attesa", "pagato", "spedito", "consegnato", "annullato"] },
            { key: "importoTotale", label: "Importo Totale", type: "number" },
            { key: "costoSpedizione", label: "Costo Sped.", type: "number" },
            { key: "dataOrdine", label: "Data Ordine", type: "text" },
            { key: "noteOrdine", label: "Note", type: "text" }
        ],
        canAdd: true,
        canEdit: true,
        servletPath: "/admin/GestioneOrdineServlet"
    },
    brands: {
        name: "Brands",
        singular: "Brand",
        icon: "fa-tag",
        endpoint: contextPath + "/admin/ajax/brands",
        primaryKey: "id",
        displayKey: "nome",
        fields: [
            { key: "id", label: "ID Brand", type: "text", required: true },
            { key: "nome", label: "Nome", type: "text", required: true },
            { key: "paese", label: "Paese", type: "text" },
            { key: "attivitaPrincipale", label: "Attività", type: "text" },
            { key: "sitoWeb", label: "Sito Web", type: "text" },
            { key: "urlLogo", label: "URL Logo", type: "text" }
        ],
        canAdd: true,
        canEdit: true,
        servletPath: "/admin/GestioneBrandServlet"
    },
    utenti: {
        name: "Utenti",
        singular: "Utente",
        icon: "fa-users",
        endpoint: contextPath + "/admin/ajax/utenti",
        primaryKey: "id",
        fields: [
            { key: "id", label: "ID", type: "text", hidden: true },
            { key: "nome", label: "Nome", type: "text", required: true },
            { key: "cognome", label: "Cognome", type: "text", required: true },
            { key: "email", label: "Email", type: "email", required: true },
            { key: "telefono", label: "Telefono", type: "text" },
            { key: "ruolo", label: "Ruolo", type: "select", options: ["cliente", "admin"] }
        ],
        canAdd: true,
        canEdit: true,
        servletPath: "/admin/GestioneUtenteServlet"
    }
};



// ==========================================
// 3. STATO DELL'APPLICAZIONE
// ==========================================
let currentEntityKey = null;
let currentData = [];
let currentAction = null; // 'add' o 'edit'
let selectedRecordId = null;

// ==========================================
// 4. ELEMENTI DOM
// ==========================================
const DOM = {
    sidebarNav: document.getElementById('sidebarNav'),
    currentEntityTitle: document.getElementById('currentEntityTitle'),
    adminContent: document.getElementById('adminContent'),
    welcomeMessage: document.getElementById('welcomeMessage'),
    totalRecords: document.getElementById('totalRecords'),
    entityNamePlural: document.getElementById('entityNamePlural'),
    searchInput: document.getElementById('searchInput'),
    tableHead: document.getElementById('tableHead'),
    tableBody: document.getElementById('tableBody'),
    noDataMessage: document.getElementById('noDataMessage'),
    addRecordCard: document.getElementById('addRecordCard'),
    addRecordText: document.getElementById('addRecordText')
};

// ==========================================
// 5. INIZIALIZZAZIONE E LOGICA SIDEBAR
// ==========================================
function initDashboard() {
    setupSidebarEvents();
    setupEventListeners();
}

function setupSidebarEvents() {
    document.querySelectorAll('.nav-item').forEach(item => {
        if (item.dataset.entity) {
            item.addEventListener('click', (e) => {
                e.preventDefault();
                // Gestione classe attiva
                document.querySelectorAll('.nav-item').forEach(el => el.classList.remove('active'));
                item.classList.add('active');
                
                loadEntityData(item.dataset.entity);
            });
        }
    });
}

// ==========================================
// 6. CARICAMENTO DATI ENTITÀ
// ==========================================
let currentFkData = {}; // Dati delle chiavi esterne per la vista corrente

async function fetchFromApi(endpoint) {
    try {
        const response = await fetch(endpoint);
        if (!response.ok) throw new Error("Network response was not ok");
        return await response.json();
    } catch (error) {
        console.error("Fetch fallita per", endpoint, error);
        return null;
    }
}

async function loadEntityData(entityKey) {
    currentEntityKey = entityKey;
    const config = adminConfig[entityKey];
    
    // Nascondi welcome, mostra content
    DOM.welcomeMessage.style.display = 'none';
    DOM.adminContent.style.display = 'block';
    
    // Aggiorna Headers
    DOM.currentEntityTitle.textContent = "Gestione " + config.name;
    DOM.entityNamePlural.textContent = config.name;

    // Gestione bottone Aggiungi
    if (config.canAdd) {
        DOM.addRecordCard.style.display = 'flex';
        DOM.addRecordText.textContent = "Aggiungi " + config.singular;
        DOM.addRecordCard.onclick = () => {
            window.location.href = contextPath + config.servletPath + "?azione=aggiungi";
        };
    } else {
        DOM.addRecordCard.style.display = 'none';
        DOM.addRecordCard.onclick = null;
    }
    
    // Pulisci ricerca
    DOM.searchInput.value = '';
    
    // Mostra loading state (opzionale)
    DOM.tableBody.innerHTML = '<tr><td colspan="10" class="text-center">Caricamento dati dal database...</td></tr>';
    
    // Svuotiamo i dati delle Foreign Key precedenti
    currentFkData = {};
    
    // Fetch Main Data
    const fetchedData = await fetchFromApi(config.endpoint);
    currentData = fetchedData || [];
    
    // Fetch Foreign Keys Data
    for (const field of config.fields) {
        if (field.type === 'fk' && adminConfig[field.fkEntity]) {
            const endpoint = adminConfig[field.fkEntity].endpoint;
            if (!currentFkData[endpoint]) {
                currentFkData[endpoint] = await fetchFromApi(endpoint);
            }
        }
    }
    
    renderTable();
}

// ==========================================
// 7. RENDER TABELLA E RICERCA
// ==========================================
function renderTable(searchTerm = "") {
    const config = adminConfig[currentEntityKey];
    
    DOM.tableHead.innerHTML = '';
    DOM.tableBody.innerHTML = '';
    
    // Header riga
    const trHead = document.createElement('tr');
    config.fields.forEach(field => {
        if(!field.hidden) {
            const th = document.createElement('th');
            th.textContent = field.label;
            trHead.appendChild(th);
        }
    });
    
    if (config.canEdit) {
        const thAzioni = document.createElement('th');
        thAzioni.textContent = 'Azioni';
        trHead.appendChild(thAzioni);
    }
    
    DOM.tableHead.appendChild(trHead);
    
    // Filtro dati in base alla ricerca (Full-Text)
    const lowerSearch = searchTerm.toLowerCase();
    const filteredData = currentData.filter(row => {
        if (!searchTerm) return true;
        // Cerca in tutte le properties visibili dell'oggetto
        return Object.values(row).some(val => 
            String(val).toLowerCase().includes(lowerSearch)
        );
    });
    
    // Aggiorna Statistiche
    DOM.totalRecords.textContent = filteredData.length;
    
    if (filteredData.length === 0) {
        DOM.noDataMessage.style.display = 'block';
        DOM.tableBody.parentElement.style.display = 'none';
        return;
    }
    
    DOM.noDataMessage.style.display = 'none';
    DOM.tableBody.parentElement.style.display = 'table';
    
    // Render Righe
    filteredData.forEach(row => {
        const tr = document.createElement('tr');
        
        config.fields.forEach(field => {
            if(!field.hidden) {
                const td = document.createElement('td');
                let cellValue = row[field.key];
                
                // Formattazione speciale
                if (field.type === 'custom' && typeof field.render === 'function') {
                    cellValue = field.render(row);
                } else if (field.type === 'fk' && adminConfig[field.fkEntity]) {
                    const relatedEntityConfig = adminConfig[field.fkEntity];
                    const fkData = currentFkData[relatedEntityConfig.endpoint];
                    if (fkData) {
                        const relatedRecord = fkData.find(r => String(r[relatedEntityConfig.primaryKey]) === String(cellValue));
                        if(relatedRecord && relatedEntityConfig.displayKey) {
                            cellValue = relatedRecord[relatedEntityConfig.displayKey] + " (ID: " + cellValue + ")";
                        }
                    }
                } else if (field.type === 'boolean') {
                    cellValue = cellValue ? '<i class="fa-solid fa-check text-success"></i>' : '<i class="fa-solid fa-xmark text-danger"></i>';
                }
                
                td.innerHTML = cellValue !== undefined && cellValue !== null ? cellValue : '-';
                tr.appendChild(td);
            }
        });
        
        if (config.canEdit) {
            const tdAzioni = document.createElement('td');
            let actionsHtml = '<a href="' + contextPath + config.servletPath + '?azione=modifica&id=' + row[config.primaryKey] + '" style="margin-right: 10px; font-size: 1.1em; text-decoration: none;" title="Modifica"><i class="fa-solid fa-pencil" style="color: #a22c29 !important;"></i></a> ';
            if (currentEntityKey === 'ordini') {
                actionsHtml += '<a href="javascript:void(0)" onclick="viewOrdineVoci(' + row[config.primaryKey] + ')" style="margin-right: 10px; font-size: 1.1em; text-decoration: none;" title="Vedi Voci Ordine"><i class="fa-solid fa-eye" style="color: #a22c29 !important;"></i></a> ';
            }
            actionsHtml += '<a href="' + contextPath + config.servletPath + '?azione=elimina&id=' + row[config.primaryKey] + '" style="font-size: 1.1em; text-decoration: none;" title="Elimina" onclick="return confirm(\'Sei sicuro di voler eliminare questo record?\');"><i class="fa-solid fa-trash" style="color: #a22c29 !important;"></i></a>';
            tdAzioni.innerHTML = actionsHtml;
            tr.appendChild(tdAzioni);
        }
        
        DOM.tableBody.appendChild(tr);
    });
}

function setupEventListeners() {
    // Ricerca
    DOM.searchInput.addEventListener('input', (e) => {
        renderTable(e.target.value);
    });
}

// Avvia l'app al caricamento della pagina
document.addEventListener('DOMContentLoaded', initDashboard);

// Intercetta il form di logout nella admin dashboard
document.addEventListener('DOMContentLoaded', () => {
    const adminLogoutForm = document.getElementById('adminLogoutForm');
    if (adminLogoutForm) {
        adminLogoutForm.addEventListener('submit', function(e) {
            e.preventDefault();
            const action = this.getAttribute('action');
            
            fetch(action, {
                method: 'POST',
                headers: {
                    'X-Requested-With': 'XMLHttpRequest'
                }
            })
            .then(res => res.json())
            .then(data => {
                if(data.success) {
                    CustomModal.show({
                        title: 'Logout Admin',
                        text: 'Logout eseguito con successo!',
                        icon: 'success',
                        confirmButtonText: 'Ok'
                    }).then(r => {
                        if (r.isConfirmed) {
                            window.location.href = this.action.replace('/common/logout', '/view/home.jsp');
                        }
                    });
                }
            })
            .catch(err => console.error('Errore durante il logout admin', err));
        });
    }
});

// Funzioni Globali per Azioni Custom
window.viewOrdineVoci = function(idOrdine) {
    const ordine = currentData.find(o => String(o.id) === String(idOrdine));
    if (!ordine || !ordine.voci || ordine.voci.length === 0) {
        CustomModal.show({title: 'Voci Ordine', text: 'Nessuna voce trovata per questo ordine.', icon: 'info'});
        return;
    }
    
    let html = `<table class="table table-striped text-start" style="width:100%; margin-top:15px; font-size: 0.9em;">
            <thead><tr><th>Profumo</th><th>Formato</th><th>Q.tà</th><th>Prezzo</th></tr></thead>
            <tbody>`;
            
    ordine.voci.forEach(v => {
        html += `<tr>
            <td>${v.nomeProfumo}</td>
            <td>${v.formatoMl} ml</td>
            <td>${v.quantita}</td>
            <td>&euro; ${v.prezzoUnitario.toFixed(2)}</td>
        </tr>`;
    });
    
    html += `</tbody></table>`;
    
    CustomModal.show({
        title: 'Dettaglio Ordine #' + idOrdine,
        html: html,
        confirmButtonText: 'Chiudi'
    });
};
