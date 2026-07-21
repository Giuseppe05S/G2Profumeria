<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <title>Profumeria G² - Login</title>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/global.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/footer.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/auth.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/responsive.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/custom-modal.css">
</head>
<body>
    <jsp:include page="/include/header.jsp" />
    <div class="container-login">
        <div class="login">
            <h1>Bentornato</h1>
            
            <button type="button" class="btn-google" onclick="alert('Accesso con Google simulato'); return false;">
                <svg viewBox="0 0 24 24" xmlns="http://www.w3.org/2000/svg">
                    <path d="M22.56 12.25c0-.78-.07-1.53-.2-2.25H12v4.26h5.92c-.26 1.37-1.04 2.53-2.21 3.31v2.77h3.57c2.08-1.92 3.28-4.74 3.28-8.09z" fill="#4285F4"/>
                    <path d="M12 23c2.97 0 5.46-.98 7.28-2.66l-3.57-2.77c-.98.66-2.23 1.06-3.71 1.06-2.86 0-5.29-1.93-6.16-4.53H2.18v2.84C3.99 20.53 7.7 23 12 23z" fill="#34A853"/>
                    <path d="M5.84 14.09c-.22-.66-.35-1.36-.35-2.09s.13-1.43.35-2.09V7.07H2.18C1.43 8.55 1 10.22 1 12s.43 3.45 1.18 4.93l2.85-2.22.81-.62z" fill="#FBBC05"/>
                    <path d="M12 5.38c1.62 0 3.06.56 4.21 1.64l3.15-3.15C17.45 2.09 14.97 1 12 1 7.7 1 3.99 3.47 2.18 7.07l3.66 2.84c.87-2.6 3.3-4.53 6.16-4.53z" fill="#EA4335"/>
                </svg>
                Accedi con Google
            </button>

            <div class="auth-divider"><span>oppure con l'email</span></div>

            <form id="login-form" action="${pageContext.request.contextPath}/login" method="post">
                <div class="form-group">
                    <label for="email">Email</label>
                    <input type="email" id="email" name="email" placeholder="es. mariorossi@email.com" required>
                </div>
                <div class="form-group">
                    <label for="password">Password</label>
                    <div class="password-wrapper">
                        <input type="password" id="password" name="password" placeholder="********************" required>
                        <i class="fa-regular fa-eye toggle-password-icon" tabindex="0" role="button" aria-label="Mostra o nascondi password" onclick="togglePasswordVisibility('password', this)" onkeydown="if(event.key === 'Enter'){this.click();}"></i>
                    </div>
                </div>
                <input type="submit" value="Accedi">
            </form>

            <a href="${pageContext.request.contextPath}/register" class="auth-footer-link">
                Non hai un account? <span>Registrati ora</span>
            </a>
        </div>
    </div>
    <jsp:include page="/include/footer.jsp" />

    <script src="${pageContext.request.contextPath}/js/custom-modal.js"></script>
    <c:if test="${not empty param.error}">
        <script>
            document.addEventListener("DOMContentLoaded", function() {
                let msg = "Credenziali non valide.";
                if ("${param.error}" === "empty_fields") msg = "Tutti i campi sono obbligatori.";
                else if ("${param.error}" === "invalid_email") msg = "Formato email non valido.";
                CustomModal.show({
                    icon: 'error',
                    title: 'Accesso non riuscito',
                    text: msg,
                    confirmButtonColor: 'var(--color-brown-red)'
                });
            });
        </script>
    </c:if>
    <script>
    document.addEventListener('DOMContentLoaded', function() {
        const form = document.getElementById('login-form');
        form.addEventListener('submit', function(e) {
            const email = document.getElementById('email').value.trim();
            const password = document.getElementById('password').value.trim();
            const emailRegex = /^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$/;

            let errorMsg = "";
            if (!email || !password) {
                errorMsg = "Tutti i campi sono obbligatori.";
            } else if (!emailRegex.test(email)) {
                errorMsg = "Inserisci un'email valida.";
            }

            if (errorMsg !== "") {
                e.preventDefault();
                CustomModal.show({
                    icon: 'error',
                    title: 'Errore',
                    text: errorMsg,
                    confirmButtonColor: 'var(--color-brown-red)'
                });
            }
        });
    });
    </script>
    <script>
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
