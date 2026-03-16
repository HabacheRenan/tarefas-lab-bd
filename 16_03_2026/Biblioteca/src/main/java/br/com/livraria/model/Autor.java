package br.com.livraria.model;

import java.util.Date;

public class Autor {
    private int id;
    private String nome;
    private Date dataNascimento;
    private String paisNascimento;
    private String biografia;
    
    public Autor() {}
    
    public Autor(int id, String nome, Date dataNascimento, String paisNascimento, String biografia) {
        this.id = id;
        this.nome = nome;
        this.dataNascimento = dataNascimento;
        this.paisNascimento = paisNascimento;
        this.biografia = biografia;
    }
    
    public int getId() { return id; }
    public void setId(int id) { this.id = id; }
    
    public String getNome() { return nome; }
    public void setNome(String nome) { this.nome = nome; }
    
    public Date getDataNascimento() { return dataNascimento; }
    public void setDataNascimento(Date dataNascimento) { this.dataNascimento = dataNascimento; }
    
    public String getPaisNascimento() { return paisNascimento; }
    public void setPaisNascimento(String paisNascimento) { this.paisNascimento = paisNascimento; }
    
    public String getBiografia() { return biografia; }
    public void setBiografia(String biografia) { this.biografia = biografia; }
}