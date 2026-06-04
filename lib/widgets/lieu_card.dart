import 'package:flutter/material.dart';
import '../models/lieu.dart';

class LieuCard extends StatelessWidget {
  final Lieu lieu;
  final VoidCallback onTap;
  final VoidCallback onDelete;

  const LieuCard({
    super.key,
    required this.lieu,
    required this.onTap,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ListTile(
        onTap: onTap,
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),

        // Affichage dynamique de l'icône selon le type de lieu
        leading: CircleAvatar(
          radius: 24,
          backgroundColor: Theme.of(context).colorScheme.primaryContainer,
          child: Icon(
            lieu.type.icon,
            color: Theme.of(context).colorScheme.primary,
            size: 24,
          ),
        ),

        // Nom du lieu public
        title: Text(
          lieu.nom,
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
        ),

        // Sous-titre contenant le type et les étoiles de notation
        subtitle: Padding(
          padding: const EdgeInsets.only(top: 6.0),
          child: Row(
            children: [
              Text(
                lieu.type.label,
                style: TextStyle(color: Colors.grey[700], fontSize: 14),
              ),
              const Spacer(),

              // Génération dynamique des étoiles sur 5 selon noteAccessibilite
              Row(
                children: List.generate(5, (index) {
                  return Icon(
                    index < lieu.noteAccessibilite
                        ? Icons.star
                        : Icons.star_border,
                    color: Colors.amber,
                    size: 18,
                  );
                }),
              ),
            ],
          ),
        ),

        // Bouton de suppression (icône poubelle rouge)
        trailing: IconButton(
          icon: const Icon(Icons.delete_outline, color: Colors.redAccent),
          onPressed: onDelete,
        ),
      ),
    );
  }
}