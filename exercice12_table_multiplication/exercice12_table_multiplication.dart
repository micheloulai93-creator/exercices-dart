// ============================================================
// EXERCICE 12 : Table de multiplication
// ============================================================
//
// ANALYSE :
// On demande un nombre a l'utilisateur.
// On affiche sa table de multiplication de 1 a 10.
//
// PSEUDO-CODE :
// DEBUT
//   ECRIRE "Entrez un nombre :"
//   LIRE n
//   POUR i DE 1 A 10 FAIRE
//     ECRIRE n, " x ", i, " = ", n * i
//   FIN POUR
// FIN
// ============================================================

import 'dart:io';

void main() {
  print('--- Table de multiplication ---');
  print('');

  int n = 0;
  bool valide = false;

  while (!valide) {
    stdout.write('Entrez un nombre : ');
    String saisie = stdin.readLineSync() ?? '';
    int? parsed = int.tryParse(saisie);
    if (parsed != null) {
      n = parsed;
      valide = true;
    } else {
      print('Valeur incorrecte. Veuillez entrer un nombre entier.');
    }
  }

  print('');
  print('Table de multiplication de $n :');
  print('');

  for (int i = 1; i <= 10; i++) {
    print('$n x $i = ${n * i}');
  }
}
