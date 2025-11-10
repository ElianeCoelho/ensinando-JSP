<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%
    request.setCharacterEncoding("UTF-8");

    String usuario = request.getParameter("usuario");
    String senha   = request.getParameter("senha");

    boolean correto = "admin".equals(usuario) && "123".equals(senha);
%>

<!DOCTYPE html>
<html lang="pt-br">
<head>
<meta charset="UTF-8">
<title>Resultado do Login</title>

<style>
    body {
        font-family: Arial, sans-serif;
        background: #f4f4f4;
        display: flex;
        justify-content: center;
        align-items: center;
        height: 100vh;
        margin: 0;
    }

    .container {
        background: white;
        padding: 30px;
        width: 400px;
        border-radius: 10px;
        box-shadow: 0 0 10px rgba(0,0,0,0.1);
        text-align: center;
    }

    .sucesso {
        color: #2e7d32;
        font-weight: bold;
        background: #c8e6c9;
        padding: 15px;
        border-radius: 5px;
        margin-bottom: 20px;
    }

    .erro {
        color: #c62828;
        font-weight: bold;
        background: #ffcdd2;
        padding: 15px;
        border-radius: 5px;
        margin-bottom: 20px;
    }

    button {
        padding: 10px 20px;
        background: #0277bd;
        border: none;
        color: white;
        border-radius: 5px;
        cursor: pointer;
        font-size: 15px;
    }

    button:hover {
        background: #015a8b;
    }

</style>
</head>
<body>

<div class="container">

<% if (correto) { %>

    <div class="sucesso">
        ✅ Login realizado com sucesso!  
        <br> Bem-vindo, <strong><%= usuario %></strong>!
    </div>

<% } else { %>

    <div class="erro">
        ❌ Usuário ou senha incorretos.  
        <br> Tente novamente.
    </div>

<% } %>

    <form action="index.jsp">
        <button type="submit">Voltar</button>
    </form>

</div>

</body>
</html>
