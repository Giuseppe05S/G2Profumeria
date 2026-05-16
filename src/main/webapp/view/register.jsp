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
        <p class="messaggio-errore">${param.error}</p>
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
