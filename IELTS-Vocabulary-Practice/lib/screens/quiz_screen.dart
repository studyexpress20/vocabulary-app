import 'dart:math';
import 'package:flutter/material.dart';
import '../models/word_model.dart';

class QuizScreen extends StatefulWidget {
  final List<Word> words;
  const QuizScreen(this.words, {super.key});

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  late Word current;
  late List<String> options;
  String? selectedAnswer;
  bool showResult = false;
  int score = 0;
  int totalQuestions = 0;

  @override
  void initState() {
    super.initState();
    generate();
  }

  void generate() {
    final rand = Random();
    current = widget.words[rand.nextInt(widget.words.length)];

    // Using banglaMeaning from your word model to match the UI design
    options = [current.meaning];
    while (options.length < 4) {
      var m = widget.words[rand.nextInt(widget.words.length)].meaning;
      if (!options.contains(m)) options.add(m);
    }
    options.shuffle();

    setState(() {
      selectedAnswer = null;
      showResult = false;
    });
  }

  void check(String selected) {
    if (showResult) return; // Prevent multiple clicks

    setState(() {
      selectedAnswer = selected;
      showResult = true;
      totalQuestions++;
      if (selected == current.meaning) {
        score++;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC), // slate-50
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Color(0xFF475569)),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          "Score: $score / $totalQuestions",
          style: const TextStyle(
              color: Color(0xFF475569),
              fontSize: 16,
              fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        // FIX: Prevents "Bottom Overflow"
        padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 12.0),
        child: Column(
          children: [
            // Question Card
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(32),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(24),
                border: Border.all(color: const Color(0xFFE2E8F0)),
                boxShadow: [
                  BoxShadow(
                      color: Colors.black.withValues(alpha: 0.05),
                      blurRadius: 10,
                      offset: const Offset(0, 4)),
                ],
              ),
              child: Column(
                children: [
                  const Text(
                    "What is the meaning of:",
                    style: TextStyle(color: Color(0xFF64748B), fontSize: 14),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    current.word,
                    textAlign: TextAlign.center,
                    softWrap: true, // FIX: Prevents word breaking
                    style: const TextStyle(
                        fontSize: 42,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF0F172A)),
                  ),
                  const SizedBox(height: 16),
                  Container(
                    height: 4,
                    width: 80,
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(colors: [
                        Color(0xFF22C55E),
                        Color(0xFF14B8A6)
                      ]), // green to teal
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                  const SizedBox(height: 32),

                  // Options List
                  ...options.map((option) => _buildOptionButton(option)),

                  // Result and Example Section
                  if (showResult) ...[
                    const SizedBox(height: 24),
                    _buildResultIndicator(),
                    const SizedBox(height: 16),
                    _buildExampleBox(),
                  ],
                ],
              ),
            ),
            const SizedBox(height: 24),

            // Next Question Button
            if (showResult)
              SizedBox(
                width: double.infinity,
                height: 56,
                child: ElevatedButton(
                  onPressed: generate,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF22C55E),
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12)),
                  ),
                  child: const Text("Next Question",
                      style:
                          TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                ),
              ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  Widget _buildOptionButton(String option) {
    bool isCorrect = option == current.meaning;
    bool isSelected = option == selectedAnswer;

    Color borderColor = const Color(0xFFE2E8F0);
    Color bgColor = const Color(0xFFF8FAFC);
    Widget? icon;

    if (showResult) {
      if (isCorrect) {
        borderColor = Colors.green;
        bgColor = const Color(0xFFDCFCE7);
        icon = const Icon(Icons.check_circle, color: Colors.green, size: 20);
      } else if (isSelected) {
        borderColor = Colors.red;
        bgColor = const Color(0xFFFEE2E2);
        icon = const Icon(Icons.cancel, color: Colors.red, size: 20);
      }
    }

    return Padding(
      padding: const EdgeInsets.only(bottom: 12.0),
      child: InkWell(
        onTap: () => check(option),
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          decoration: BoxDecoration(
            color: bgColor,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: borderColor, width: 2),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  option,
                  softWrap:
                      true, // FIX: Long Bengali meanings wrap instead of breaking
                  style:
                      const TextStyle(fontSize: 18, color: Color(0xFF0F172A)),
                ),
              ),
              if (icon != null) icon,
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildResultIndicator() {
    bool isCorrect = selectedAnswer == current.meaning;
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: isCorrect ? const Color(0xFFDCFCE7) : const Color(0xFFFEE2E2),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        isCorrect ? "✓ Correct!" : "✗ Incorrect",
        textAlign: TextAlign.center,
        style: TextStyle(
          fontWeight: FontWeight.bold,
          color: isCorrect ? const Color(0xFF166534) : const Color(0xFF991B1B),
        ),
      ),
    );
  }

  Widget _buildExampleBox() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFFF1F5F9), // slate-100
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text("Example:",
              style: TextStyle(
                  color: Color(0xFF64748B),
                  fontSize: 12,
                  fontWeight: FontWeight.bold)),
          const SizedBox(height: 4),
          Text(
            current.example,
            softWrap: true, // FIX: Example sentences wrap correctly
            style: const TextStyle(
                fontSize: 16,
                fontStyle: FontStyle.italic,
                color: Color(0xFF1E293B)),
          ),
        ],
      ),
    );
  }
}
