import 'package:flutter/material.dart';
import '../services/storage_service.dart';

class SettingsProvider extends ChangeNotifier {
  String _selectedProvider = 'openRouter';
  String _openRouterKey = '';
  String _vseGptKey = '';

  String get selectedProvider => _selectedProvider;
  String get openRouterKey => _openRouterKey;
  String get vseGptKey => _vseGptKey;
  String get currentApiKey => _selectedProvider == 'openRouter' ? _openRouterKey : _vseGptKey;

  SettingsProvider() {
    _loadSettings();
  }

  Future<void> _loadSettings() async {
    final settings = await StorageService.loadSettings();
    _selectedProvider = settings['provider'] ?? 'openRouter';
    _openRouterKey = settings['openRouterKey'] ?? '';
    _vseGptKey = settings['vseGptKey'] ?? '';
    notifyListeners();
  }

  Future<void> setProvider(String provider) async {
    _selectedProvider = provider;
    notifyListeners();
    await _saveSettings();
  }

  Future<void> setOpenRouterKey(String key) async {
    _openRouterKey = key;
    notifyListeners();
    await _saveSettings();
  }

  Future<void> setVseGptKey(String key) async {
    _vseGptKey = key;
    notifyListeners();
    await _saveSettings();
  }

  Future<void> _saveSettings() async {
    await StorageService.saveSettings({
      'provider': _selectedProvider,
      'openRouterKey': _openRouterKey,
      'vseGptKey': _vseGptKey,
    });
  }
}