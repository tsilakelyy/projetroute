package com.projet.route.repository;

import org.springframework.data.jpa.repository.JpaRepository;

import com.projet.route.models.Signalement;

import java.time.LocalDateTime;
import java.util.List;

public interface SignalementRepository extends JpaRepository<Signalement, Long> {
    Signalement findByFirestoreId(String firestoreId);
    
    List<Signalement> findByIdUser(String idUser);
    
    List<Signalement> findByStatut(String statut);
    
    List<Signalement> findByDateAjouteBetween(LocalDateTime start, LocalDateTime end);
}