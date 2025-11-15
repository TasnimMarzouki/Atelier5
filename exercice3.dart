import 'dart:io';
void verifierMotdepasse(String mp) {
  if (mp.length < 6) {
    throw Exception("Le mot de passe doit contenir au moins 6 caractères.");
  }
}
void main() {
  print("=== Exercice 3 : Lever une exception ===");
  stdout.write("Entre un mot de passe : ");
  String motdepasse = stdin.readLineSync() ?? "";
  try {
    verifierMotdepasse(motdepasse);
    print("Mot de passe adéquat");
  } catch (e) {
    print("Erreur : $e");
  }
}
