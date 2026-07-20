<%--
  Created by IntelliJ IDEA.
  User: Giuseppe
  Date: 15/05/2026
  Time: 20:28
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <title>Profumeria G² - Registrazione</title>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/global.css">
    <link rel="stylesheet" href="/css/footer.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/auth.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/responsive.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/custom-modal.css">
</head>
<body>
<jsp:include page="/include/header.jsp" />
<div class="container-login">
    <div class="login register-box">
        <h1>Crea un account</h1>

        <button type="button" class="btn-google" onclick="alert('Registrazione con Google simulata'); return false;">
            <svg viewBox="0 0 24 24" xmlns="http://www.w3.org/2000/svg">
                <path d="M22.56 12.25c0-.78-.07-1.53-.2-2.25H12v4.26h5.92c-.26 1.37-1.04 2.53-2.21 3.31v2.77h3.57c2.08-1.92 3.28-4.74 3.28-8.09z" fill="#4285F4"/>
                <path d="M12 23c2.97 0 5.46-.98 7.28-2.66l-3.57-2.77c-.98.66-2.23 1.06-3.71 1.06-2.86 0-5.29-1.93-6.16-4.53H2.18v2.84C3.99 20.53 7.7 23 12 23z" fill="#34A853"/>
                <path d="M5.84 14.09c-.22-.66-.35-1.36-.35-2.09s.13-1.43.35-2.09V7.07H2.18C1.43 8.55 1 10.22 1 12s.43 3.45 1.18 4.93l2.85-2.22.81-.62z" fill="#FBBC05"/>
                <path d="M12 5.38c1.62 0 3.06.56 4.21 1.64l3.15-3.15C17.45 2.09 14.97 1 12 1 7.7 1 3.99 3.47 2.18 7.07l3.66 2.84c.87-2.6 3.3-4.53 6.16-4.53z" fill="#EA4335"/>
            </svg>
            Registrati con Google
        </button>

        <div class="auth-divider"><span>oppure con l'email</span></div>
        <c:if test="${not empty param.error}">
        <div class="messaggio-errore">
            <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                <circle cx="12" cy="12" r="10"></circle>
                <line x1="12" y1="8" x2="12" y2="12"></line>
                <line x1="12" y1="16" x2="12.01" y2="16"></line>
            </svg>

            <span>
                <c:choose>
                    <c:when test="${param.error == 'empty_fields'}">Tutti i campi sono obbligatori.</c:when>
                    <c:when test="${param.error == 'email_exists'}">Esiste gi&agrave; un account con questa email.</c:when>
                    <c:when test="${param.error == 'invalid_nome'}">Nome non valido.</c:when>
                    <c:when test="${param.error == 'invalid_cognome'}">Cognome non valido.</c:when>
                    <c:when test="${param.error == 'invalid_email'}">Email non valida.</c:when>
                    <c:when test="${param.error == 'invalid_password'}">La password non rispetta i requisiti di sicurezza.</c:when>
                    <c:when test="${param.error == 'invalid_conferma'}">Le password non coincidono.</c:when>
                    <c:otherwise>Errore durante la registrazione.</c:otherwise>
                </c:choose>
            </span>
        </div>
        </c:if>
        <form class="register-form" id="register-form" action="${pageContext.request.contextPath}/register" method="post">
        <div id="js-error-msg" class="messaggio-errore full-width" style="display:none; width:100%; margin-bottom: 15px;">
            <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                <circle cx="12" cy="12" r="10"></circle>
                <line x1="12" y1="8" x2="12" y2="12"></line>
                <line x1="12" y1="16" x2="12.01" y2="16"></line>
            </svg>
            <span id="js-error-text"></span>
        </div>

        <div class="form-group">
            <label for="nome">Nome</label>
            <input type="text" id="nome" name="nome" placeholder="Es. Mario" oninput="this.value = this.value.replace(/[\d]/g, '')" required>
        </div>
        <div class="form-group">
            <label for="cognome">Cognome</label>
            <input type="text" id="cognome" name="cognome" placeholder="Es. Rossi" oninput="this.value = this.value.replace(/[\d]/g, '')" required>
        </div>

        <div class="form-group full-width">
            <label for="telefono">Telefono</label>
            <input type="tel" id="telefono" name="telefono" placeholder="Es. 3331234567" oninput="this.value = this.value.replace(/[^0-9]/g, '')">
        </div>

        <div class="form-group full-width">
            <label for="email">Email</label>
            <input type="email" id="email" name="email" placeholder="Es. mario.rossi@email.com" required>
        </div>
        <div class="form-group full-width">
            <label for="password">Password</label>
            <div class="password-wrapper">
                <input type="password" id="password" name="password" placeholder="Inserisci una password sicura" required>
                <i class="fa-regular fa-eye toggle-password-icon" tabindex="0" role="button" aria-label="Mostra o nascondi password" onclick="togglePasswordVisibility('password', this)" onkeydown="if(event.key === 'Enter'){this.click();}"></i>
            </div>
            <ul style="font-size: 0.8rem; color: #666; margin-top: 5px; padding-left: 20px; font-family: var(--font-body); list-style-type: disc;">
                <li>Almeno 8 caratteri</li>
                <li>Almeno una lettera maiuscola e una minuscola</li>
                <li>Almeno un numero</li>
                <li>Almeno un carattere speciale (@, $, !, %, *, ?, &, ., -, _)</li>
            </ul>
        </div>
        
        <div class="form-group full-width">
            <input type="submit" value="Crea Account">
        </div>
    </form>
    
    <a href="${pageContext.request.contextPath}/view/login.jsp" class="auth-footer-link">
        Hai già un account? <span>Accedi ora</span>
    </a>
    </div>
