CREATE DATABASE livroParaAutor
GO
USE livroParaAutor
GO
CREATE TABLE autor(
	ID_Autor INT NOT NULL PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    Data_nasc DATETIME,
    Pais_nasc VARCHAR(50),
    Biografia VARCHAR(255)
)

CREATE TABLE livro(
	Codigo INT NOT NULL PRIMARY KEY,
    nome VARCHAR(200) NOT NULL,
    lingua VARCHAR(10) NOT NULL,
    ano INT NOT NULL
)

CREATE TABLE livro_Autor(
	Id_livro_autor INT NOT NULL PRIMARY KEY,
	ID_autor INT NOT NULL,
    Codigo_livro INT NOT NULL,
    FOREIGN KEY (Id_autor) REFERENCES autor(ID_Autor),
    FOREIGN KEY (Codigo_livro) REFERENCES livro(Codigo)
)

USE livroParaAutor
GO


CREATE PROCEDURE sp_ProximoCodigoLivro
    @proximo_codigo INT OUTPUT
AS
BEGIN
    SELECT @proximo_codigo = ISNULL(MAX(Codigo), 100001 - 100) + 100 
    FROM livro
END
GO


CREATE PROCEDURE sp_ProximoIdAutor
    @proximo_id INT OUTPUT
AS
BEGIN
    SELECT @proximo_id = ISNULL(MAX(ID_Autor), 2351 - 1) + 1 
    FROM autor
END
GO


CREATE PROCEDURE sp_ValidarISBN
    @isbn VARCHAR(13)
AS
BEGIN
    IF LEN(@isbn) != 13
    BEGIN
        RAISERROR('ISBN deve ter exatamente 13 dígitos', 16, 1)
        RETURN
    END
    

    IF @isbn NOT LIKE '[0-9][0-9][0-9][0-9][0-9][0-9][0-9][0-9][0-9][0-9][0-9][0-9][0-9]'
    BEGIN
        RAISERROR('ISBN deve conter apenas números', 16, 1)
        RETURN
    END
END
GO


CREATE PROCEDURE sp_ValidarPaisAutor
    @pais VARCHAR(50)
AS
BEGIN
    IF @pais NOT IN ('Brasil', 'Estados Unidos', 'Inglaterra', 'Alemanha')
    BEGIN
        RAISERROR('Só são cadastrados autores do Brasil, Estados Unidos, Inglaterra e Alemanha', 16, 1)
        RETURN
    END
END
GO


CREATE PROCEDURE sp_ValidarAnoLivro
    @ano INT
AS
BEGIN
    IF @ano < 1990
    BEGIN
        RAISERROR('Não são cadastrados livros de ano inferior a 1990', 16, 1)
        RETURN
    END
END
GO


CREATE PROCEDURE sp_ValidarNomeAutorUnico
    @nome VARCHAR(100),
    @id_autor INT = NULL
AS
BEGIN
    IF EXISTS (
        SELECT 1 FROM autor 
        WHERE nome = @nome 
        AND (ID_Autor != @id_autor OR @id_autor IS NULL)
    )
    BEGIN
        RAISERROR('Nome do autor já existe', 16, 1)
        RETURN
    END
END
GO


CREATE PROCEDURE sp_InserirAutor
    @nome VARCHAR(100),
    @data_nasc DATETIME,
    @pais_nasc VARCHAR(50),
    @biografia VARCHAR(255)
AS
BEGIN
    BEGIN TRY
        BEGIN TRANSACTION
        

        EXEC sp_ValidarPaisAutor @pais_nasc
        EXEC sp_ValidarNomeAutorUnico @nome, NULL
        

        DECLARE @novo_id INT
        EXEC sp_ProximoIdAutor @proximo_id = @novo_id OUTPUT
        

        INSERT INTO autor (ID_Autor, nome, Data_nasc, Pais_nasc, Biografia)
        VALUES (@novo_id, @nome, @data_nasc, @pais_nasc, @biografia)
        
        COMMIT TRANSACTION
        SELECT @novo_id AS ID_Gerado
    END TRY
    BEGIN CATCH
        ROLLBACK TRANSACTION
        THROW
    END CATCH
END
GO


CREATE PROCEDURE sp_AtualizarAutor
    @id_autor INT,
    @nome VARCHAR(100),
    @data_nasc DATETIME,
    @pais_nasc VARCHAR(50),
    @biografia VARCHAR(255)
AS
BEGIN
    BEGIN TRY
        BEGIN TRANSACTION
        

        EXEC sp_ValidarPaisAutor @pais_nasc
        EXEC sp_ValidarNomeAutorUnico @nome, @id_autor
        

        UPDATE autor 
        SET nome = @nome,
            Data_nasc = @data_nasc,
            Pais_nasc = @pais_nasc,
            Biografia = @biografia
        WHERE ID_Autor = @id_autor
        
        COMMIT TRANSACTION
    END TRY
    BEGIN CATCH
        ROLLBACK TRANSACTION
        THROW
    END CATCH
