package com.example.Back._prueba.modelos;


import jakarta.persistence.*;

@Entity
public class Pais {

    @Id
    @Column(name = "Codigo_pais")
    private Integer codigoPais;

    @Column(name = "Nombre_pais", nullable = false)
    private String nombrePais;

    // Constructor vacío (necesario para JPA)
    public Pais() {
    }

    // Constructor con parámetros
    public Pais(Integer codigoPais, String nombrePais) {
        this.codigoPais = codigoPais;
        this.nombrePais = nombrePais;
    }

    // Getters y Setters
    public Integer getCodigoPais() {
        return codigoPais;
    }

    public void setCodigoPais(Integer codigoPais) {
        this.codigoPais = codigoPais;
    }

    public String getNombrePais() {
        return nombrePais;
    }

    public void setNombrePais(String nombrePais) {
        this.nombrePais = nombrePais;
    }

    // Método toString para facilitar la visualización
    @Override
    public String toString() {
        return "Pais{" +
                "codigoPais=" + codigoPais +
                ", nombrePais='" + nombrePais + '\'' +
                '}';
    }
}

