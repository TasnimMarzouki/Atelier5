void main() {
  print("Début du programme");
  try {
    int resultat = 12 ~/ 0;
    print("Résultat : $resultat");
  } catch (e) {
    print("Division impossible");
  }
  print("Fin du programme");
}
