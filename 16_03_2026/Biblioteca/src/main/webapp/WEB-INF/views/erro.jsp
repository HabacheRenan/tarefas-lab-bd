<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" isErrorPage="true"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Erro</title>
    <style>
        .error-container {
            margin: 20px;
            padding: 20px;
            border: 1px solid #f44336;
            background-color: #ffebee;
            border-radius: 5px;
        }
        .error-message {
            color: #f44336;
            font-weight: bold;
        }
        .btn-back {
            background-color: #2196F3;
            color: white;
            padding: 10px 20px;
            text-decoration: none;
            border-radius: 3px;
            display: inline-block;
            margin-top: 20px;
        }
    </style>
</head>
<body>
    <div class="error-container">
        <h1>Ocorreu um Erro</h1>
        <p class="error-message">
            <%= request.getAttribute("error") != null ? 
                request.getAttribute("error") : 
                (exception != null ? exception.getMessage() : "Erro desconhecido") %>
        </p>
        <a href="javascript:history.back()" class="btn-back">Voltar</a>
    </div>
</body>
</html>