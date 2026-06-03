import 'package:flutter/material.dart';

// ==========================================
// 1. EXIGENCE DART : DÉFINITION DE L'ENUM
// ==========================================
// Cet enum permet de typer proprement les catégories de lieux publics
// demandées par le sujet (école, hôpital, marché, ou autre).
enum TypeLieu {
  ecole('École', Icons.school),
  hopital('Hôpital', Icons.local_hospital),
  marche('Marché', Icons.shopping_bag),
  autre('Autre', Icons.place);

  final String label;     // Le nom en texte lisible pour l'utilisateur
  final IconData icon;    // L'icône graphique associée au type de lieu
  
  const TypeLieu(this.label, this.icon);
}

// ==========================================
// 2. EXIGENCE DART : CLASSE MODÈLE
// ==========================================
class Lieu {
  final String id;
  final String nom;
  final TypeLieu type;
  final bool rampeAcces;
  final bool toilettesAdaptees;
  late final int noteAccessibilite; // Variable calculée automatiquement à l'initialisation

  // Constructeur utilisant des paramètres nommés obligatoires (required)
  Lieu({
    required this.id,
    required this.nom,
    required this.type,
    required this.rampeAcces,
    required this.toilettesAdaptees,
  }) {
    // Dès qu'un objet Lieu est instancié, on calcule sa note sur 5
    noteAccessibilite = _calculerNote();
  }

  // =======================================================
  // 3. EXIGENCE FORMULE : LOGIQUE DE CALCUL DE LA NOTE
  // =======================================================
  // Calcule dynamiquement une note d'accessibilité sur 5
  int _calculerNote() {
    int note = 1; // Note minimale de 1/5 pour l'effort d'avoir recensé le lieu
    
    if (rampeAcces) {
      note += 2; // +2 points si une rampe d'accès est présente
    }
    
    if (toilettesAdaptees) {
      note += 2; // +2 points si des toilettes adaptées PMR existent
    }
    
    return note;
  }
}