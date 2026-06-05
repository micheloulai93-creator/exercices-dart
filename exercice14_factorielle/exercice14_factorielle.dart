// ============================================================
// EXERCICE 14 : Factorielle
// ============================================================
//
// ANALYSE :
// On demande un nombre entier positif n a l'utilisateur.
// On calcule n! = 1 x 2 x 3 x ... x n
// Cas particulier : 0! = 1
//
// PSEUDO-CODE :
// DEBUT
//   ECRIRE "Entrez un nombre :"
//   LIRE n
//   factorielle <- 1
//   POUR i DE 1 A n FAIRE
//     factorielle <- factorielle x i
//   FIN POUR
//   ECRIRE n, "! = ", factorielle
// FIN
// ============================================================

import 'dart:io';

void main() {
  print('--- Calcul de la factorielle ---');
  print('');

  int n = 0;
  bool valide = false;

  while (!valide) {
    stdout.write('Entrez un nombre entier positif : ');
    String saisie = stdin.readLineSync() ?? '';
    int? parsed = int.tryParse(saisie);
    if (parsed != null && parsed >= 0) {
      n = parsed;
      valide = true;
    } else {
      print('Valeur incorrecte. Veuillez entrer un entier positif ou nul.');
    }
  }

  int factorielle = 1;
  for (int i = 1; i <= n; i++) {
    factorielle *= i;
  }

  print('');
  print('$n! = $factorielle');
}
