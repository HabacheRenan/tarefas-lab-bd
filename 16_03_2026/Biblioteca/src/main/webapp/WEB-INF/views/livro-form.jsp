<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List, br.com.livraria.model.Autor, br.com.livraria.model.Livro" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>${livro == null ? 'Novo Livro' : 'Editar Livro'}</title>
    <style>
        body { font-family: Arial, sans-serif; margin: 20px; }
        .form-container { max-width: 500px; margin: 0 auto; }
        .form-group { margin-bottom: 15px; }
        label { display: block; margin-bottom: 5px; font-weight: bold; }
        input[type="text"], input[type="number"], select {
            width: 100%; padding: 8px; border: 1px solid #ddd; border-radius: 4px;
        }
        select[multiple] { height: 150px; }
        .btn-submit {
            background-color: #4CAF50; color: white; padding: 10px 20px;
            border: none; border-radius: 4px; cursor: pointer;
        }
        .btn-cancel {
            background-color: #f44336; color: white; padding: 10px 20px;
            text-decoration: none; border-radius: 4px; margin-left: 10px;
        }
        .help-text { font-size: 12px; color: #666; margin-top: 5px; }
    </style>
</head>
<body>
    <div class="form-container">
        <h1>${livro == null ? 'Novo Livro' : 'Editar Livro'}</h1>
        
        <form action="${pageContext.request.contextPath}/livro/${livro == null ? 'inserir' : 'atualizar'}" method="post">
            <c:if test="${livro != null}">
                <input type="hidden" name="codigo" value="${livro.codigo}">
            </c:if>
            
            <div class="form-group">
                <label for="isbn">ISBN (13 dígitos):</label>
                <input type="text" id="isbn" name="isbn" value="${livro.isbn}" 
                       pattern="[0-9]{13}" maxlength="13" required>
                <div class="help-text">Deve conter exatamente 13 dígitos numéricos</div>
            </div>
            
            <div class="form-group">
                <label for="nome">Nome do Livro:</label>
                <input type="text" id="nome" name="nome" value="${livro.nome}" required>
            </div>
            
            <div class="form-group">
                <label for="lingua">Idioma:</label>
                <input type="text" id="lingua" name="lingua" value="${livro.lingua}" 
                       placeholder="PT-BR">
                <div class="help-text">Se não preenchido, será PT-BR</div>
            </div>
            
            <div class="form-group">
                <label for="ano">Ano:</label>
                <input type="number" id="ano" name="ano" value="${livro.ano}" 
                       min="1990" max="2100" required>
                <div class="help-text">Ano mínimo: 1990</div>
            </div>
            
            <div class="form-group">
                <label for="autores">Autores:</label>
                <select id="autores" name="autores" multiple required>
                    <c:forEach var="autor" items="${autores}">
                        <option value="${autor.id}" 
                            <c:if test="${livro != null && livro.autores != null}">
                                <c:forEach var="autorLivro" items="${livro.autores}">
                                    <c:if test="${autorLivro.id == autor.id}">selected</c:if>
                                </c:forEach>
                            </c:if>
                        >${autor.nome}</option>
                    </c:forEach>
                </select>
                <div class="help-text">Segure Ctrl para selecionar múltiplos autores</div>
            </div>
            
            <div>
                <button type="submit" class="btn-submit">Salvar</button>
                <a href="${pageContext.request.contextPath}/livro/" class="btn-cancel">Cancelar</a>
            </div>
        </form>
    </div>
</body>
</html>