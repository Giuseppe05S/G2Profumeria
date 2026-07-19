<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<%
    model.bean.UtenteBean _u = (model.bean.UtenteBean) session.getAttribute("utente");
    String _uNome = (_u != null && _u.getNome()     != null) ? _u.getNome().replace("\"", "&quot;")     : "";
    String _uCognome = (_u != null && _u.getCognome()  != null) ? _u.getCognome().replace("\"", "&quot;")  : "";
    String _uTelefono = (_u != null && _u.getTelefono() != null) ? _u.getTelefono().replace("\"", "&quot;") : "";
    String _uEmail = (_u != null && _u.getEmail()    != null) ? _u.getEmail().replace("\"", "&quot;")    : "";
    String _uTelDisplay = (_u != null && _u.getTelefono() != null && !_u.getTelefono().isEmpty()) ? _u.getTelefono() : "\u2014";
%>
<!DOCTYPE html>
<html lang="it">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Profumeria G² - Profilo</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/global.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/footer.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/custom-modal.css">

    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/profilo.css?v=fix1">
</head>
<body data-nome="<%= _uNome %>" data-cognome="<%= _uCognome %>" data-telefono="<%= _uTelefono %>" data-email="<%= _uEmail %>">

<jsp:include page="/include/header.jsp" />

