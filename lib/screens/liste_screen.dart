import 'package:flutter/material.dart';
import '../models/lieu.dart';
import '../data/mock_data.dart';
import '../widgets/lieu_card.dart';

class ListeScreen extends StatefulWidget {
  const ListeScreen({super.key});

  @override
  State<ListeScreen> createState() => _ListeScreenState();
}

class _ListeScreenState extends State<ListeScreen> {
  // Variable d'état pour savoir si le filtre "Lieux accessibles" est activé
  bool _filtrerAccessibles = false;

  // Fonction utilitaire pour forcer l'écran à se rafraîchir
  // utile après être revenu du formulaire d'ajout ou modification
  void _rafraichirDonnees() {
    setState(() {});
  }

  // EXIGENCE CRUD : Suppression avec boîte de dialogue de confirmation
  void _confirmerSuppression(Lieu lieu) {
    showDialog(
      context: context,
      barrierDismissible: false, // L'utilisateur doit obligatoirement cliquer sur un bouton
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Row(
            children: [
              Icon(Icons.warning, color: Colors.orange),
              SizedBox(width: 10),
              Text('Confirmation'),
            ],
          ),
          content: Text('Voulez-vous vraiment supprimer "${lieu.nom}" de vos recensements ODD 10 ?'),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context), // Ferme la boîte de dialogue sans rien faire
              child: const Text('Annuler'),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: Colors.redAccent),
              onPressed: () {
                setState(() {
                  // Supprime le lieu de la liste globale en mémoire
                  listeLieuxGlobal.removeWhere((item) => item.id == lieu.id);
                });
                Navigator.pop(context); // Ferme la boîte de dialogue
                
                // Petit message de confirmation en bas de l'écran
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('${lieu.nom} a été supprimé')),
                );
              },
              child: const Text('Supprimer', style: TextStyle(color: Colors.white)),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    // INTERACTION DYNAMIQUE : Filtrage des lieux selon la note d'accessibilité (>= 3)
    final listAffichee = _filtrerAccessibles
        ? listeLieuxGlobal.where((l) => l.noteAccessibilite >= 3).toList()
        : listeLieuxGlobal;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Accessibilité Sénégal (ODD 10)'),
        actions: [
          // Bouton de filtrage dans la barre d'outils
          IconButton(
            icon: Icon(_filtrerAccessibles ? Icons.filter_alt : Icons.filter_alt_off),
            tooltip: 'Filtrer les lieux accessibles (Note >= 3)',
            onPressed: () {
              setState(() {
                _filtrerAccessibles = !_filtrerAccessibles; // Inverse l'état du filtre
              });
            },
          )
        ],
      ),
      body: Column(
        children: [
          // EXIGENCE PROJET : Encart "À propos" obligatoire complet
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(14),
            margin: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.primaryContainer.withOpacity(0.4),
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: Theme.of(context).colorScheme.primary.withOpacity(0.3)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Étudiant : Mouhammad Ndiaye (DAR26)',
                  style: TextStyle(
                    fontWeight: FontWeight.bold, 
                    color: Theme.of(context).colorScheme.primary,
                    fontSize: 15
                  ),
                ),
                const SizedBox(height: 4),
                const Text('Source : Collecte de terrain en milieux publics à Dakar'),
                const Text('Date de collecte : Juin 2026'),
              ],
            ),
          ),
          
          // La liste des lieux
          Expanded(
            child: listAffichee.isEmpty
                ? const Center(
                    child: Text(
                      'Aucun lieu ne correspond à vos critères.',
                      style: TextStyle(fontSize: 16, fontStyle: FontStyle.italic),
                    ),
                  )
                : ListView.builder(
                    itemCount: listAffichee.length,
                    itemBuilder: (context, index) {
                      final lieu = listAffichee[index];
                      return LieuCard(
                        lieu: lieu,
                        onTap: () {
                          // ROUTAGE : Navigation vers l'écran de détail avec passage de l'objet lieu
                          Navigator.pushNamed(
                            context, 
                            '/detail', 
                            arguments: lieu
                          ).then((_) => _rafraichirDonnees()); // Rafraîchit au retour si modification
                        },
                        onDelete: () => _confirmerSuppression(lieu),
                      );
                    },
                  ),
          ),
        ],
      ),
      
      // Bouton Flottant (FAB) pour ouvrir le formulaire d'ajout
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.pushNamed(context, '/formulaire').then((_) => _rafraichirDonnees());
        },
        backgroundColor: Theme.of(context).colorScheme.primary,
        foregroundColor: Colors.white,
        child: const Icon(Icons.add_location_alt),
      ),
    );
  }
}