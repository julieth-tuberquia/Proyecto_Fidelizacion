package com.example.Back._prueba.repositorios;

import com.example.Back._prueba.modelos.Pais;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

@Repository
public interface PaisesRepositorio extends JpaRepository<Pais,Integer> {
}

