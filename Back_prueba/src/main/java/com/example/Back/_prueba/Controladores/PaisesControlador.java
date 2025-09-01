package com.example.Back._prueba.Controladores;
import com.example.Back._prueba.modelos.Pais;
import com.example.Back._prueba.servicios.PaisesServicio;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import java.util.List;

@RestController
@RequestMapping("/pais")
public class PaisesControlador {
    @Autowired
    PaisesServicio paisesServicio;

    public PaisesControlador(PaisesServicio paisesServicio) {
        this.paisesServicio = paisesServicio;
    }
    @GetMapping
    public ResponseEntity<List<Pais>> mostrarPaises(){
        List<Pais> Paises=paisesServicio.mostrarPaises();
        return ResponseEntity.ok(Paises);
    }
}
