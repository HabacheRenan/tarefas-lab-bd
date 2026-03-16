<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="br.com.livraria.model.Autor" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>${autor == null ? 'Novo Autor' : 'Editar Autor'}</title>
    <style>
        body { font-family: Arial, sans-serif; margin: 20px; }
        .form-container { max-width: 500px; margin: 0 auto; }
        .form-group { margin-bottom: 15px; }
        label { display: block; margin-bottom: 5px; font-weight: bold; }
        input[type="text"], input[type="date"], textarea {
            width: 100%; padding: 8px; border: 1px solid #ddd; border-radius: 4px;
        }
        textarea { height: 100px; }
        .btn-submit {
            background-color: #4CAF50; color: white; padding: 10px 20px;
            border: none; border-radius: 4px; cursor: pointer;
        }
        .btn-cancel {
            background-color: #f44336; color: white; padding: 10px 20px;
            text-decoration: none; border-radius: 4px; margin-left: 10px;
        }
    </style>
</head>
<body>
    <div class="form-container">
        <h1>${autor == null ? 'Novo Autor' : 'Editar Autor'}</h1>
        
        <form action="${pageContext.request.contextPath}/autor/${autor == null ? 'inserir' : 'atualizar'}" method="post">
            <c:if test="${autor != null}">
                <input type="hidden" name="id" value="${autor.id}">
            </c:if>
            
            <div class="form-group">
                <label for="nome">Nome:</label>
                <input type="text" id="nome" name="nome" value="${autor.nome}" required>
            </div>
            
            <div class="form-group">
                <label for="dataNascimento">Data de Nascimento:</label>
                <input type="date" id="dataNascimento" name="dataNascimento" 
                       value="${autor.dataNascimento}">
            </div>
            
            <div class="form-group">
                <label for="pais">País de Nascimento:</label>
                <select id="pais" name="pais" required>
                    <option value="">Selecione...</option>
                    <option value="Brasil" ${autor.paisNascimento == 'Brasil' ? 'selected' : ''}>Brasil</option>
                    <option value="Estados Unidos" ${autor.paisNascimento == 'Estados Unidos' ? 'selected' : ''}>Estados Unidos</option>
                    <option value="Inglaterra" ${autor.paisNascimento == 'Inglaterra' ? 'selected' : ''}>Inglaterra</option>
                    <option value="Alemanha" ${autor.paisNascimento == 'Alemanha' ? 'selected' : ''}>Alemanha</option>
                </select>
            </div>
            
            <div class="form-group">
                <label for="biografia">Biografia:</label>
                <textarea id="biografia" name="biografia">${autor.biografia}</textarea>
            </div>
            
            <div>
                <button type="submit" class="btn-submit">Salvar</button>
                <a href="${pageContext.request.contextPath}/autor/" class="btn-cancel">Cancelar</a>
            </div>
        </form>
    </div>
</body>
</html>