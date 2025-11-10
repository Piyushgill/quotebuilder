// lib/services/quote_storage.dart
import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/quote.dart';

class QuoteStorage {
  static const _key = 'saved_quotes';

  static Future<List<Quote>> loadQuotes() async {
    final prefs = await SharedPreferences.getInstance();
    final data = prefs.getStringList(_key) ?? [];
    return data.map((e) => Quote.fromJson(jsonDecode(e))).toList();
  }

  static Future<void> saveQuote(Quote quote) async {
    final prefs = await SharedPreferences.getInstance();
    final existing = await loadQuotes();
    existing.removeWhere((q) => q.id == quote.id);
    existing.add(quote);
    await prefs.setStringList(
      _key,
      existing.map((q) => jsonEncode(q.toJson())).toList(),
    );
  }

  static Future<void> updateStatus(String id, QuoteStatus newStatus) async {
    final prefs = await SharedPreferences.getInstance();
    final quotes = await loadQuotes();
    final index = quotes.indexWhere((q) => q.id == id);
    if (index != -1) {
      quotes[index].status = newStatus;
      await prefs.setStringList(
        _key,
        quotes.map((q) => jsonEncode(q.toJson())).toList(),
      );
    }
  }

  /// 🗑️ Delete a quote by ID
  static Future<void> deleteQuote(String id) async {
    final prefs = await SharedPreferences.getInstance();
    final quotes = await loadQuotes();
    quotes.removeWhere((q) => q.id == id);
    await prefs.setStringList(
      _key,
      quotes.map((q) => jsonEncode(q.toJson())).toList(),
    );
  }
}
