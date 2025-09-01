package com.example.Back._prueba.servicios;

import com.example.Back._prueba.modelos.Pais;
import com.example.Back._prueba.repositorios.PaisesRepositorio;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
public   class PaisesServicio {
    @Autowired
    PaisesRepositorio paisesRepositorio;

    public PaisesServicio(PaisesRepositorio paisesRepositorio) {
        this.paisesRepositorio = paisesRepositorio;
    }

    public List<Pais> mostrarPaises(){
        return paisesRepositorio.findAll();
    }
}