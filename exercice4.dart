import 'dart:io';
class MotdepasseCourtException implements Exception {
  final String message;
  MotdepasseCourtException(this.message);
  @override
  String toString() => "MotdepasseCourtException: $message";
}
void verifierMotdepasse(String mp) {
  if (mp.length < 6) {
    throw MotdepasseCourtException(
        "Le mot de passe doit contenir au moins 6 caractères.");
  }
}
void main() {
  print("=== Exercice 4 : Exception personnalisée ===");
  stdout.write("Entre un mot de passe : ");
  String motdepasse = stdin.readLineSync() ?? "";
  try {
    verifierMotdepasse(motdepasse);
    print("Mot de passe adéquat");
  } on MotdepasseCourtException catch (e) {
    print(e);
  }
}
