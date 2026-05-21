<%--
  Created by IntelliJ IDEA.
  User: Giuseppe
  Date: 15/05/2026
  Time: 20:28
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>Registrazione</title>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/home-theme.css">
</head>
<body>
<jsp:include page="/include/header.jsp" />
<%--
<div class="container-login">
    <div class="login">
        <h1>Registrazione</h1>
        <form action="${pageContext.request.contextPath}/register" method="post">
            <label for="nome">Nome</label><br>
            <input type="text" id="nome" name="nome"><br>
            <label for="cognome">Cognome</label>
            <input type="text" id="cognome" name="cognome"><br>
            <label for="telefono">Telefono</label><br>
            <input type="text" name="telefono" id="telefono" pattern="310/[0-9]{6,7}"><br>
            <label for="email">Email</label><br>
            <input type="email" id="email" name="email"><br>
            <label for="password">Password</label><br>
            <input type="password" id="password" name="password"><br>
            <input type="submit" value="Accedi">
        </form>
    </div>
</div>
--%>
<div class="container-login">
    <div class="login register-box">
        <h1>Registrati</h1>
        <% if (request.getParameter("error") != null) { %>
        <div class="messaggio-errore">
            <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                <circle cx="12" cy="12" r="10"></circle>
                <line x1="12" y1="8" x2="12" y2="12"></line>
                <line x1="12" y1="16" x2="12.01" y2="16"></line>
            </svg>

            <span><%= request.getParameter("error") %></span>
        </div>
        <% } %>
        <form class="register-form" action="${pageContext.request.contextPath}/register" method="post">

        <div class="form-group">
            <label for="nome">Nome</label>
            <input type="text" id="nome" name="nome" required>
        </div>
        <div class="form-group">
            <label for="cognome">Cognome</label>
            <input type="text" id="cognome" name="cognome" required>
        </div>

        <div class="form-group full-width">
            <label for="telefono">Telefono</label>
            <input type="tel" id="telefono" name="telefono">
        </div>

        <div class="form-group">
            <label for="email">Email</label>
            <input type="email" id="email" name="email" required>
        </div>
        <div class="form-group">
            <label for="password">Password</label>
            <input type="password" id="password" name="password" required>
        </div>

        <div class="form-group full-width">
            <input type="submit" value="Crea Account">
        </div>

    </form>
    </div>
</div>
<jsp:include page="/include/footer.jsp" />
</body>
</html>
