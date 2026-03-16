package br.com.livraria.dao;

import br.com.livraria.model.Autor;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class AutorDAO {
    
    public int inserir(Autor autor) throws SQLException {
        String sql = "{call sp_InserirAutor(?, ?, ?, ?)}";
        
        try (Connection conn = ConexaoBanco.getConnection();
             CallableStatement stmt = conn.prepareCall(sql)) {
            
            stmt.setString(1, autor.getNome());
            stmt.setTimestamp(2, autor.getDataNascimento() != null ? 
                new Timestamp(autor.getDataNascimento().getTime()) : null);
            stmt.setString(3, autor.getPaisNascimento());
            stmt.setString(4, autor.getBiografia());
            
            ResultSet rs = stmt.executeQuery();
            if (rs.next()) {
                return rs.getInt("ID_Gerado");
            }
            return 0;
        }
    }
    
    public void atualizar(Autor autor) throws SQLException {
        String sql = "{call sp_AtualizarAutor(?, ?, ?, ?, ?)}";
        
        try (Connection conn = ConexaoBanco.getConnection();
             CallableStatement stmt = conn.prepareCall(sql)) {
            
            stmt.setInt(1, autor.getId());
            stmt.setString(2, autor.getNome());
            stmt.setTimestamp(3, autor.getDataNascimento() != null ? 
                new Timestamp(autor.getDataNascimento().getTime()) : null);
            stmt.setString(4, autor.getPaisNascimento());
            stmt.setString(5, autor.getBiografia());
            
            stmt.execute();
        }
    }
    
    public void deletar(int id) throws SQLException {
        String sql = "{call sp_DeletarAutor(?)}";
        
        try (Connection conn = ConexaoBanco.getConnection();
             CallableStatement stmt = conn.prepareCall(sql)) {
            
            stmt.setInt(1, id);
            stmt.execute();
        }
    }
    
    public Autor buscarPorId(int id) throws SQLException {
        String sql = "SELECT * FROM autor WHERE ID_Autor = ?";
        
        try (Connection conn = ConexaoBanco.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setInt(1, id);
            ResultSet rs = stmt.executeQuery();
            
            if (rs.next()) {
                return mapResultSetToAutor(rs);
            }
            return null;
        }
    }
    
    public List<Autor> listarTodos() throws SQLException {
        List<Autor> autores = new ArrayList<>();
        String sql = "SELECT * FROM autor ORDER BY nome";
        
        try (Connection conn = ConexaoBanco.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql);
             ResultSet rs = stmt.executeQuery()) {
            
            while (rs.next()) {
                autores.add(mapResultSetToAutor(rs));
            }
        }
        return autores;
    }
    
    private Autor mapResultSetToAutor(ResultSet rs) throws SQLException {
        Autor autor = new Autor();
        autor.setId(rs.getInt("ID_Autor"));
        autor.setNome(rs.getString("nome"));
        autor.setDataNascimento(rs.getTimestamp("Data_nasc"));
        autor.setPaisNascimento(rs.getString("Pais_nasc"));
        autor.setBiografia(rs.getString("Biografia"));
        return autor;
    }
}