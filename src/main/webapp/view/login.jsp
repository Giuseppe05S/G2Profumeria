<%--
  Created by IntelliJ IDEA.
  User: Giuseppe
  Date: 13/05/2026
  Time: 08:46
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>Accedi/Registrati</title>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/home-theme.css">
</head>
<body>
    <jsp:include page="/include/header.jsp" />
    <div class="container-login">
        <div class="login">
            <h1>Accedi</h1>
            <form action="${pageContext.request.contextPath}/login" method="post">
                <label for="email">Email</label><br>
                <input type="email" id="email" name="email" required><br>
                <label for="password">Password</label><br>
                <input type="password" name="password" required><br>
                <a href="${pageContext.request.contextPath}/register">Clicca qui per registrarti</a><br>
                <input type="submit" value="Accedi">
            </form>
        </div>
    </div>
    <jsp:include page="/include/footer.jsp" />
</body>
</html>
