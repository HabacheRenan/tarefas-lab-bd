<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>  <!-- MUDOU AQUI -->
<%@ taglib uri="jakarta.tags.fmt" prefix="fmt" %>  <!-- MUDOU AQUI -->
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Cadastro de Cliente</title>
    <style>
        body { font-family: Arial; margin: 20px; }
        .campo { margin-bottom: 15px; }
        label { display: block; font-weight: bold; margin-bottom: 5px; }
        input[type="text"], input[type="email"], input[type="number"], input[type="date"] {
            width: 300px;
            padding: 8px;
        }
        .btn {
            padding: 10px 15px;
            border: none;
            border-radius: 4px;
            cursor: pointer;
        }
        .btn-salvar { background-color: #4CAF50; color: white; }
        .btn-cancelar { background-color: #6c757d; color: white; text-decoration: none; padding: 10px 15px; }
        .readonly { background-color: #eee; }
    </style>
</head>
<body>
    <h1>${cliente == null ? 'Novo Cliente' : 'Editar Cliente'}</h1>
    
    <form action="cliente" method="post">
        <input type="hidden" name="acao" value="${cliente == null ? 'insert' : 'update'}">
        
        <c:if test="${cliente != null}">
            <div class="campo">
                <label>CPF:</label>
                <input type="text" value="${cliente.cpfFormatado}" class="readonly" readonly>
                <input type="hidden" name="cpf" value="${cliente.cpf}">
            </div>
        </c:if>
        
        <c:if test="${cliente == null}">
            <div class="campo">
                <label>CPF:</label>
                <input type="text" name="cpf" placeholder="000.000.000-00" maxlength="14" required>
            </div>
        </c:if>
        
        <div class="campo">
            <label>Nome:</label>
            <input type="text" name="nome" value="${cliente.nome}" required>
        </div>
        
        <div class="campo">
            <label>Email:</label>
            <input type="email" name="email" value="${cliente.email}">
        </div>
        
        <div class="campo">
            <label>Limite de Crédito:</label>
            <input type="number" name="limiteCredito" value="${cliente.limiteCredito}" step="0.01">
        </div>
        
        <div class="campo">
            <label>Data Nascimento:</label>
            <input type="date" name="dtNascimento" 
                   value="<fmt:formatDate value='${cliente.dtNascimento}' pattern='yyyy-MM-dd'/>">
        </div>
        
        <button type="submit" class="btn btn-salvar">Salvar</button>
        <a href="cliente" class="btn-cancelar">Cancelar</a>
    </form>
    
    <script>
        document.querySelector('input[name="cpf"]')?.addEventListener('input', function(e) {
            let v = e.target.value.replace(/\D/g, '');
            if (v.length > 9) v = v.replace(/^(\d{3})(\d{3})(\d{3})(\d{2}).*/, '$1.$2.$3-$4');
            else if (v.length > 6) v = v.replace(/^(\d{3})(\d{3})(\d{0,3}).*/, '$1.$2.$3');
            else if (v.length > 3) v = v.replace(/^(\d{3})(\d{0,3}).*/, '$1.$2');
            e.target.value = v;
        });
    </script>
</body>
</html>