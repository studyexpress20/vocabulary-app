// FILE: lib/widgets/word_card.dart

import 'package:flutter/material.dart';
import '../models/word_model.dart';

class WordCard extends StatelessWidget {
  final Word word;

  const WordCard(this.word, {super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.all(12),
      child: ListTile(
        title: Text(word.word, style: const TextStyle(fontSize: 20)),
        subtitle: Text("${word.meaning}\n${word.example}"),
      ),
    );
  }
}
