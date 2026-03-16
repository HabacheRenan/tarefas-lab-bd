package br.com.livraria.dao;

import br.com.livraria.model.Livro;
import br.com.livraria.model.Autor;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;
import java.util.stream.Collectors;

public class LivroDAO {
    
    private AutorDAO autorDAO = new AutorDAO();
    
    public int inserir(Livro livro, List<Integer> idsAutores) throws SQLException {
        String sql = "{call sp_InserirLivro(?, ?, ?, ?, ?)}";
        
        try (Connection conn = ConexaoBanco.getConnection();
             CallableStatement stmt = conn.prepareCall(sql)) {
            
            stmt.setString(1, livro.getNome());
            stmt.setString(2, livro.getLingua());
            stmt.setInt(3, livro.getAno());
            stmt.setString(4, livro.getIsbn());
            
            String idsString = idsAutores.stream()
                .map(String::valueOf)
                .collect(Collectors.joining(","));
            stmt.setString(5, idsString);
            
            ResultSet rs = stmt.executeQuery();
            if (rs.next()) {
                return rs.getInt("Codigo_Gerado");
            }
            return 0;
        }
    }
    
    public void atualizar(Livro livro, List<Integer> idsAutores) throws SQLException {
        String sql = "{call sp_AtualizarLivro(?, ?, ?, ?, ?)}";
        
        try (Connection conn = ConexaoBanco.getConnection();
             CallableStatement stmt = conn.prepareCall(sql)) {
            
            stmt.setInt(1, livro.getCodigo());
            stmt.setString(2, livro.getNome());
            stmt.setString(3, livro.getLingua());
            stmt.setInt(4, livro.getAno());
            
            String idsString = idsAutores.stream()
                .map(String::valueOf)
                .collect(Collectors.joining(","));
            stmt.setString(5, idsString);
            
            stmt.execute();
        }
    }
    
    public void deletar(int codigo) throws SQLException {
        String sql = "{call sp_DeletarLivro(?)}";
        
        try (Connection conn = ConexaoBanco.getConnection();
             CallableStatement stmt = conn.prepareCall(sql)) {
            
            stmt.setInt(1, codigo);
            stmt.execute();
        }
    }
    
    public Livro buscarPorCodigo(int codigo) throws SQLException {
        String sql = "SELECT * FROM livro WHERE Codigo = ?";
        
        try (Connection conn = ConexaoBanco.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setInt(1, codigo);
            ResultSet rs = stmt.executeQuery();
            
            if (rs.next()) {
                Livro livro = mapResultSetToLivro(rs);
                livro.setAutores(buscarAutoresDoLivro(codigo));
                return livro;
            }
            return null;
        }
    }
    
    public List<Livro> listarTodos() throws SQLException {
        List<Livro> livros = new ArrayList<>();
        String sql = "SELECT * FROM livro ORDER BY nome";
        
        try (Connection conn = ConexaoBanco.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql);
             ResultSet rs = stmt.executeQuery()) {
            
            while (rs.next()) {
                Livro livro = mapResultSetToLivro(rs);
                livros.add(livro);
            }
        }
        
        for (Livro livro : livros) {
            livro.setAutores(buscarAutoresDoLivro(livro.getCodigo()));
        }
        
        return livros;
    }
    
    private List<Autor> buscarAutoresDoLivro(int codigoLivro) throws SQLException {
        List<Autor> autores = new ArrayList<>();
        String sql = "SELECT a.* FROM autor a " +
                     "INNER JOIN livro_Autor la ON a.ID_Autor = la.ID_autor " +
                     "WHERE la.Codigo_livro = ?";
        
        try (Connection conn = ConexaoBanco.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setInt(1, codigoLivro);
            ResultSet rs = stmt.executeQuery();
            
            while (rs.next()) {
                Autor autor = new Autor();
                autor.setId(rs.getInt("ID_Autor"));
                autor.setNome(rs.getString("nome"));
                autor.setDataNascimento(rs.getTimestamp("Data_nasc"));
                autor.setPaisNascimento(rs.getString("Pais_nasc"));
                autor.setBiografia(rs.getString("Biografia"));
                autores.add(autor);
            }
        }
        return autores;
    }
    
    private Livro mapResultSetToLivro(ResultSet rs) throws SQLException {
        Livro livro = new Livro();
        livro.setCodigo(rs.getInt("Codigo"));
        livro.setNome(rs.getString("nome"));
        livro.setLingua(rs.getString("lingua"));
        livro.setAno(rs.getInt("ano"));
        return livro;
    }
}