package br.com.livraria.controller;

import br.com.livraria.dao.AutorDAO;
import br.com.livraria.model.Autor;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.SQLException;
import java.text.ParseException;
import java.text.SimpleDateFormat;
import java.util.List;

@WebServlet("/autor/*")
public class AutorServlet extends HttpServlet {
    private AutorDAO autorDAO;
    private SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd");
    
    @Override
    public void init() {
        autorDAO = new AutorDAO();
    }
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        String action = request.getPathInfo();
        
        try {
            if (action == null || action.equals("/")) {
                listarAutores(request, response);
            } else if (action.equals("/novo")) {
                mostrarFormulario(request, response);
            } else if (action.equals("/editar")) {
                mostrarFormularioEdicao(request, response);
            } else if (action.equals("/deletar")) {
                deletarAutor(request, response);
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
                inserirAutor(request, response);
            } else if (action.equals("/atualizar")) {
                atualizarAutor(request, response);
            }
        } catch (SQLException | ParseException e) {
            request.setAttribute("error", e.getMessage());
            request.getRequestDispatcher("/WEB-INF/views/erro.jsp").forward(request, response);
        }
    }
    
    private void listarAutores(HttpServletRequest request, HttpServletResponse response) 
            throws SQLException, ServletException, IOException {
        List<Autor> autores = autorDAO.listarTodos();
        request.setAttribute("autores", autores);
        request.getRequestDispatcher("/WEB-INF/views/autores.jsp").forward(request, response);
    }
    
    private void mostrarFormulario(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        request.getRequestDispatcher("/WEB-INF/views/autor-form.jsp").forward(request, response);
    }
    
    private void mostrarFormularioEdicao(HttpServletRequest request, HttpServletResponse response) 
            throws SQLException, ServletException, IOException {
        int id = Integer.parseInt(request.getParameter("id"));
        Autor autor = autorDAO.buscarPorId(id);
        request.setAttribute("autor", autor);
        request.getRequestDispatcher("/WEB-INF/views/autor-form.jsp").forward(request, response);
    }
    
    private void inserirAutor(HttpServletRequest request, HttpServletResponse response) 
            throws SQLException, ParseException, IOException {
        Autor autor = new Autor();
        autor.setNome(request.getParameter("nome"));
        autor.setPaisNascimento(request.getParameter("pais"));
        autor.setBiografia(request.getParameter("biografia"));
        
        String dataStr = request.getParameter("dataNascimento");
        if (dataStr != null && !dataStr.isEmpty()) {
            autor.setDataNascimento(sdf.parse(dataStr));
        }
        
        autorDAO.inserir(autor);
        response.sendRedirect(request.getContextPath() + "/autor/");
    }
    
    private void atualizarAutor(HttpServletRequest request, HttpServletResponse response) 
            throws SQLException, ParseException, IOException {
        Autor autor = new Autor();
        autor.setId(Integer.parseInt(request.getParameter("id")));
        autor.setNome(request.getParameter("nome"));
        autor.setPaisNascimento(request.getParameter("pais"));
        autor.setBiografia(request.getParameter("biografia"));
        
        String dataStr = request.getParameter("dataNascimento");
        if (dataStr != null && !dataStr.isEmpty()) {
            autor.setDataNascimento(sdf.parse(dataStr));
        }
        
        autorDAO.atualizar(autor);
        response.sendRedirect(request.getContextPath() + "/autor/");
    }
    
    private void deletarAutor(HttpServletRequest request, HttpServletResponse response) 
            throws SQLException, IOException {
        int id = Integer.parseInt(request.getParameter("id"));
        autorDAO.deletar(id);
        response.sendRedirect(request.getContextPath() + "/autor/");
    }
}