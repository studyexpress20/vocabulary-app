import 'package:flutter/material.dart';
import '../models/word_model.dart';
import '../services/storage_service.dart';

class StudyScreen extends StatefulWidget {
  final List<Word> words;
  const StudyScreen(this.words, {super.key});

  @override
  State<StudyScreen> createState() => _StudyScreenState();
}

class _StudyScreenState extends State<StudyScreen> {
  int index = 0;
  bool isFav = false;

  @override
  void initState() {
    super.initState();
    _checkFavorite();
  }

  // Check if current word is favorite when moving between words
  Future<void> _checkFavorite() async {
    // Note: Assuming your StorageService has a method to check favorites
    // If not, this logic can be updated to match your service
    final word = widget.words[index];
    // bool status = await StorageService.isFavorite(word.word);
    // setState(() => isFav = status);
  }

  void handleNext() {
    if (index < widget.words.length - 1) {
      setState(() {
        index++;
        isFav = false; // Reset/re-check for the next word
      });
      _checkFavorite();
    }
  }

  void handlePrevious() {
    if (index > 0) {
      setState(() {
        index--;
        isFav = false;
      });
      _checkFavorite();
    }
  }

  @override
  Widget build(BuildContext context) {
    final word = widget.words[index];
    final progress = (index + 1) / widget.words.length;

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
          "${index + 1} / ${widget.words.length}",
          style: const TextStyle(color: Color(0xFF475569), fontSize: 14),
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 12.0),
        child: Column(
          children: [
            // The Main Word Card
            Expanded(
              child: Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(24),
                  border: Border.all(color: const Color(0xFFE2E8F0)),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.05),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                // SingleChildScrollView prevents "Bottom Overflow"
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(32),
                  child: Column(
                    children: [
                      // Word Header
                      Text(
                        word.word,
                        textAlign: TextAlign.center,
                        softWrap: true, // Prevents word breaking
                        style: const TextStyle(
                          fontSize: 48,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF0F172A),
                        ),
                      ),
                      const SizedBox(height: 16),
                      // Gradient Divider
                      Container(
                        height: 4,
                        width: 80,
                        decoration: BoxDecoration(
                          gradient: const LinearGradient(
                            colors: [
                              Color(0xFF3B82F6),
                              Color(0xFF8B5CF6)
                            ], // blue to purple
                          ),
                          borderRadius: BorderRadius.circular(2),
                        ),
                      ),
                      const SizedBox(height: 40),

                      // Bangla Meaning Box
                      _buildInfoBox("Bangla Meaning", word.meaning),
                      const SizedBox(height: 16),

                      // Example Box
                      _buildInfoBox("Example Sentence", word.example),
                      const SizedBox(height: 32),

                      // Favorite Button
                      OutlinedButton.icon(
                        onPressed: () async {
                          await StorageService.saveFavorite(word.word);
                          setState(() => isFav = true);
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text("Added to Favorites")),
                          );
                        },
                        icon: Icon(
                          isFav ? Icons.star : Icons.star_border,
                          color:
                              isFav ? Colors.orange : const Color(0xFF64748B),
                        ),
                        label: Text(
                          isFav ? "Marked as Favorite" : "Mark as Favorite",
                          style: const TextStyle(color: Color(0xFF1E293B)),
                        ),
                        style: OutlinedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 20, vertical: 12),
                          side: const BorderSide(color: Color(0xFFE2E8F0)),
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12)),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(height: 24),

            // Navigation Row
            Row(
              children: [
                Expanded(
                  child: SizedBox(
                    height: 56,
                    child: OutlinedButton.icon(
                      onPressed: index > 0 ? handlePrevious : null,
                      icon: const Icon(Icons.chevron_left),
                      label: const Text("Previous",
                          style: TextStyle(fontWeight: FontWeight.bold)),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: const Color(0xFF475569),
                        side: const BorderSide(color: Color(0xFFE2E8F0)),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12)),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: SizedBox(
                    height: 56,
                    child: ElevatedButton.icon(
                      onPressed:
                          index < widget.words.length - 1 ? handleNext : null,
                      icon: const Text("Next",
                          style: TextStyle(fontWeight: FontWeight.bold)),
                      label: const Icon(Icons.chevron_right),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF3B82F6),
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12)),
                        elevation: 0,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),

            // Progress Indicator
            ClipRRect(
              borderRadius: BorderRadius.circular(4),
              child: LinearProgressIndicator(
                value: progress,
                minHeight: 8,
                backgroundColor: const Color(0xFFE2E8F0),
                valueColor:
                    const AlwaysStoppedAnimation<Color>(Color(0xFF3B82F6)),
              ),
            ),
            const SizedBox(height: 12),
          ],
        ),
      ),
    );
  }

  // Helper for info boxes to ensure text wraps
  Widget _buildInfoBox(String label, String content) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFFF1F5F9), // slate-100
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label,
              style: const TextStyle(
                  color: Color(0xFF64748B),
                  fontSize: 12,
                  fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          Text(
            content,
            softWrap: true, // Critical for long Bangla text
            style: TextStyle(
              fontSize: label.contains("Meaning") ? 24 : 18,
              fontWeight: label.contains("Meaning")
                  ? FontWeight.bold
                  : FontWeight.normal,
              fontStyle: label.contains("Example")
                  ? FontStyle.italic
                  : FontStyle.normal,
              color: const Color(0xFF1E293B),
            ),
          ),
        ],
      ),
    );
  }
}
