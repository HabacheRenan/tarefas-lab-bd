<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Lista de Clientes</title>
    <style>
        body { font-family: Arial; margin: 20px; }
        table { border-collapse: collapse; width: 100%; }
        th, td { border: 1px solid #ddd; padding: 8px; text-align: left; }
        th { background-color: #4CAF50; color: white; }
        .btn {
            display: inline-block;
            padding: 8px 12px;
            margin: 2px;
            text-decoration: none;
            border-radius: 4px;
        }
        .btn-novo { background-color: #4CAF50; color: white; }
        .btn-editar { background-color: #2196F3; color: white; }
        .btn-excluir { background-color: #f44336; color: white; }
        .sucesso { background-color: #d4edda; color: #155724; padding: 10px; margin: 10px 0; }
        .erro { background-color: #f8d7da; color: #721c24; padding: 10px; margin: 10px 0; }
    </style>
</head>
<body>
    <h1>Clientes</h1>
    
    <c:if test="${not empty mensagem}">
        <div class="${tipoMensagem}">${mensagem}</div>
    </c:if>
    
    <a href="form-cliente.jsp" class="btn btn-novo">Novo Cliente</a>
    
    <table>
        <tr>
            <th>CPF</th>
            <th>Nome</th>
            <th>Email</th>
            <th>Limite</th>
            <th>Ações</th>
        </tr>
        <c:forEach var="c" items="${clientes}">
            <tr>
                <td>${c.cpfFormatado}</td>
                <td>${c.nome}</td>
                <td>${c.email}</td>
                <td>${c.limiteCredito}</td>
                <td>
                    <a href="cliente?acao=editar&cpf=${c.cpf}" class="btn btn-editar">Editar</a>
                    <a href="cliente?acao=excluir&cpf=${c.cpf}" class="btn btn-excluir" 
                       onclick="return confirm('Confirma exclusão?')">Excluir</a>
                </td>
            </tr>
        </c:forEach>
    </table>
</body>
</html>