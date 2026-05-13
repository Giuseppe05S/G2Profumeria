<%--
  Created by IntelliJ IDEA.
  User: Giuseppe
  Date: 13/05/2026
  Time: 08:46
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>Accedi/Registrati</title>
    meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
    <style>
        body {
            display: flex;
            flex-direction: column;
            justify-content: flex-start;
            align-items: center;     /* Centra verticalmente */
            min-height: 100vh;       /* Occupa tutta l'altezza dello schermo */
            margin: 0;
            padding-top: 40px;
            background-color: #ffffff;
            box-sizing: border-box;
            font-family: Arial, sans-serif;
        }
        .logo {
            margin-bottom: 30px; /* Distanza tra il logo e il box di login */
        }

        .logo img {
            max-width: 350px; /* Regola questo valore per fare il logo più grande o più piccolo */
            height: auto;     /* Mantiene le proporzioni originali dell'immagine */
        }
        /* 2. Stile del tuo div "login" (il contenitore) */
        .login {
            background-color: #f4f4f4; /* Nuovo colore di sfondo del contenitore (grigio chiarissimo) */
            padding: 40px;
            border-radius: 15px;
            box-shadow: 0 4px 15px rgba(0, 0, 0, 0.1); /* Ombra leggermente più marcata */
            width: 300px;
        }

        /* 3. Stile extra per rendere più carini i campi di input (Opzionale ma consigliato) */
        .login input[type="email"],
        .login input[type="password"] {
            width: 100%;
            padding: 10px;
            margin-top: 5px;
            margin-bottom: 15px;
            border: 1px solid #ccc;
            border-radius: 5px; /* Bordi arrotondati anche per i campi di testo */
            box-sizing: border-box;
        }

        /* 4. Stile per il bottone di accesso */
        .login input[type="submit"] {
            width: 100%;
            background-color: #b8926a; /* Colore blu */
            color: white;
            padding: 10px;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            font-weight: bold;
            margin-top: 10px;
        }

        .login input[type="submit"]:hover {
            background-color: #b38842; /* Blu più scuro quando ci passi sopra col mouse */
        }

        .login a {
            display: block;
            text-align: center;
            margin-bottom: 15px;
            color: #b8926a;
            text-decoration: none;
            font-size: 0.9em;
        }
        .login a:hover{
            color: #b38842;
        }
        .login h1{
            text-align: center;
            color: #b8926a;
        }
        .login label{
            color: #b8926a;
        }
    </style>
</head>
<body>
    <div class="logo">
        <a href="${pageContext.request.contextPath}">
            <img src="${pageContext.request.contextPath}/images/header/logo_profumeria.png" alt="Logo Profumeria">
        </a>
    </div>
    <div class="login">
        <h1>Accedi</h1>
        <form method="post">
            <label for="email">Email</label><br>
            <input type="email" id="email" name="email"><br>
            <label for="password">Password</label><br>
            <input type="password" name="password"><br>
            <a href="register.jsp">Clicca qui per registrarti</a><br>
            <input type="submit" value="Accedi">
        </form>
    </div>
</body>
</html>
