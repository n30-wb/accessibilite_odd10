import '../models/lieu.dart';

// =========================================================================
// STOCKAGE EN MÉMOIRE DE TES 4 DONNÉES RÉELLES DE TERRAIN (DAKAR)
// =========================================================================
// Cette liste globale permettra à l'application d'effectuer les opérations
// du CRUD (Ajout, Lecture, Modification, Suppression) directement en direct.

List<Lieu> listeLieuxGlobal = [
  Lieu(
    id: '1',
    nom: 'ESMT Dakar - Bâtiment Administratif',
    type: TypeLieu.ecole,
    rampeAcces: true,
    toilettesAdaptees: false,
  ),
  Lieu(
    id: '2',
    nom: 'Hôpital Principal de Dakar (Urgences)',
    type: TypeLieu.hopital,
    rampeAcces: true,
    toilettesAdaptees: true,
  ),
  Lieu(
    id: '3',
    nom: 'Marché Tilène de la Médina',
    type: TypeLieu.marche,
    rampeAcces: false,
    toilettesAdaptees: false,
  ),
  Lieu(
    id: '4',
    nom: 'Centre Culturel Blaise Senghor',
    type: TypeLieu.autre,
    rampeAcces: true,
    toilettesAdaptees: true,
  ),
];