<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="it">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Profumeria G² - Admin Dashboard</title>
    
    <!-- Global and Component CSS -->
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/global.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/admin_dashboard.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/custom-modal.css">
    
    <!-- FontAwesome -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
</head>
<body class="admin-body">

    <!-- Sidebar fissa a sinistra -->
    <aside class="admin-sidebar" id="adminSidebar">
        <div class="sidebar-header">
            <div class="admin-avatar">
                <i class="fa-solid fa-user-shield"></i>
            </div>
            <div class="admin-info">
                <h3>Admin Panel</h3>
                <p>Gestione Database</p>
            </div>
        </div>
        
        <nav class="sidebar-nav" id="sidebarNav">
            <a href="#" class="nav-item" data-entity="profumi">
                <i class="fa-solid fa-bottle-droplet"></i> Profumi
            </a>
            <a href="#" class="nav-item" data-entity="ordini">
                <i class="fa-solid fa-shopping-cart"></i> Ordini
            </a>
            <a href="#" class="nav-item" data-entity="brands">
                <i class="fa-solid fa-tag"></i> Brands
            </a>
            <a href="#" class="nav-item" data-entity="utenti">
                <i class="fa-solid fa-users"></i> Utenti
            </a>
        </nav>
        
        <div class="sidebar-footer">
            <form id="adminLogoutForm" action="${pageContext.request.contextPath}/common/logout" method="POST" style="margin-bottom: 10px; width: 100%;">
                <button type="submit" class="btn-return" style="width: 100%; border: none; background: #e74c3c; color: white; cursor: pointer; text-align: left; padding: 12px 20px; font-size: 15px; font-weight: 500; display: flex; align-items: center; gap: 10px; transition: all 0.3s ease;">
                    <i class="fa-solid fa-arrow-right-from-bracket"></i> Esci
                </button>
            </form>
            <a href="${pageContext.request.contextPath}/home" class="btn-return">
                <i class="fa-solid fa-arrow-left"></i> Torna al sito
            </a>
        </div>
    </aside>

    <!-- Main Content a destra -->
    <main class="admin-main">
        <header class="admin-header">
            <h1 id="currentEntityTitle">Seleziona un'entità</h1>
        </header>

        <div class="admin-content" id="adminContent" style="display: none;">
            
            <!-- Cards Conta Record e Aggiungi -->
            <div class="admin-cards">
                <div class="admin-card stats-card">
                    <div class="card-icon">
                        <i class="fa-solid fa-database"></i>
                    </div>
                    <div class="card-data">
                        <span class="stat-number" id="totalRecords">0</span>
                        <span class="stat-label" id="entityNamePlural">Record totali</span>
                    </div>
                </div>
                
                <div class="admin-card action-card" id="addRecordCard" style="display: none; cursor: pointer; text-decoration: none; color: inherit;">
                    <div class="card-icon add-icon">
                        <i class="fa-solid fa-plus"></i>
                    </div>
                    <div class="card-data">
                        <span class="stat-label add-label" id="addRecordText">Aggiungi record</span>
                    </div>
                </div>
            </div>

            <!-- Barra di Ricerca Globale -->
            <div class="admin-search">
                <div class="search-wrapper">
                    <i class="fa-solid fa-magnifying-glass search-icon"></i>
                    <input type="text" id="searchInput" placeholder="Cerca in tutti i campi della tabella corrente...">
                </div>
            </div>

            <!-- Tabella Dati -->
            <div class="table-container">
                <table class="admin-table" id="dataTable">
                    <thead id="tableHead">
                        <!-- Intestazioni generate dinamicamente -->
                    </thead>
                    <tbody id="tableBody">
                        <!-- Righe generate dinamicamente -->
                    </tbody>
                </table>
                <div id="noDataMessage" class="no-data-message" style="display: none;">
                    Nessun record trovato.
                </div>
            </div>

        </div>
        
        <!-- Messaggio di benevenuto -->
        <div class="welcome-message" id="welcomeMessage">
            <i class="fa-solid fa-boxes-stacked"></i>
            <h2>Benvenuto nella Dashboard di Amministrazione</h2>
            <p>Seleziona una tabella dal menu a sinistra per visualizzare e gestire i dati.</p>
        </div>

    </main>
    

    <script>
        const contextPath = "${pageContext.request.contextPath}";
    </script>

    <jsp:include page="/include/custom_modal.jsp" />
    <script src="${pageContext.request.contextPath}/js/custom-modal.js"></script>
    <script src="${pageContext.request.contextPath}/js/admin_dashboard.js"></script>
</body>
</html>
