// FILE: lib/models/word_model.dart

class Word {
  final String word;
  final String meaning;
  final String example;

  Word({
    required this.word,
    required this.meaning,
    required this.example,
  });

  factory Word.fromJson(Map<String, dynamic> json) {
    return Word(
      word: json['Word'] ?? '',
      meaning: json['Meaning'] ?? '',
      example: json['Example'] ?? '',
    );
  }
}
