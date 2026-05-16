<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Profumeria G2 - Home</title>
    <!-- Bravissimo ad aver usato il contextPath qui! -->
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/home-theme.css">

</head>
<body>

<!-- Aggiunto lo slash iniziale ai percorsi -->
<jsp:include page="/include/header.jsp" />

<!-- In futuro, lo spazio tra header e footer sarà riempito dal contenuto della Home (es. lista profumi) -->

<jsp:include page="/include/footer.jsp" />

</body>
</html>