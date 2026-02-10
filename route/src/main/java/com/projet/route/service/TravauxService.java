package com.projet.route.service;

import com.projet.route.models.Travaux;
import com.projet.route.models.HistoriquesTravaux;
import com.projet.route.models.Signalement;
import com.projet.route.repository.TravauxRepository;
import com.projet.route.repository.HistoriquesTravauxRepository;
import com.projet.route.repository.SignalementRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.math.BigDecimal;
import java.time.LocalDateTime;
import java.util.List;
import java.util.Optional;

@Service
@Transactional
public class TravauxService {

    @Autowired
    private TravauxRepository travauxRepository;

    @Autowired
    private HistoriquesTravauxRepository historiquesTravauxRepository;

    @Autowired
    private SignalementRepository signalementRepository;

    // --- Méthodes CRUD de base ---

    public List<Travaux> getAllTravaux() {
        return travauxRepository.findAll();
    }

    public List<Travaux> getTravauxEnCours() {
        return travauxRepository.findByAvancementLessThan(new BigDecimal("100.00"));
    }

    public Optional<Travaux> getTravauxById(Long id) {
        return travauxRepository.findById(id);
    }

    public Optional<Travaux> getTravauxBySignalementId(Long signalementId) {
        return travauxRepository.findBySignalementIdSignalement(signalementId);
    }

    public Travaux createTravaux(Travaux travaux) {
        // Vérifier si le signalement existe
        if (travaux.getSignalement() != null && travaux.getSignalement().getIdSignalement() != null) {
            Optional<Signalement> signalementOpt = signalementRepository.findById(travaux.getSignalement().getIdSignalement());
            
            if (signalementOpt.isPresent()) {
                // Mettre à jour le statut du signalement
                signalementOpt.get().setStatut("en cours");
                travaux.setSignalement(signalementOpt.get());
            } else {
                throw new RuntimeException("Signalement non trouvé avec l'id: " + travaux.getSignalement().getIdSignalement());
            }
        }
        return travauxRepository.save(travaux);
    }

    public Travaux updateTravaux(Long id, Travaux travauxDetails) {
        Optional<Travaux> optionalTravaux = travauxRepository.findById(id);
        if (optionalTravaux.isPresent()) {
            Travaux travaux = optionalTravaux.get();
            travaux.setBudget(travauxDetails.getBudget());
            travaux.setDateDebutTravaux(travauxDetails.getDateDebutTravaux());
            travaux.setDateFinTravaux(travauxDetails.getDateFinTravaux());
            travaux.setAvancement(travauxDetails.getAvancement());
            
            // Si les travaux sont terminés (avancement = 100), mettre à jour le statut du signalement
            if (travaux.getAvancement().compareTo(new BigDecimal("100.00")) >= 0 && 
                travaux.getSignalement() != null) {
                travaux.getSignalement().setStatut("résolu");
            }
            
            return travauxRepository.save(travaux);
        }
        throw new RuntimeException("Travaux non trouvés avec l'id: " + id);
    }

    public void deleteTravaux(Long id) {
        travauxRepository.deleteById(id);
    }

    // --- Méthode de mise à jour automatique basée sur le statut ---

    public void updateAvancementBasedOnStatut(Long signalementId, String statut) {
        // Trouver les travaux associés au signalement
        Signalement signalement = signalementRepository.findById(signalementId).orElse(null);
        if (signalement == null) {
            return;
        }

        // Déterminer l'avancement basé sur le statut
        BigDecimal avancement;
        String commentaire;
        switch (statut) {
            case "nouveau":
                avancement = BigDecimal.ZERO;
                commentaire = "Travaux non commencés";
                break;
            case "en cours":
                avancement = new BigDecimal("50.00");
                commentaire = "Travaux en cours";
                break;
            case "terminé":
                avancement = new BigDecimal("100.00");
                commentaire = "Travaux terminés";
                break;
            default:
                return;
        }

        // Trouver ou créer les travaux
        Travaux travaux = travauxRepository.findBySignalement(signalement).orElse(null);
        if (travaux != null) {
            // Mettre à jour l'avancement si différent
            if (travaux.getAvancement() == null || travaux.getAvancement().compareTo(avancement) != 0) {
                travaux.setAvancement(avancement);
                travauxRepository.save(travaux);

                // Créer un historique
                HistoriquesTravaux historique = new HistoriquesTravaux();
                historique.setTravaux(travaux);
                historique.setAvancement(avancement);
                historique.setCommentaire(commentaire);
                historique.setDateModification(LocalDateTime.now());
                historiquesTravauxRepository.save(historique);
            }
        }
    }
}
