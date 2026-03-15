package com.exemplo.dao;

import com.exemplo.model.Cliente;
import com.exemplo.util.ConexaoDB;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class ClienteDAO {
    
    public ResultadoOperacao inserir(Cliente cliente) {
        String sql = "{call sp_GerenciarCliente(?, ?, ?, ?, ?, ?, ?, ?)}";
        ResultadoOperacao resultado = new ResultadoOperacao();
        
        try (Connection conn = ConexaoDB.getConnection();
             CallableStatement stmt = conn.prepareCall(sql)) {
            
            stmt.setString(1, "INSERT");
            stmt.setString(2, cliente.getCpf().replaceAll("[^0-9]", ""));
            stmt.setString(3, cliente.getNome());
            stmt.setString(4, cliente.getEmail());
            
            if (cliente.getLimiteCredito() != null) {
                stmt.setBigDecimal(5, cliente.getLimiteCredito());
            } else {
                stmt.setNull(5, Types.DECIMAL);
            }
            
            if (cliente.getDtNascimento() != null) {
                stmt.setTimestamp(6, new Timestamp(cliente.getDtNascimento().getTime()));
            } else {
                stmt.setNull(6, Types.TIMESTAMP);
            }
            
            stmt.registerOutParameter(7, Types.VARCHAR);
            stmt.registerOutParameter(8, Types.BIT);
            
            stmt.execute();
            
            resultado.setMensagem(stmt.getString(7));
            resultado.setSucesso(stmt.getBoolean(8));
            
        } catch (SQLException e) {
            resultado.setSucesso(false);
            resultado.setMensagem("Erro: " + e.getMessage());
        }
        
        return resultado;
    }
    
    public ResultadoOperacao atualizar(Cliente cliente) {
        String sql = "{call sp_GerenciarCliente(?, ?, ?, ?, ?, ?, ?, ?)}";
        ResultadoOperacao resultado = new ResultadoOperacao();
        
        try (Connection conn = ConexaoDB.getConnection();
             CallableStatement stmt = conn.prepareCall(sql)) {
            
            stmt.setString(1, "UPDATE");
            stmt.setString(2, cliente.getCpf().replaceAll("[^0-9]", ""));
            stmt.setString(3, cliente.getNome());
            stmt.setString(4, cliente.getEmail());
            
            if (cliente.getLimiteCredito() != null) {
                stmt.setBigDecimal(5, cliente.getLimiteCredito());
            } else {
                stmt.setNull(5, Types.DECIMAL);
            }
            
            if (cliente.getDtNascimento() != null) {
                stmt.setTimestamp(6, new Timestamp(cliente.getDtNascimento().getTime()));
            } else {
                stmt.setNull(6, Types.TIMESTAMP);
            }
            
            stmt.registerOutParameter(7, Types.VARCHAR);
            stmt.registerOutParameter(8, Types.BIT);
            
            stmt.execute();
            
            resultado.setMensagem(stmt.getString(7));
            resultado.setSucesso(stmt.getBoolean(8));
            
        } catch (SQLException e) {
            resultado.setSucesso(false);
            resultado.setMensagem("Erro: " + e.getMessage());
        }
        
        return resultado;
    }
    
    public ResultadoOperacao excluir(String cpf) {
        String sql = "{call sp_GerenciarCliente(?, ?, ?, ?, ?, ?, ?, ?)}";
        ResultadoOperacao resultado = new ResultadoOperacao();
        
        try (Connection conn = ConexaoDB.getConnection();
             CallableStatement stmt = conn.prepareCall(sql)) {
            
            stmt.setString(1, "DELETE");
            stmt.setString(2, cpf.replaceAll("[^0-9]", ""));
            stmt.setNull(3, Types.VARCHAR);
            stmt.setNull(4, Types.VARCHAR);
            stmt.setNull(5, Types.DECIMAL);
            stmt.setNull(6, Types.TIMESTAMP);
            stmt.registerOutParameter(7, Types.VARCHAR);
            stmt.registerOutParameter(8, Types.BIT);
            
            stmt.execute();
            
            resultado.setMensagem(stmt.getString(7));
            resultado.setSucesso(stmt.getBoolean(8));
            
        } catch (SQLException e) {
            resultado.setSucesso(false);
            resultado.setMensagem("Erro: " + e.getMessage());
        }
        
        return resultado;
    }
    
    public List<Cliente> listarTodos() {
        List<Cliente> clientes = new ArrayList<>();
        String sql = "{call sp_ListarClientes(?)}";
        
        try (Connection conn = ConexaoDB.getConnection();
             CallableStatement stmt = conn.prepareCall(sql)) {
            
            stmt.setNull(1, Types.VARCHAR);
            ResultSet rs = stmt.executeQuery();
            
            while (rs.next()) {
                Cliente c = new Cliente();
                c.setCpf(rs.getString("CPF"));
                c.setNome(rs.getString("Nome"));
                c.setEmail(rs.getString("Email"));
                c.setLimiteCredito(rs.getBigDecimal("Limite_de_credito"));
                c.setDtNascimento(rs.getTimestamp("Dt_Nascimento"));
                clientes.add(c);
            }
            
        } catch (SQLException e) {
            e.printStackTrace();
        }
        
        return clientes;
    }
    
    public Cliente buscarPorCpf(String cpf) {
        String sql = "{call sp_ListarClientes(?)}";
        
        try (Connection conn = ConexaoDB.getConnection();
             CallableStatement stmt = conn.prepareCall(sql)) {
            
            stmt.setString(1, cpf.replaceAll("[^0-9]", ""));
            ResultSet rs = stmt.executeQuery();
            
            if (rs.next()) {
                Cliente c = new Cliente();
                c.setCpf(rs.getString("CPF"));
                c.setNome(rs.getString("Nome"));
                c.setEmail(rs.getString("Email"));
                c.setLimiteCredito(rs.getBigDecimal("Limite_de_credito"));
                c.setDtNascimento(rs.getTimestamp("Dt_Nascimento"));
                return c;
            }
            
        } catch (SQLException e) {
            e.printStackTrace();
        }
        
        return null;
    }
    
    public static class ResultadoOperacao {
        private boolean sucesso;
        private String mensagem;
        
        public boolean isSucesso() { return sucesso; }
        public void setSucesso(boolean sucesso) { this.sucesso = sucesso; }
        public String getMensagem() { return mensagem; }
        public void setMensagem(String mensagem) { this.mensagem = mensagem; }
    }
}