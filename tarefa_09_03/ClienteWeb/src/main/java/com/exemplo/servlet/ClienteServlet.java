package com.exemplo.servlet;

import com.exemplo.dao.ClienteDAO;
import com.exemplo.model.Cliente;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.math.BigDecimal;
import java.math.RoundingMode;
import java.text.SimpleDateFormat;
import java.util.List;

@WebServlet("/cliente")
public class ClienteServlet extends HttpServlet {
    private ClienteDAO clienteDAO;
    private SimpleDateFormat dateFormat;

    @Override
    public void init() {
        clienteDAO = new ClienteDAO();
        dateFormat = new SimpleDateFormat("yyyy-MM-dd");
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String acao = request.getParameter("acao");

        if ("editar".equals(acao)) {
            String cpf = request.getParameter("cpf");
            Cliente cliente = clienteDAO.buscarPorCpf(cpf);
            request.setAttribute("cliente", cliente);
            request.getRequestDispatcher("/form-cliente.jsp").forward(request, response);
        } else if ("excluir".equals(acao)) {
            String cpf = request.getParameter("cpf");
            ClienteDAO.ResultadoOperacao resultado = clienteDAO.excluir(cpf);

            request.setAttribute("mensagem", resultado.getMensagem());
            request.setAttribute("tipoMensagem", resultado.isSucesso() ? "sucesso" : "erro");

            listarClientes(request, response);
        } else {
            listarClientes(request, response);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");

        String acao = request.getParameter("acao");
        String cpf = request.getParameter("cpf");
        String nome = request.getParameter("nome");
        String email = request.getParameter("email");
        String limiteCreditoStr = request.getParameter("limiteCredito");
        String dtNascimentoStr = request.getParameter("dtNascimento");

        // Debug
        System.out.println("=== DADOS RECEBIDOS ===");
        System.out.println("CPF: " + cpf);
        System.out.println("Nome: " + nome);
        System.out.println("Email: " + email);
        System.out.println("LimiteCredito (string): " + limiteCreditoStr);
        System.out.println("DtNascimento: " + dtNascimentoStr);

        Cliente cliente = new Cliente();
        cliente.setCpf(cpf);
        cliente.setNome(nome);
        cliente.setEmail(email);

        
        try {
            if (limiteCreditoStr != null && !limiteCreditoStr.trim().isEmpty()) {
                // Remove espaços em branco
                limiteCreditoStr = limiteCreditoStr.trim();

                // Substitui vírgula por ponto (para formato brasileiro)
                limiteCreditoStr = limiteCreditoStr.replace(",", ".");

                // Remove qualquer caractere que não seja número ou ponto
                limiteCreditoStr = limiteCreditoStr.replaceAll("[^0-9.]", "");

                // Garante que só tem um ponto decimal
                int pontoCount = limiteCreditoStr.length() - limiteCreditoStr.replace(".", "").length();
                if (pontoCount > 1) {
                    // Se tiver mais de um ponto, pega só o primeiro
                    int primeiroPonto = limiteCreditoStr.indexOf(".");
                    limiteCreditoStr = limiteCreditoStr.substring(0, primeiroPonto) + "."
                            + limiteCreditoStr.substring(primeiroPonto + 1).replace(".", "");
                }

                // Se começar com ponto, adiciona zero na frente
                if (limiteCreditoStr.startsWith(".")) {
                    limiteCreditoStr = "0" + limiteCreditoStr;
                }

                // Se terminar com ponto, remove
                if (limiteCreditoStr.endsWith(".")) {
                    limiteCreditoStr = limiteCreditoStr.substring(0, limiteCreditoStr.length() - 1);
                }

                // Se não estiver vazio, converte
                if (!limiteCreditoStr.isEmpty() && !limiteCreditoStr.equals(".")) {
                    // Converte para BigDecimal
                    BigDecimal valor = new BigDecimal(limiteCreditoStr);
                    
                    // Garante que tem no máximo 2 casas decimais (formato DECIMAL(7,2))
                    valor = valor.setScale(2, RoundingMode.HALF_UP);
                    
                    cliente.setLimiteCredito(valor);
                    System.out.println("Valor convertido e formatado: " + valor);
                } else {
                    cliente.setLimiteCredito(null);
                    System.out.println("Valor vazio, setando null");
                }
            } else {
                cliente.setLimiteCredito(null);
                System.out.println("Campo vazio, setando null");
            }
        } catch (Exception e) {
            System.out.println("Erro ao converter limite: " + e.getMessage());
            e.printStackTrace();
            cliente.setLimiteCredito(null);
        }

        // Trata data de nascimento
        try {
            if (dtNascimentoStr != null && !dtNascimentoStr.trim().isEmpty()) {
                cliente.setDtNascimento(dateFormat.parse(dtNascimentoStr));
                System.out.println("Data convertida: " + dtNascimentoStr);
            }
        } catch (Exception e) {
            System.out.println("Erro ao converter data: " + e.getMessage());
            e.printStackTrace();
        }

        ClienteDAO.ResultadoOperacao resultado;

        if ("insert".equals(acao)) {
            resultado = clienteDAO.inserir(cliente);
        } else {
            resultado = clienteDAO.atualizar(cliente);
        }

        System.out.println("Resultado da operação: " + resultado.isSucesso() + " - " + resultado.getMensagem());

        request.setAttribute("mensagem", resultado.getMensagem());
        request.setAttribute("tipoMensagem", resultado.isSucesso() ? "sucesso" : "erro");

        listarClientes(request, response);
    }

    private void listarClientes(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        List<Cliente> clientes = clienteDAO.listarTodos();
        request.setAttribute("clientes", clientes);
        request.getRequestDispatcher("/lista-clientes.jsp").forward(request, response);
    }
}