package br.com.livraria.model;

import java.util.List;

public class Livro {
    private int codigo;
    private String nome;
    private String lingua;
    private int ano;
    private String isbn;
    private List<Autor> autores;
    
    public Livro() {}
    
    public Livro(int codigo, String nome, String lingua, int ano, String isbn) {
        this.codigo = codigo;
        this.nome = nome;
        this.lingua = lingua;
        this.ano = ano;
        this.isbn = isbn;
    }
    
    public int getCodigo() { return codigo; }
    public void setCodigo(int codigo) { this.codigo = codigo; }
    
    public String getNome() { return nome; }
    public void setNome(String nome) { this.nome = nome; }
    
    public String getLingua() { return lingua; }
    public void setLingua(String lingua) { this.lingua = lingua; }
    
    public int getAno() { return ano; }
    public void setAno(int ano) { this.ano = ano; }
    
    public String getIsbn() { return isbn; }
    public void setIsbn(String isbn) { this.isbn = isbn; }
    
    public List<Autor> getAutores() { return autores; }
    public void setAutores(List<Autor> autores) { this.autores = autores; }
}