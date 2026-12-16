class Telephone {
  final String nom;
  final String marque;
  final int prix;
  final String memoire;
  final String description;
  final String image;

  const Telephone({
    required this.nom,
    required this.marque,
    required this.prix,
    required this.memoire,
    required this.description,
    required this.image,
  });

  String get prixFormate {
    final chiffres = prix.toString();
    final groupes = <String>[];
    for (var fin = chiffres.length; fin > 0; fin -= 3) {
      final debut = fin - 3 < 0 ? 0 : fin - 3;
      groupes.add(chiffres.substring(debut, fin));
    }
    return '${groupes.reversed.join(' ')} FCFA';
  }
}
