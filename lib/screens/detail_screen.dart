import 'package:flutter/material.dart';
import '../models/lieu.dart';

class DetailScreen extends StatelessWidget {
  final Lieu lieu;

  const DetailScreen({super.key, required this.lieu});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Consultation du Lieu'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Entête avec l'icône du type de lieu
            Center(
              child: Column(
                children: [
                  CircleAvatar(
                    radius: 40,
                    backgroundColor: Theme.of(context).colorScheme.primaryContainer,
                    child: Icon(
                      lieu.type.icon,
                      size: 40,
                      color: Theme.of(context).colorScheme.primary,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    lieu.nom,
                    style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                    textAlign: TextAlign.center, // <-- Écrit correctement ici !
                  ),
                  const SizedBox(height: 6),
                  Chip(
                    label: Text(lieu.type.label),
                    backgroundColor: Theme.of(context).colorScheme.secondaryContainer,
                  ),
                ],
              ),
            ),
            const Divider(height: 30, thickness: 1),

            // Section Score d'accessibilité
            const Text(
              'Évaluation ODD 10',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.indigo),
            ),
            const SizedBox(height: 10),
            Card(
              elevation: 2,
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'Note d\'accessibilité :',
                      style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
                    ),
                    Row(
                      children: List.generate(5, (index) {
                        return Icon(
                          index < lieu.noteAccessibilite ? Icons.star : Icons.star_border,
                          color: Colors.amber,
                          size: 24,
                        );
                      }),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),

            // Section Détails des critères de terrain
            const Text(
              'Critères de conformité évalués',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.indigo),
            ),
            const SizedBox(height: 10),
            
            // Critère 1 : Rampe d'accès
            ListTile(
              leading: Icon(
                lieu.rampeAcces ? Icons.check_circle : Icons.cancel,
                color: lieu.rampeAcces ? Colors.green : Colors.red,
              ),
              title: const Text('Rampe d\'accès PMR'),
              subtitle: Text(lieu.rampeAcces 
                ? 'Présente et conforme aux normes de mobilité.' 
                : 'Absente ou impraticable pour les fauteuils.'
              ),
            ),
            
            // Critère 2 : Toilettes adaptées
            ListTile(
              leading: Icon(
                lieu.toilettesAdaptees ? Icons.check_circle : Icons.cancel,
                color: lieu.toilettesAdaptees ? Colors.green : Colors.red,
              ),
              title: const Text('Toilettes adaptées PMR'),
              subtitle: Text(lieu.toilettesAdaptees 
                ? 'Aménagées pour les personnes à mobilité réduite.' 
                : 'Non adaptées ou inaccessibles.'
              ),
            ),
          ],
        ),
      ),
    );
  }
}