class Affirmation {
  final String affirmation;
  Affirmation({required this.affirmation});

  factory Affirmation.fromJson(Map<String, dynamic> json) =>
      Affirmation(affirmation: json['affirmation']);
}
