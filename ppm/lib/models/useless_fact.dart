// Model untuk menampung data dari Useless Facts API
class UselessFact {
  final String text;

  const UselessFact({
    required this.text,
  });

  factory UselessFact.fromJson(Map<String, dynamic> json) {
    return UselessFact(
      text: json['text'] as String,
    );
  }
}
