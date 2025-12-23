import 'dart:convert';
import 'package:flutter/services.dart';
import '../models/news.dart';
import '../models/result.dart';
import '../models/history.dart';

class DataLoader {
  static Future<List<News>> loadNews() async {
    final String jsonString =
        await rootBundle.loadString('data/news.json');
    final List<dynamic> jsonData = json.decode(jsonString);
    return jsonData.map((json) => News.fromJson(json)).toList();
  }

  static Future<List<Result>> loadResults() async {
    final String jsonString =
        await rootBundle.loadString('data/results.json');
    final List<dynamic> jsonData = json.decode(jsonString);
    return jsonData.map((json) => Result.fromJson(json)).toList();
  }

  static Future<List<History>> loadHistory() async {
    final String jsonString =
        await rootBundle.loadString('data/history.json');
    final List<dynamic> jsonData = json.decode(jsonString);
    return jsonData.map((json) => History.fromJson(json)).toList();
  }

  static Future<ResultDetail> loadResultDetail() async {
    final String jsonString =
        await rootBundle.loadString('data/result.json');
    final Map<String, dynamic> jsonData = json.decode(jsonString);
    return ResultDetail.fromJson(jsonData);
  }

  static Future loadResultDetailById(int id) async {}
}

