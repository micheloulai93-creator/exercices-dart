// ============================================================
// EXERCICE 5 : Impot des habitants de Zorglub
// ============================================================
//
// ANALYSE :
// On demande le sexe et l'age de l'habitant.
// Un homme de plus de 20 ans est imposable.
// Une femme entre 18 et 35 ans est imposable.
// Dans tous les autres cas, l'habitant n'est pas imposable.
//
// PSEUDO-CODE :
// DEBUT
//   ECRIRE "Entrez votre sexe (H/F) :"
//   LIRE sexe
//   ECRIRE "Entrez votre age :"
//   LIRE age
//   SI sexe = "H" ET age > 20 ALORS
//     ECRIRE "Vous etes imposable."
//   SINON SI sexe = "F" ET age >= 18 ET age <= 35 ALORS
//     ECRIRE "Vous etes imposable."
//   SINON
//     ECRIRE "Vous n'etes pas imposable."
//   FIN SI
// FIN
// ============================================================

import 'dart:io';

void main() {
  print('--- Impot des habitants de Zorglub ---');
  print('');

  // Saisie du sexe
  String sexe = '';
  while (sexe != 'H' && sexe != 'F') {
    stdout.write('Entrez votre sexe (H pour Homme, F pour Femme) : ');
    sexe = (stdin.readLineSync() ?? '').toUpperCase().trim();
    if (sexe != 'H' && sexe != 'F') {
      print('Valeur incorrecte. Veuillez entrer H ou F.');
    }
  }

  // Saisie de l'age
  int age = 0;
  bool ageValide = false;
  while (!ageValide) {
    stdout.write('Entrez votre age : ');
    String saisie = stdin.readLineSync() ?? '';
    int? parsed = int.tryParse(saisie);
    if (parsed != null && parsed >= 0) {
      age = parsed;
      ageValide = true;
    } else {
      print('Valeur incorrecte. Veuillez entrer un age valide.');
    }
  }

  print('');

  // Verification des conditions
  if (sexe == 'H' && age > 20) {
    print('Vous etes imposable.');
  } else if (sexe == 'F' && age >= 18 && age <= 35) {
    print('Vous etes imposable.');
  } else {
    print('Vous n\'etes pas imposable.');
  }
}
