<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Lista de Livros</title>
    <style>
        table { border-collapse: collapse; width: 100%; }
        th, td { border: 1px solid #ddd; padding: 8px; text-align: left; }
        th { background-color: #2196F3; color: white; }
        .btn { padding: 5px 10px; text-decoration: none; color: white; border-radius: 3px; }
        .btn-edit { background-color: #2196F3; }
        .btn-delete { background-color: #f44336; }
        .btn-add { background-color: #4CAF50; margin-bottom: 10px; display: inline-block; }
        .btn-back { background-color: #666; }
        .autores-list { font-size: 12px; color: #666; }
    </style>
</head>
<body>
    <h1>Lista de Livros</h1>
    <div>
        <a href="${pageContext.request.contextPath}/livro/novo" class="btn btn-add">Novo Livro</a>
        <a href="${pageContext.request.contextPath}/" class="btn btn-back">Voltar</a>
    </div>
    
    <table>
        <thead>
            <tr>
                <th>Código</th>
                <th>ISBN</th>
                <th>Nome</th>
                <th>Idioma</th>
                <th>Ano</th>
                <th>Autores</th>
                <th>Ações</th>
            </tr>
        </thead>
        <tbody>
            <c:forEach var="livro" items="${livros}">
                <tr>
                    <td>${livro.codigo}</td>
                    <td>${livro.isbn}</td>
                    <td>${livro.nome}</td>
                    <td>${livro.lingua}</td>
                    <td>${livro.ano}</td>
                    <td>
                        <c:forEach var="autor" items="${livro.autores}" varStatus="status">
                            ${autor.nome}${!status.last ? ', ' : ''}
                        </c:forEach>
                    </td>
                    <td>
                        <a href="${pageContext.request.contextPath}/livro/editar?codigo=${livro.codigo}" class="btn btn-edit">Editar</a>
                        <a href="${pageContext.request.contextPath}/livro/deletar?codigo=${livro.codigo}" class="btn btn-delete" onclick="return confirm('Tem certeza?')">Deletar</a>
                    </td>
                </tr>
            </c:forEach>
        </tbody>
    </table>
</body>
</html>