</div>
<jsp:include page="/include/footer.jsp" />

<c:if test="${not empty param.error}">
    <script>
        document.addEventListener("DOMContentLoaded", function() {
            let msg = "Errore durante la registrazione.";
            if ("${param.error}" === "empty_fields") msg = "Tutti i campi sono obbligatori.";
            if ("${param.error}" === "email_exists") msg = "Esiste già un account con questa email.";
            CustomModal.show({
                icon: 'error',
                title: 'Registrazione Fallita',
                text: msg,
                confirmButtonColor: 'var(--color-brown-red)'
            });
        });
    </script>
</c:if>
    <script>
document.addEventListener('DOMContentLoaded', function() {
    const form = document.getElementById('register-form');
    const errorBox = document.getElementById('js-error-msg');
    const errorText = document.getElementById('js-error-text');

    form.addEventListener('submit', function(e) {
        const nome = document.getElementById('nome').value.trim();
        const cognome = document.getElementById('cognome').value.trim();
        const email = document.getElementById('email').value.trim();
        const password = document.getElementById('password').value;

        const nameRegex = /^[a-zA-ZÀ-ÿ\s']{2,50}$/;
        const emailRegex = /^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$/;
        const passwordRegex = /^(?=.*[a-z])(?=.*[A-Z])(?=.*\d)(?=.*[@$!%*?&\.\-_])[A-Za-z\d@$!%*?&\.\-_]{8,}$/;

        let error = "";

        if (!nameRegex.test(nome)) {
            error = "Il nome non è valido.";
        } else if (!nameRegex.test(cognome)) {
            error = "Il cognome non è valido.";
        } else if (!emailRegex.test(email)) {
            error = "L'email non è in un formato valido.";
        } else if (!passwordRegex.test(password)) {
            error = "La password deve contenere almeno 8 caratteri, una maiuscola, una minuscola, un numero e un carattere speciale.";
        }

        if (error) {
            e.preventDefault();
            errorText.textContent = error;
            errorBox.style.display = "flex";
        }
    });
});

function togglePasswordVisibility(inputId, iconElement) {
    const input = document.getElementById(inputId);
    if (input.type === 'password') {
        input.type = 'text';
        iconElement.classList.remove('fa-eye');
        iconElement.classList.add('fa-eye-slash');
    } else {
        input.type = 'password';
        iconElement.classList.remove('fa-eye-slash');
        iconElement.classList.add('fa-eye');
    }
}
</script>
</body>
</html>
