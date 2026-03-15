create database atividade_lab_bd_15_03_2026;

use atividade_lab_bd_15_03_2026;


CREATE TABLE Cliente (
    CPF VARCHAR(11) PRIMARY KEY,
    Nome VARCHAR(100) NOT NULL,
    Email VARCHAR(100),
    Limite_de_credito DECIMAL(7,2),
    Dt_Nascimento DATETIME
);

CREATE PROCEDURE sp_ValidarCPF
    @CPF VARCHAR(11),
    @Valido BIT OUTPUT
AS
BEGIN
    SET NOCOUNT ON;
    
    DECLARE @Indice INT = 1,
            @Soma INT = 0,
            @Digito1 INT,
            @Digito2 INT,
            @DigitoInformado1 INT,
            @DigitoInformado2 INT,
            @Multiplicador INT;
    
    SET @Valido = 0;
    
    -- Verifica se o CPF tem 11 dígitos
    IF LEN(@CPF) != 11
        RETURN;
    
    -- Verifica se todos os números são iguais
    IF @CPF = REPLICATE(SUBSTRING(@CPF, 1, 1), 11)
        RETURN;
    
    -- Calcula primeiro dígito verificador
    SET @Multiplicador = 10;
    SET @Soma = 0;
    SET @Indice = 1;
    
    WHILE @Indice <= 9
    BEGIN
        SET @Soma = @Soma + (CAST(SUBSTRING(@CPF, @Indice, 1) AS INT) * @Multiplicador);
        SET @Indice = @Indice + 1;
        SET @Multiplicador = @Multiplicador - 1;
    END
    
    SET @Digito1 = 11 - (@Soma % 11);
    IF @Digito1 >= 10
        SET @Digito1 = 0;
    
    -- Calcula segundo dígito verificador
    SET @Multiplicador = 11;
    SET @Soma = 0;
    SET @Indice = 1;
    
    WHILE @Indice <= 10
    BEGIN
        SET @Soma = @Soma + (CAST(SUBSTRING(@CPF, @Indice, 1) AS INT) * @Multiplicador);
        SET @Indice = @Indice + 1;
        SET @Multiplicador = @Multiplicador - 1;
    END
    
    SET @Digito2 = 11 - (@Soma % 11);
    IF @Digito2 >= 10
        SET @Digito2 = 0;
    
    -- Verifica os dígitos informados
    SET @DigitoInformado1 = CAST(SUBSTRING(@CPF, 10, 1) AS INT);
    SET @DigitoInformado2 = CAST(SUBSTRING(@CPF, 11, 1) AS INT);
    
    IF @Digito1 = @DigitoInformado1 AND @Digito2 = @DigitoInformado2
        SET @Valido = 1;
END;

CREATE PROCEDURE sp_GerenciarCliente
    @Acao VARCHAR(10), -- INSERT, UPDATE, DELETE
    @CPF VARCHAR(11) = NULL,
    @Nome VARCHAR(100) = NULL,
    @Email VARCHAR(100) = NULL,
    @Limite_credito DECIMAL(7,2) = NULL,
    @Dt_Nascimento DATETIME = NULL,
    @Mensagem VARCHAR(255) OUTPUT,
    @Sucesso BIT OUTPUT
AS
BEGIN
    SET NOCOUNT ON;
    
    DECLARE @CPFValido BIT;
    
    SET @Sucesso = 0;
    
    BEGIN TRY
        BEGIN TRANSACTION;
        
        IF @Acao = 'INSERT'
        BEGIN
            -- Valida CPF
            EXEC sp_ValidarCPF @CPF, @CPFValido OUTPUT;
            
            IF @CPFValido = 0
            BEGIN
                SET @Mensagem = 'CPF inválido!';
                ROLLBACK;
                RETURN;
            END
            
            -- Verifica se CPF já existe
            IF EXISTS (SELECT 1 FROM Cliente WHERE CPF = @CPF)
            BEGIN
                SET @Mensagem = 'CPF já cadastrado!';
                ROLLBACK;
                RETURN;
            END
            
            INSERT INTO Cliente (CPF, Nome, Email, Limite_de_credito, Dt_Nascimento)
            VALUES (@CPF, @Nome, @Email, @Limite_credito, @Dt_Nascimento);
            
            SET @Mensagem = 'Cliente inserido com sucesso!';
            SET @Sucesso = 1;
        END
        
        ELSE IF @Acao = 'UPDATE'
        BEGIN
            -- No update, o CPF não pode ser alterado, então usamos o CPF original
            -- O parâmetro @CPF recebe o CPF original para identificar o registro
            
            UPDATE Cliente
            SET Nome = @Nome,
                Email = @Email,
                Limite_de_credito = @Limite_credito,
                Dt_Nascimento = @Dt_Nascimento
            WHERE CPF = @CPF;
            
            IF @@ROWCOUNT = 0
            BEGIN
                SET @Mensagem = 'Cliente não encontrado!';
                ROLLBACK;
                RETURN;
            END
            
            SET @Mensagem = 'Cliente atualizado com sucesso!';
            SET @Sucesso = 1;
        END
        
        ELSE IF @Acao = 'DELETE'
        BEGIN
            DELETE FROM Cliente WHERE CPF = @CPF;
            
            IF @@ROWCOUNT = 0
            BEGIN
                SET @Mensagem = 'Cliente não encontrado!';
                ROLLBACK;
                RETURN;
            END
            
            SET @Mensagem = 'Cliente removido com sucesso!';
            SET @Sucesso = 1;
        END
        
        COMMIT TRANSACTION;
    END TRY
    BEGIN CATCH
        ROLLBACK;
        SET @Mensagem = ERROR_MESSAGE();
    END CATCH
END;

CREATE PROCEDURE sp_ListarClientes
    @CPF VARCHAR(11) = NULL
AS
BEGIN
    SET NOCOUNT ON;
    
    IF @CPF IS NULL
        SELECT CPF, Nome, Email, Limite_de_credito, Dt_Nascimento
        FROM Cliente
        ORDER BY Nome;
    ELSE
        SELECT CPF, Nome, Email, Limite_de_credito, Dt_Nascimento
        FROM Cliente
        WHERE CPF = @CPF;
END;