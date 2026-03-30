import 'package:flutter/material.dart';
import '../models/word_model.dart';
import '../services/storage_service.dart';

class FavoritesScreen extends StatefulWidget {
  final List<Word> words;
  const FavoritesScreen(this.words, {super.key});

  @override
  State<FavoritesScreen> createState() => _FavoritesScreenState();
}

class _FavoritesScreenState extends State<FavoritesScreen> {
  List<Word> favWords = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    load();
  }

  // Load favorites from storage and filter the main word list
  void load() async {
    final favs = await StorageService.getFavorites();
    setState(() {
      favWords = widget.words.where((w) => favs.contains(w.word)).toList();
      isLoading = false;
    });
  }

  // Handle removing a favorite directly from this screen
  void toggleFavorite(String wordText) async {
    await StorageService.saveFavorite(
        wordText); // This usually toggles in StorageService
    load(); // Refresh the list
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC), // slate-50
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header Section
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  TextButton.icon(
                    onPressed: () => Navigator.pop(context),
                    icon: const Icon(Icons.arrow_back,
                        size: 18, color: Color(0xFF475569)),
                    label: const Text("Back to Home",
                        style: TextStyle(color: Color(0xFF475569))),
                  ),
                  Row(
                    children: [
                      const Icon(Icons.star, color: Colors.amber, size: 20),
                      const SizedBox(width: 4),
                      Text(
                        "${favWords.length} Favorites",
                        style: const TextStyle(
                            color: Color(0xFF64748B),
                            fontWeight: FontWeight.w600),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            // Title
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
              child: Text(
                "Your Favorites",
                style: TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF0F172A)),
              ),
            ),

            // List of Favorite Words
            Expanded(
              child: isLoading
                  ? const Center(child: CircularProgressIndicator())
                  : favWords.isEmpty
                      ? _buildEmptyState()
                      : ListView.builder(
                          padding: const EdgeInsets.symmetric(horizontal: 24),
                          itemCount: favWords.length,
                          itemBuilder: (_, i) {
                            return _buildFavoriteCard(favWords[i]);
                          },
                        ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFavoriteCard(Word w) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: const Color(0xFFE2E8F0)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      w.word,
                      softWrap: true, // Fixes long words breaking
                      style: const TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF0F172A)),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      w.meaning,
                      softWrap: true,
                      style: const TextStyle(
                          fontSize: 18,
                          color: Color(0xFF9333EA),
                          fontWeight: FontWeight.w500),
                    ),
                  ],
                ),
              ),
              IconButton(
                onPressed: () => toggleFavorite(w.word),
                icon: const Icon(Icons.star, color: Colors.amber),
                padding: EdgeInsets.zero,
                constraints: const BoxConstraints(),
              ),
            ],
          ),
          const SizedBox(height: 16),
          // Example Box
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: const Color(0xFFF1F5F9), // slate-100
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(
              "\"${w.example}\"",
              softWrap: true, // Fixes long example sentences overflowing
              style: const TextStyle(
                  fontSize: 14,
                  fontStyle: FontStyle.italic,
                  color: Color(0xFF334155)),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: const Color(0xFFF1F5F9),
              shape: BoxShape.circle,
            ),
            child: Icon(Icons.heart_broken_outlined,
                size: 48, color: Colors.grey[400]),
          ),
          const SizedBox(height: 16),
          const Text(
            "No favorites yet",
            style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Color(0xFF0F172A)),
          ),
          const SizedBox(height: 8),
          const Text(
            "Words you star will appear here.",
            style: TextStyle(color: Color(0xFF64748B)),
          ),
        ],
      ),
    );
  }
}
