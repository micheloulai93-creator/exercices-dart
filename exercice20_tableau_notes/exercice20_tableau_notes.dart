// ============================================================
// EXERCICE 20 : Tableau de notes
// ============================================================
//
// ANALYSE :
// On declare un tableau de 9 notes.
// On demande a l'utilisateur de saisir chaque note (entre 0 et 20).
// On affiche ensuite toutes les notes saisies.
// On calcule et affiche la moyenne.
//
// PSEUDO-CODE :
// DEBUT
//   DECLARER notes[9]
//   POUR i DE 0 A 8 FAIRE
//     ECRIRE "Entrez la note ", i+1, " :"
//     LIRE notes[i]
//   FIN POUR
//   somme <- 0
//   POUR i DE 0 A 8 FAIRE
//     somme <- somme + notes[i]
//   FIN POUR
//   moyenne <- somme / 9
//   ECRIRE "Moyenne : ", moyenne
// FIN
// ============================================================

import 'dart:io';

void main() {
  print('--- Tableau de 9 notes ---');
  print('');

  List<double> notes = List.filled(9, 0.0);

  // Saisie des notes
  for (int i = 0; i < 9; i++) {
    bool valide = false;
    while (!valide) {
      stdout.write('Entrez la note ${i + 1} (entre 0 et 20) : ');
      String saisie = (stdin.readLineSync() ?? '').replaceAll(',', '.');
      double? parsed = double.tryParse(saisie);
      if (parsed != null && parsed >= 0 && parsed <= 20) {
        notes[i] = parsed;
        valide = true;
      } else {
        print('Valeur incorrecte. Entrez un nombre entre 0 et 20.');
      }
    }
  }

  // Affichage des notes
  print('');
  print('Notes saisies :');
  for (int i = 0; i < 9; i++) {
    print('  Note ${i + 1} : ${notes[i]}');
  }

  // Calcul de la moyenne
  double somme = 0;
  for (int i = 0; i < 9; i++) {
    somme += notes[i];
  }
  double moyenne = somme / 9;

  print('');
  print('Moyenne : ${moyenne.toStringAsFixed(2)} / 20');
}
