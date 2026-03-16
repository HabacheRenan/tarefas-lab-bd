package br.com.livraria.controller;

import br.com.livraria.dao.LivroDAO;
import br.com.livraria.dao.AutorDAO;
import br.com.livraria.model.Livro;
import br.com.livraria.model.Autor;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

@WebServlet("/livro/*")
public class LivroServlet extends HttpServlet {
    private LivroDAO livroDAO;
    private AutorDAO autorDAO;
    
    @Override
    public void init() {
        livroDAO = new LivroDAO();
        autorDAO = new AutorDAO();
    }
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        String action = request.getPathInfo();
        
        try {
            if (action == null || action.equals("/")) {
                listarLivros(request, response);
            } else if (action.equals("/novo")) {
                mostrarFormulario(request, response);
            } else if (action.equals("/editar")) {
                mostrarFormularioEdicao(request, response);
            } else if (action.equals("/deletar")) {
                deletarLivro(request, response);
            }
        } catch (SQLException e) {
            throw new ServletException(e);
        }
    }
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        String action = request.getPathInfo();
        
        try {
            if (action.equals("/inserir")) {
                inserirLivro(request, response);
            } else if (action.equals("/atualizar")) {
                atualizarLivro(request, response);
            }
        } catch (SQLException e) {
            request.setAttribute("error", e.getMessage());
            request.getRequestDispatcher("/WEB-INF/views/erro.jsp").forward(request, response);
        }
    }
    
    private void listarLivros(HttpServletRequest request, HttpServletResponse response) 
            throws SQLException, ServletException, IOException {
        List<Livro> livros = livroDAO.listarTodos();
        request.setAttribute("livros", livros);
        request.getRequestDispatcher("/WEB-INF/views/livros.jsp").forward(request, response);
    }
    
    private void mostrarFormulario(HttpServletRequest request, HttpServletResponse response) 
            throws SQLException, ServletException, IOException {
        List<Autor> autores = autorDAO.listarTodos();
        request.setAttribute("autores", autores);
        request.getRequestDispatcher("/WEB-INF/views/livro-form.jsp").forward(request, response);
    }
    
    private void mostrarFormularioEdicao(HttpServletRequest request, HttpServletResponse response) 
            throws SQLException, ServletException, IOException {
        int codigo = Integer.parseInt(request.getParameter("codigo"));
        Livro livro = livroDAO.buscarPorCodigo(codigo);
        List<Autor> autores = autorDAO.listarTodos();
        
        request.setAttribute("livro", livro);
        request.setAttribute("autores", autores);
        request.getRequestDispatcher("/WEB-INF/views/livro-form.jsp").forward(request, response);
    }
    
    private void inserirLivro(HttpServletRequest request, HttpServletResponse response) 
            throws SQLException, IOException {
        Livro livro = new Livro();
        livro.setNome(request.getParameter("nome"));
        livro.setLingua(request.getParameter("lingua"));
        livro.setAno(Integer.parseInt(request.getParameter("ano")));
        livro.setIsbn(request.getParameter("isbn"));
        
        List<Integer> idsAutores = new ArrayList<>();
        String[] autoresIds = request.getParameterValues("autores");
        if (autoresIds != null) {
            for (String id : autoresIds) {
                idsAutores.add(Integer.parseInt(id));
            }
        }
        
        livroDAO.inserir(livro, idsAutores);
        response.sendRedirect(request.getContextPath() + "/livro/");
    }
    
    private void atualizarLivro(HttpServletRequest request, HttpServletResponse response) 
            throws SQLException, IOException {
        Livro livro = new Livro();
        livro.setCodigo(Integer.parseInt(request.getParameter("codigo")));
        livro.setNome(request.getParameter("nome"));
        livro.setLingua(request.getParameter("lingua"));
        livro.setAno(Integer.parseInt(request.getParameter("ano")));
        livro.setIsbn(request.getParameter("isbn"));
        
        List<Integer> idsAutores = new ArrayList<>();
        String[] autoresIds = request.getParameterValues("autores");
        if (autoresIds != null) {
            for (String id : autoresIds) {
                idsAutores.add(Integer.parseInt(id));
            }
        }
        
        livroDAO.atualizar(livro, idsAutores);
        response.sendRedirect(request.getContextPath() + "/livro/");
    }
    
    private void deletarLivro(HttpServletRequest request, HttpServletResponse response) 
            throws SQLException, IOException {
        int codigo = Integer.parseInt(request.getParameter("codigo"));
        livroDAO.deletar(codigo);
        response.sendRedirect(request.getContextPath() + "/livro/");
    }
}