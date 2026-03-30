// FILE: lib/screens/home_screen.dart

import 'package:flutter/material.dart';
import '../models/word_model.dart';
import '../services/json_service.dart';
import 'study_screen.dart';
import 'practice_screen.dart';
import 'quiz_screen.dart';
import 'search_screen.dart';
import 'favorites_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<Word> words = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    load();
  }

  void load() async {
    final loadedWords = await JsonService.loadWords();
    setState(() {
      words = loadedWords;
      isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    // Mock "Word of the Day" logic from Home.tsx
    final wordOfTheDay = words.isNotEmpty ? words[0] : null;

    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC), // slate-50 background
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(24.0), // p-6
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: 40),
              // Header section
              const Text(
                "Vocabulary Builder",
                textAlign: TextAlign.center,
                style: TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF0F172A)),
              ),
              const SizedBox(height: 8),
              const Text(
                "Enhance your English vocabulary with Bangla meanings",
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 14, color: Color(0xFF475569)),
              ),
              const SizedBox(height: 24),

              // Word of the Day Card
              if (wordOfTheDay != null)
                Container(
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [
                        Color(0xFF6366F1),
                        Color(0xFF9333EA)
                      ], // indigo to purple
                    ),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Row(
                        children: [
                          Icon(Icons.star, color: Colors.white, size: 20),
                          SizedBox(width: 8),
                          Text("Word of the Day",
                              style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.w500)),
                        ],
                      ),
                      const SizedBox(height: 12),
                      Text(wordOfTheDay.word,
                          style: const TextStyle(
                              color: Colors.white,
                              fontSize: 28,
                              fontWeight: FontWeight.bold)),
                      Text(wordOfTheDay.meaning,
                          style: TextStyle(
                              color: Colors.white.withOpacity(0.9),
                              fontSize: 18)),
                    ],
                  ),
                ),
              const SizedBox(height: 16),

              // Stats Row
              Row(
                children: [
                  Expanded(
                      child: _buildStatCard(
                          "Total Words", words.length.toString(), Colors.blue)),
                  const SizedBox(width: 16),
                  Expanded(
                      child: _buildStatCard("Favorites", "0", Colors.purple)),
                ],
              ),
              const SizedBox(height: 24),

              // Mode Buttons (List of Cards)
              _buildModeCard(
                context,
                title: "Study Mode",
                subtitle: "Learn words with meanings and examples",
                icon: Icons.book_outlined,
                color: Colors.blue,
                onTap: () => Navigator.push(context,
                    MaterialPageRoute(builder: (_) => StudyScreen(words))),
              ),
              _buildModeCard(
                context,
                title: "Practice Mode",
                subtitle: "Test your memory by revealing meanings",
                icon: Icons.psychology_outlined,
                color: Colors.purple,
                onTap: () => Navigator.push(context,
                    MaterialPageRoute(builder: (_) => PracticeScreen(words))),
              ),
              _buildModeCard(
                context,
                title: "Quiz Mode",
                subtitle: "Challenge yourself with multiple choice",
                icon: Icons.emoji_events_outlined,
                color: Colors.green,
                onTap: () => Navigator.push(context,
                    MaterialPageRoute(builder: (_) => QuizScreen(words))),
              ),
              const SizedBox(height: 16),

              // Quick Actions Row
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton.icon(
                      style: OutlinedButton.styleFrom(
                          padding: const EdgeInsets.all(16)),
                      onPressed: () => Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (_) => FavoritesScreen(words))),
                      icon: const Icon(Icons.star_border),
                      label: const Text("Favorites"),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: OutlinedButton.icon(
                      style: OutlinedButton.styleFrom(
                          padding: const EdgeInsets.all(16)),
                      onPressed: () => Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (_) => SearchScreen(words))),
                      icon: const Icon(Icons.search),
                      label: const Text("Search"),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStatCard(String label, String value, Color color) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFE2E8F0)),
      ),
      child: Column(
        children: [
          Text(value,
              style: TextStyle(
                  fontSize: 24, fontWeight: FontWeight.bold, color: color)),
          Text(label,
              style: const TextStyle(fontSize: 12, color: Color(0xFF64748B))),
        ],
      ),
    );
  }

  Widget _buildModeCard(BuildContext context,
      {required String title,
      required String subtitle,
      required IconData icon,
      required Color color,
      required VoidCallback onTap}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12.0),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: const Color(0xFFE2E8F0)),
          ),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                    color: color.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(8)),
                child: Icon(icon, color: color),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title,
                        style: const TextStyle(
                            fontSize: 18, fontWeight: FontWeight.bold)),
                    Text(subtitle,
                        style: const TextStyle(
                            fontSize: 12, color: Color(0xFF64748B))),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
