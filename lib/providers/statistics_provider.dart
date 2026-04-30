import 'package:flutter/material.dart';
import '../models/token_usage.dart';
import '../services/storage_service.dart';

class StatisticsProvider extends ChangeNotifier {
  List<TokenUsage> _usageHistory = [];
  double _totalCost = 0;
  int _totalTokens = 0;
  Map<String, double> _dailyCosts = {};
  Map<String, double> _modelCosts = {};

  List<TokenUsage> get usageHistory => _usageHistory;
  double get totalCost => _totalCost;
  int get totalTokens => _totalTokens;
  Map<String, double> get dailyCosts => _dailyCosts;
  Map<String, double> get modelCosts => _modelCosts;

  StatisticsProvider() {
    _loadStatistics();
  }

  Future<void> _loadStatistics() async {
    _usageHistory = await StorageService.loadTokenUsage();
    _calculateStatistics();
    notifyListeners();
  }

  void addUsage(TokenUsage usage) {
    _usageHistory.add(usage);
    _calculateStatistics();
    StorageService.saveTokenUsage(_usageHistory);
    notifyListeners();
  }

  void _calculateStatistics() {
    _totalCost = 0;
    _totalTokens = 0;
    _dailyCosts = {};
    _modelCosts = {};

    for (var usage in _usageHistory) {
      _totalCost += usage.cost;
      _totalTokens += usage.totalTokens;
      _dailyCosts[usage.date] = (_dailyCosts[usage.date] ?? 0) + usage.cost;
      _modelCosts[usage.model] = (_modelCosts[usage.model] ?? 0) + usage.cost;
    }
  }

  Future<void> clearStatistics() async {
    _usageHistory.clear();
    _calculateStatistics();
    await StorageService.saveTokenUsage([]);
    notifyListeners();
  }
}