<div class="profile-page-wrapper">

    <!-- SIDEBAR -->
    <aside class="profile-sidebar">
        <div class="profile-user-avatar">
            <div class="avatar-circle">
                <i class="fa-solid fa-user"></i>
            </div>
            <h3 id="sidebarFullName"><%= _uNome %> <%= _uCognome %></h3>
            <div class="user-email"><%= _uEmail %></div>
        </div>

        <ul class="profile-nav">
            <li>
                <a href="#" class="profile-nav-link active" data-tab="dati" id="nav-dati">
                    <i class="fa-regular fa-id-card"></i> Dati personali
                </a>
            </li>
            <li>
                <a href="#" class="profile-nav-link" data-tab="indirizzi" id="nav-indirizzi">
                    <i class="fa-solid fa-location-dot"></i> Indirizzi
                </a>
            </li>
            <li>
                <a href="#" class="profile-nav-link" data-tab="ordini" id="nav-ordini">
                    <i class="fa-solid fa-box-open"></i> I miei ordini
                </a>
            </li>
        </ul>

        <form id="logoutForm" action="${pageContext.request.contextPath}/common/logout" method="POST">
            <button type="submit" class="sidebar-logout-btn">
                <i class="fa-solid fa-arrow-right-from-bracket"></i> Esci
            </button>
        </form>
    </aside>


    <main class="profile-content">

        <!-- ─ DATI PERSONALI ─ -->
        <section id="tab-dati" class="profile-section active">
            
            <div id="view-dati">
                <h2 class="section-title">Dati personali</h2>
                <p class="section-subtitle">Visualizza e aggiorna le tue informazioni.</p>

                <div class="data-row">
                    <div class="data-row-info">
                        <div class="data-row-icon"><i class="fa-solid fa-user"></i></div>
                        <div class="data-row-text">
                            <h4>Nome e Cognome</h4>
                            <p id="disp-nome"><%= _uNome %> <%= _uCognome %></p>
                        </div>
                    </div>
                    <button type="button" class="btn-edit-inline" data-action="edit-dati">Modifica</button>
                </div>

                <div class="data-row">
                    <div class="data-row-info">
                        <div class="data-row-icon"><i class="fa-solid fa-phone"></i></div>
                        <div class="data-row-text">
                            <h4>Telefono</h4>
                            <p id="disp-telefono"><%= _uTelDisplay %></p>
                        </div>
                    </div>
                    <button type="button" class="btn-edit-inline" data-action="edit-dati">Modifica</button>
                </div>

                <div class="data-row">
                    <div class="data-row-info">
                        <div class="data-row-icon"><i class="fa-regular fa-envelope"></i></div>
                        <div class="data-row-text">
                            <h4>Email</h4>
                            <p id="disp-email"><%= _uEmail %></p>
                        </div>
                    </div>
                    <button type="button" class="btn-edit-inline" data-action="edit-dati">Modifica</button>
                </div>

                <div class="data-row">
                    <div class="data-row-info">
                        <div class="data-row-icon"><i class="fa-solid fa-lock"></i></div>
                        <div class="data-row-text">
                            <h4>Password</h4>
                            <p>••••••••••</p>
                        </div>
                    </div>
                    <button type="button" class="btn-edit-inline" data-action="edit-password">Modifica</button>
                </div>
            </div>

            <!-- FORM MODIFICA DATI (Nascosto di default) -->
            <div id="form-dati-container" style="display: none;">
                <h2 class="section-title">Modifica Dati</h2>
                <p class="section-subtitle">Aggiorna le tue informazioni personali.</p>
                <form id="edit-dati-form" class="profile-form">
                    <div class="form-group" style="margin-bottom: 15px;">
                        <label>Nome</label>
                        <input type="text" id="input-nome" name="nome" class="profile-input" required value="<%= _uNome %>" oninput="this.value = this.value.replace(/[\d]/g, '')">
                    </div>
                    <div class="form-group" style="margin-bottom: 15px;">
                        <label>Cognome</label>
                        <input type="text" id="input-cognome" name="cognome" class="profile-input" required value="<%= _uCognome %>" oninput="this.value = this.value.replace(/[\d]/g, '')">
                    </div>
                    <div class="form-group" style="margin-bottom: 15px;">
                        <label>Telefono</label>
                        <input type="tel" id="input-telefono" name="telefono" class="profile-input" required value="<%= _uTelefono %>" oninput="this.value = this.value.replace(/[^0-9]/g, '')">
                    </div>
                    <div class="form-group" style="margin-bottom: 20px;">
                        <label>Email</label>
                        <input type="email" id="input-email" name="email" class="profile-input" required value="<%= _uEmail %>">
                    </div>
                    <div class="form-actions">
                        <button type="button" class="btn-secondary" onclick="toggleView('view-dati')">Annulla</button>
                        <button type="submit" class="btn-primary">Salva Modifiche</button>
                    </div>
                </form>
            </div>

            <!-- FORM MODIFICA PASSWORD (Nascosto di default) -->
            <div id="form-password-container" style="display: none;">
                <h2 class="section-title">Modifica Password</h2>
                <p class="section-subtitle">Scegli una nuova password sicura.</p>
                <form id="edit-password-form" class="profile-form">
                    <div class="form-group" style="margin-bottom: 15px;">
                        <label>Vecchia Password</label>
                        <input type="password" id="input-old-password" name="oldPassword" class="profile-input" required>
                    </div>
                    <div class="form-group" style="margin-bottom: 15px;">
                        <label>Nuova Password</label>
                        <input type="password" id="input-password" name="password" class="profile-input" required minlength="8">
                    </div>
                    <div class="form-group" style="margin-bottom: 20px;">
                        <label>Conferma Nuova Password</label>
                        <input type="password" id="input-confirm-password" name="confirmPassword" class="profile-input" required>
                    </div>
                    <div class="form-actions">
                        <button type="button" class="btn-secondary" onclick="toggleView('view-dati')">Annulla</button>
                        <button type="submit" class="btn-primary">Aggiorna Password</button>
                    </div>
                </form>
            </div>

        </section>

        <!-- ─ INDIRIZZI ─ -->
        <section id="tab-indirizzi" class="profile-section">
            <div id="view-indirizzi">
                <h2 class="section-title">Indirizzi</h2>
                <p class="section-subtitle">Gestisci i tuoi indirizzi di spedizione.</p>
                <div class="address-grid" id="addresses-container">
                    <div class="address-add-card" id="address-add-trigger">
                        <i class="fa-solid fa-plus"></i>
                        <span>Aggiungi un indirizzo</span>
                    </div>
                </div>
            </div>

            <!-- FORM AGGIUNGI INDIRIZZO (Nascosto di default) -->
            <div id="form-indirizzo-container" style="display: none;">
                <h2 class="section-title">Nuovo Indirizzo</h2>
                <form id="add-indirizzo-form" class="profile-form">
                    <div class="form-group" style="margin-bottom: 15px;">
                        <input type="text" id="input-via" name="via" class="profile-input" placeholder="Via e numero civico" required>
                    </div>
                    <div class="form-group" style="margin-bottom: 15px;">
                        <input type="text" id="input-citta" name="citta" class="profile-input" placeholder="Città" oninput="this.value = this.value.replace(/[\d]/g, '')" required>
                    </div>
                    <div class="form-group" style="margin-bottom: 15px;">
                        <input type="text" id="input-cap" name="cap" class="profile-input" placeholder="CAP" maxlength="5" oninput="this.value = this.value.replace(/[^0-9]/g, '')" required>
                    </div>
                    <div class="form-group" style="margin-bottom: 15px;">
                        <input type="text" id="input-paese" name="paese" class="profile-input" placeholder="Paese" oninput="this.value = this.value.replace(/[\d]/g, '')" required>
                    </div>
                    <div class="form-group" style="margin-bottom: 20px;">
                        <label style="display:flex;align-items:center;gap:8px;font-size:0.9rem;">
                            <input type="checkbox" id="input-pred" name="predefinito" value="true"> Imposta come predefinito
                        </label>
                    </div>
                    <div class="form-actions">
                        <button type="button" class="btn-secondary" onclick="toggleView('view-indirizzi')">Annulla</button>
                        <button type="submit" class="btn-primary">Aggiungi</button>
                    </div>
                </form>
            </div>

            <!-- FORM MODIFICA INDIRIZZO (Nascosto di default) -->
            <div id="form-edit-indirizzo-container" style="display: none;">
                <h2 class="section-title">Modifica Indirizzo</h2>
                <form id="edit-indirizzo-form" class="profile-form">
                    <input type="hidden" id="edit-input-id" name="id">
                    <div class="form-group" style="margin-bottom: 15px;">
                        <input type="text" id="edit-input-via" name="via" class="profile-input" placeholder="Via e numero civico" required>
                    </div>
                    <div class="form-group" style="margin-bottom: 15px;">
                        <input type="text" id="edit-input-citta" name="citta" class="profile-input" placeholder="Città" oninput="this.value = this.value.replace(/[\d]/g, '')" required>
                    </div>
                    <div class="form-group" style="margin-bottom: 15px;">
                        <input type="text" id="edit-input-cap" name="cap" class="profile-input" placeholder="CAP" maxlength="5" oninput="this.value = this.value.replace(/[^0-9]/g, '')" required>
                    </div>
                    <div class="form-group" style="margin-bottom: 15px;">
                        <input type="text" id="edit-input-paese" name="paese" class="profile-input" placeholder="Paese" oninput="this.value = this.value.replace(/[\d]/g, '')" required>
                    </div>
                    <div class="form-group" style="margin-bottom: 20px;">
                        <label style="display:flex;align-items:center;gap:8px;font-size:0.9rem;">
                            <input type="checkbox" id="edit-input-pred" name="predefinito" value="true"> Imposta come predefinito
                        </label>
                    </div>
                    <div class="form-actions">
                        <button type="button" class="btn-secondary" onclick="toggleView('view-indirizzi')">Annulla</button>
                        <button type="submit" class="btn-primary">Salva Modifiche</button>
                    </div>
                </form>
            </div>
        </section>

        <!-- ─ ORDINI ─ -->
        <section id="tab-ordini" class="profile-section">
            <h2 class="section-title">I miei ordini</h2>
            <p class="section-subtitle">Storico e stato dei tuoi acquisti.</p>
            <div class="order-toolbar">
                <select id="order-sort">
                    <option value="desc">Più recenti prima</option>
                    <option value="asc">Più vecchi prima</option>
                </select>
            </div>
            <div id="orders-container"></div>
        </section>

    </main>
</div>

<jsp:include page="/include/footer.jsp" />

<script src="${pageContext.request.contextPath}/js/custom-modal.js"></script>
<script src="${pageContext.request.contextPath}/js/profilo.js"></script>

</body>
</html>


