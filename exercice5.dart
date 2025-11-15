import 'dart:io';
class NombreNegatifException implements Exception {
  final String message;
  NombreNegatifException(this.message);
  @override
  String toString() => "NombreNegatifException: $message";
}
void main() {
  print("=== Exercice 5 : Exception personnalisée sur un nombre ===");
  stdout.write("Entre un nombre : ");
  String? saisie = stdin.readLineSync();
  try {
    if (saisie == null || saisie.isEmpty) {
      throw const FormatException("Aucune valeur saisie");
    }
    int nombre = int.parse(saisie);
    if (nombre < 0) {
      throw NombreNegatifException("Le nombre ne peut pas être négatif.");
    }
    int carre = nombre * nombre;
    print("Le carré de $nombre est $carre.");
  } on FormatException {
    print("Tu dois entrer un nombre entier valide.");
  } on NombreNegatifException catch (e) {
    print(e);
  } finally {
    print("Fin du programme (bloc finally exécuté).");
  }
}
