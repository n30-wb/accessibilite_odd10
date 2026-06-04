import 'package:flutter/material.dart';
import '../models/lieu.dart';
import '../data/mock_data.dart';

class FormulaireScreen extends StatefulWidget {
  const FormulaireScreen({super.key});

  @override
  State<FormulaireScreen> createState() => _FormulaireScreenState();
}

class _FormulaireScreenState extends State<FormulaireScreen> {
  // Clé globale nécessaire pour valider les champs du formulaire
  final _formKey = GlobalKey<FormState>();

  // Contrôleur pour récupérer le texte du champ "Nom du lieu"
  final _nomController = TextEditingController();

  // Valeurs par défaut pour les champs du formulaire
  TypeLieu _typeSelectionne = TypeLieu.ecole;
  bool _rampeAcces = false;
  bool _toilettesAdaptees = false;

  @override
  void dispose() {
    // Libération du contrôleur quand l'écran est détruit pour éviter les fuites de mémoire
    _nomController.dispose();
    super.dispose();
  }

  // Fonction de sauvegarde du formulaire (Action de création CRUD)
  void _sauvegarderFormulaire() {
    // 1. On déclenche la validation visuelle des champs
    if (_formKey.currentState!.validate()) {
      
      // 2. Si le formulaire est valide, on crée un nouvel objet Lieu
      final nouveauLieu = Lieu(
        id: DateTime.now().millisecondsSinceEpoch.toString(), // Génération d'un ID unique basé sur le temps
        nom: _nomController.text.trim(),
        type: _typeSelectionne,
        rampeAcces: _rampeAcces,
        toilettesAdaptees: _toilettesAdaptees,
      );

      // 3. On ajoute le lieu créé dans notre liste globale en mémoire
      listeLieuxGlobal.add(nouveauLieu);

      // 4. Petit message de succès temporaire en bas de l'écran
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('"${nouveauLieu.nom}" ajouté avec succès !')),
      );

      // 5. On quitte l'écran et on retourne à la liste principale
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Recenser un Lieu Public'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey, // Association de la clé de validation
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Text(
                'Informations Générales',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.indigo),
              ),
              const SizedBox(height: 12),

              // EXIGENCE : Champ texte validé pour le nom du lieu
              TextFormField(
                controller: _nomController,
                decoration: const InputDecoration(
                  labelText: 'Nom du lieu public *',
                  hintText: 'Ex: Mairie de Rufisque, Gare de Dakar...',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.business),
                ),
                // Logique de validation
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Veuillez saisir un nom pour ce lieu';
                  }
                  if (value.trim().length < 3) {
                    return 'Le nom doit contenir au moins 3 caractères';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 20),

              // EXIGENCE : Menu déroulant (Dropdown) mappé sur l'enum TypeLieu
              DropdownButtonFormField<TypeLieu>(
                value: _typeSelectionne,
                decoration: const InputDecoration(
                  labelText: 'Type de lieu public',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.category),
                ),
                items: TypeLieu.values.map((TypeLieu type) {
                  return DropdownMenuItem<TypeLieu>(
                    value: type,
                    child: Row(
                      children: [
                        Icon(type.icon, size: 20, color: Colors.indigo),
                        const SizedBox(width: 10),
                        Text(type.label),
                      ],
                    ),
                  );
                }).toList(),
                onChanged: (TypeLieu? valeurModifiee) {
                  if (valeurModifiee != null) {
                    setState(() {
                      _typeSelectionne = valeurModifiee;
                    });
                  }
                },
              ),
              const SizedBox(height: 24),

              const Text(
                'Critères d\'Accessibilité ODD 10',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.indigo),
              ),
              const SizedBox(height: 8),

              // EXIGENCE UI : Composant Switch interactif pour la rampe d'accès
              SwitchListTile(
                title: const Text('Présence d\'une rampe d\'accès PMR'),
                subtitle: const Text('Le bâtiment possède-t-il une rampe inclinée pour fauteuils roulants ?'),
                value: _rampeAcces,
                secondary: const Icon(Icons.accessible_forward, color: Colors.teal),
                onChanged: (bool valeur) {
                  setState(() {
                    _rampeAcces = valeur;
                  });
                },
              ),

              // EXIGENCE UI : Composant Switch interactif pour les toilettes
              SwitchListTile(
                title: const Text('Toilettes adaptées PMR'),
                subtitle: const Text('Existe-t-il des cabines sanitaires larges et équipées de barres d\'appui ?'),
                value: _toilettesAdaptees,
                secondary: const Icon(Icons.wc, color: Colors.teal),
                onChanged: (bool valeur) {
                  setState(() {
                    _toilettesAdaptees = valeur;
                  });
                },
              ),
              const SizedBox(height: 30),

              // Bouton de soumission qui déclenche la sauvegarde
              ElevatedButton.icon(
                onPressed: _sauvegarderFormulaire,
                icon: const Icon(Icons.save),
                label: const Text('Enregistrer le recensement', style: TextStyle(fontSize: 16)),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.indigo,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}