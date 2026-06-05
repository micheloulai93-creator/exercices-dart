// ============================================================
// EXERCICE 10 : Controle de saisie
// ============================================================
//
// ANALYSE :
// On demande un nombre a l'utilisateur en boucle.
// Si le nombre est superieur a 20, on affiche "Plus petit !"
// Si le nombre est inferieur a 10, on affiche "Plus grand !"
// On s'arrete quand le nombre est compris entre 10 et 20.
//
// PSEUDO-CODE :
// DEBUT
//   REPETER
//     ECRIRE "Entrez un nombre entre 10 et 20 :"
//     LIRE nombre
//     SI nombre > 20 ALORS
//       ECRIRE "Plus petit !"
//     SINON SI nombre < 10 ALORS
//       ECRIRE "Plus grand !"
//   JUSQU'A (nombre >= 10 ET nombre <= 20)
//   ECRIRE "Nombre accepte."
// FIN
// ============================================================

import 'dart:io';

void main() {
  print('--- Controle de saisie ---');
  print('');

  int nombre = 0;
  bool valide = false;

  do {
    stdout.write('Entrez un nombre entre 10 et 20 : ');
    String saisie = stdin.readLineSync() ?? '';
    int? parsed = int.tryParse(saisie);

    if (parsed == null) {
      print('Valeur incorrecte. Veuillez entrer un nombre entier.');
      continue;
    }

    nombre = parsed;

    if (nombre > 20) {
      print('Plus petit !');
    } else if (nombre < 10) {
      print('Plus grand !');
    } else {
      valide = true;
    }
  } while (!valide);

  print('');
  print('Nombre accepte : $nombre');
}
