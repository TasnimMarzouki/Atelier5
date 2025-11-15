import 'dart:io';
void main() {
  print("=== Exercice 2 : Gérer le format des données ===");
  stdout.write("Entre ton âge : ");
  String? saisie = stdin.readLineSync();
  try {
    if (saisie == null || saisie.isEmpty) {
      throw const FormatException("Aucune valeur saisie");
    }
    int age = int.parse(saisie);
    print("Tu as $age ans.");
  } on FormatException catch (_) {
    print("Le format n'est pas valide. Tu dois entrer un nombre entier.");
  } finally {
    print("Fin d'opération");
  }
}
