<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List, br.com.livraria.model.Autor" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Lista de Autores</title>
    <style>
        table { border-collapse: collapse; width: 100%; }
        th, td { border: 1px solid #ddd; padding: 8px; text-align: left; }
        th { background-color: #4CAF50; color: white; }
        .btn { padding: 5px 10px; text-decoration: none; color: white; border-radius: 3px; }
        .btn-edit { background-color: #2196F3; }
        .btn-delete { background-color: #f44336; }
        .btn-add { background-color: #4CAF50; margin-bottom: 10px; display: inline-block; }
        .btn-back { background-color: #666; }
    </style>
</head>
<body>
    <h1>Lista de Autores</h1>
    <div>
        <a href="${pageContext.request.contextPath}/autor/novo" class="btn btn-add">Novo Autor</a>
        <a href="${pageContext.request.contextPath}/" class="btn btn-back">Voltar</a>
    </div>
    
    <table>
        <thead>
            <tr>
                <th>ID</th>
                <th>Nome</th>
                <th>Data Nascimento</th>
                <th>País</th>
                <th>Biografia</th>
                <th>Ações</th>
            </tr>
        </thead>
        <tbody>
            <c:forEach var="autor" items="${autores}">
                <tr>
                    <td>${autor.id}</td>
                    <td>${autor.nome}</td>
                    <td>${autor.dataNascimento}</td>
                    <td>${autor.paisNascimento}</td>
                    <td>${autor.biografia}</td>
                    <td>
                        <a href="${pageContext.request.contextPath}/autor/editar?id=${autor.id}" class="btn btn-edit">Editar</a>
                        <a href="${pageContext.request.contextPath}/autor/deletar?id=${autor.id}" class="btn btn-delete" onclick="return confirm('Tem certeza?')">Deletar</a>
                    </td>
                </tr>
            </c:forEach>
        </tbody>
    </table>
</body>
</html>