END
GO


CREATE PROCEDURE sp_DeletarAutor
    @id_autor INT
AS
BEGIN
    BEGIN TRY
        BEGIN TRANSACTION
        

        IF EXISTS (SELECT 1 FROM livro_Autor WHERE ID_autor = @id_autor)
        BEGIN
            RAISERROR('Não é possível deletar autor com livros associados', 16, 1)
            RETURN
        END
        
        DELETE FROM autor WHERE ID_Autor = @id_autor
        
        COMMIT TRANSACTION
    END TRY
    BEGIN CATCH
        ROLLBACK TRANSACTION
        THROW
    END CATCH
END
GO


CREATE PROCEDURE sp_InserirLivro
    @nome VARCHAR(200),
    @lingua VARCHAR(10),
    @ano INT,
    @isbn VARCHAR(13),
    @autores_ids VARCHAR(MAX) 
AS
BEGIN
    BEGIN TRY
        BEGIN TRANSACTION
        

        IF @lingua IS NULL OR @lingua = ''
            SET @lingua = 'PT-BR'
        

        EXEC sp_ValidarISBN @isbn
        EXEC sp_ValidarAnoLivro @ano
        

        DECLARE @novo_codigo INT
        EXEC sp_ProximoCodigoLivro @proximo_codigo = @novo_codigo OUTPUT
        

        INSERT INTO livro (Codigo, nome, lingua, ano)
        VALUES (@novo_codigo, @nome, @lingua, @ano)
        

        DECLARE @pos INT, @id_autor INT
        DECLARE @temp TABLE (id INT)
        
        INSERT INTO @temp
        SELECT CAST(value AS INT) FROM STRING_SPLIT(@autores_ids, ',')
        
        DECLARE cursor_autores CURSOR FOR 
        SELECT id FROM @temp
        
        OPEN cursor_autores
        FETCH NEXT FROM cursor_autores INTO @id_autor
        
        WHILE @@FETCH_STATUS = 0
        BEGIN
            INSERT INTO livro_Autor (Id_livro_autor, ID_autor, Codigo_livro)
            VALUES ((SELECT ISNULL(MAX(Id_livro_autor), 0) + 1 FROM livro_Autor), @id_autor, @novo_codigo)
            
            FETCH NEXT FROM cursor_autores INTO @id_autor
        END
        
        CLOSE cursor_autores
        DEALLOCATE cursor_autores
        
        COMMIT TRANSACTION
        SELECT @novo_codigo AS Codigo_Gerado
    END TRY
    BEGIN CATCH
        ROLLBACK TRANSACTION
        THROW
    END CATCH
END
GO


CREATE PROCEDURE sp_AtualizarLivro
    @codigo INT,
    @nome VARCHAR(200),
    @lingua VARCHAR(10),
    @ano INT,
    @autores_ids VARCHAR(MAX)
AS
BEGIN
    BEGIN TRY
        BEGIN TRANSACTION
        

        IF @lingua IS NULL OR @lingua = ''
            SET @lingua = 'PT-BR'
        

        EXEC sp_ValidarAnoLivro @ano
        

        UPDATE livro 
        SET nome = @nome,
            lingua = @lingua,
            ano = @ano
        WHERE Codigo = @codigo
        

        DELETE FROM livro_Autor WHERE Codigo_livro = @codigo
        

        DECLARE @id_autor INT
        DECLARE @temp TABLE (id INT)
        
        INSERT INTO @temp
        SELECT CAST(value AS INT) FROM STRING_SPLIT(@autores_ids, ',')
        
        DECLARE cursor_autores CURSOR FOR 
        SELECT id FROM @temp
        
        OPEN cursor_autores
        FETCH NEXT FROM cursor_autores INTO @id_autor
        
        WHILE @@FETCH_STATUS = 0
        BEGIN
            INSERT INTO livro_Autor (Id_livro_autor, ID_autor, Codigo_livro)
            VALUES ((SELECT ISNULL(MAX(Id_livro_autor), 0) + 1 FROM livro_Autor), @id_autor, @codigo)
            
            FETCH NEXT FROM cursor_autores INTO @id_autor
        END
        
        CLOSE cursor_autores
        DEALLOCATE cursor_autores
        
        COMMIT TRANSACTION
    END TRY
    BEGIN CATCH
        ROLLBACK TRANSACTION
        THROW
    END CATCH
END
GO


CREATE PROCEDURE sp_DeletarLivro
    @codigo INT
AS
BEGIN
    BEGIN TRY
        BEGIN TRANSACTION
        

        DELETE FROM livro_Autor WHERE Codigo_livro = @codigo
        

        DELETE FROM livro WHERE Codigo = @codigo
        
        COMMIT TRANSACTION
    END TRY
    BEGIN CATCH
        ROLLBACK TRANSACTION
        THROW
    END CATCH
END
GO

CREATE LOGIN renan WITH PASSWORD = '123', 
CHECK_POLICY = ON, 
CHECK_EXPIRATION = OFF;
GO