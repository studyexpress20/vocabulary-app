import 'package:flutter/material.dart';
import '../models/word_model.dart';

class PracticeScreen extends StatefulWidget {
  final List<Word> words;
  const PracticeScreen(this.words, {super.key});

  @override
  State<PracticeScreen> createState() => _PracticeScreenState();
}

class _PracticeScreenState extends State<PracticeScreen> {
  int index = 0;
  bool showMeaning = false;

  void handleNext() {
    setState(() {
      // Moves to the next word, or starts over if at the end
      index = (index + 1) % widget.words.length;
      showMeaning = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final word = widget.words[index];
    final progress = (index + 1) / widget.words.length;

    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC), // Modern light slate background
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_left, color: Color(0xFF475569)),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          "${index + 1} / ${widget.words.length}",
          style: const TextStyle(color: Color(0xFF475569), fontSize: 14),
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 12.0),
        child: Column(
          children: [
            // The Main Practice Card
            Expanded(
              child: Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(24),
                  border: Border.all(color: const Color(0xFFE2E8F0)),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.05),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                // SingleChildScrollView fixes the "Bottom Overflow" error
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(32),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const SizedBox(height: 40),
                      // The Vocabulary Word
                      Text(
                        word.word,
                        textAlign: TextAlign.center,
                        softWrap: true, // Fixes broken/cut-off words
                        style: const TextStyle(
                          fontSize: 42,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF0F172A),
                        ),
                      ),
                      const SizedBox(height: 16),
                      // Decorative Gradient Divider
                      Container(
                        height: 4,
                        width: 80,
                        decoration: BoxDecoration(
                          gradient: const LinearGradient(
                            colors: [Color(0xFFA855F7), Color(0xFFEC4899)],
                          ),
                          borderRadius: BorderRadius.circular(2),
                        ),
                      ),
                      const SizedBox(height: 60),

                      // Toggleable Meaning Section
                      if (!showMeaning)
                        ElevatedButton.icon(
                          onPressed: () => setState(() => showMeaning = true),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFFA855F7),
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(
                                horizontal: 24, vertical: 16),
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12)),
                          ),
                          icon: const Icon(Icons.visibility),
                          label: const Text("Show Meaning",
                              style: TextStyle(
                                  fontSize: 16, fontWeight: FontWeight.w600)),
                        )
                      else
                        Column(
                          children: [
                            _buildInfoBox("Bangla Meaning", word.meaning),
                            const SizedBox(height: 16),
                            // If your model doesn't have an example field, this displays a placeholder
                            _buildInfoBox(
                                "Example",
                                word.example ??
                                    "No example provided for this word."),

                            TextButton.icon(
                              onPressed: () =>
                                  setState(() => showMeaning = false),
                              icon: const Icon(Icons.visibility_off, size: 18),
                              label: const Text("Hide Meaning"),
                              style: TextButton.styleFrom(
                                  foregroundColor: const Color(0xFF64748B)),
                            ),
                          ],
                        ),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(height: 24),

            // Next Word Button
            SizedBox(
              width: double.infinity,
              height: 56,
              child: ElevatedButton(
                onPressed: handleNext,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFA855F7),
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12)),
                  elevation: 0,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      index == widget.words.length - 1
                          ? "Start Over"
                          : "Next Word",
                      style: const TextStyle(
                          fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(width: 8),
                    const Icon(Icons.chevron_right),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),

            // Progress Bar at the bottom
            ClipRRect(
              borderRadius: BorderRadius.circular(4),
              child: LinearProgressIndicator(
                value: progress,
                minHeight: 8,
                backgroundColor: const Color(0xFFE2E8F0),
                valueColor:
                    const AlwaysStoppedAnimation<Color>(Color(0xFFEC4899)),
              ),
            ),
            const SizedBox(height: 12),
          ],
        ),
      ),
    );
  }

  // Helper function to build the meaning and example boxes safely
  Widget _buildInfoBox(String label, String content) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFFF3E8FF), // Light purple background
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label,
              style: const TextStyle(
                  color: Color(0xFF7E22CE),
                  fontSize: 12,
                  fontWeight: FontWeight.bold)),
          const SizedBox(height: 6),
          Text(
            content,
            softWrap: true, // Ensures long text wraps to the next line
            style: TextStyle(
              fontSize: label == "Example" ? 16 : 22,
              fontWeight:
                  label == "Example" ? FontWeight.normal : FontWeight.bold,
              fontStyle:
                  label == "Example" ? FontStyle.italic : FontStyle.normal,
              color: const Color(0xFF581C87),
            ),
          ),
        ],
      ),
    );
  }
}
