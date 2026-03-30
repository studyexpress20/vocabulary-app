// FILE: lib/services/json_service.dart

import 'dart:convert';
import 'package:flutter/services.dart';
import '../models/word_model.dart';

class JsonService {
  static Future<List<Word>> loadWords() async {
    final data = await rootBundle.loadString('assets/word.json');
    final List jsonResult = json.decode(data);
    return jsonResult.map((e) => Word.fromJson(e)).toList();
  }
}
