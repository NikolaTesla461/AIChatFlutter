import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/settings_provider.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  final _openRouterKeyController = TextEditingController();
  final _vseGptKeyController = TextEditingController();

  @override
  void initState() {
    super.initState();
    final settings = context.read<SettingsProvider>();
    _openRouterKeyController.text = settings.openRouterKey;
    _vseGptKeyController.text = settings.vseGptKey;
  }

  @override
  void dispose() {
    _openRouterKeyController.dispose();
    _vseGptKeyController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Настройки'),
      ),
      body: Consumer<SettingsProvider>(
        builder: (context, settings, child) {
          return SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Выбор провайдера',
                          style: Theme.of(context).textTheme.titleLarge,
                        ),
                        const SizedBox(height: 16),
                        RadioListTile<String>(
                          title: const Text('OpenRouter'),
                          subtitle: const Text('openrouter.ai'),
                          value: 'openRouter',
                          groupValue: settings.selectedProvider,
                          onChanged: (value) {
                            settings.setProvider(value!);
                          },
                        ),
                        RadioListTile<String>(
                          title: const Text('VSEGPT'),
                          subtitle: const Text('vsegpt.ru'),
                          value: 'vseGpt',
                          groupValue: settings.selectedProvider,
                          onChanged: (value) {
                            settings.setProvider(value!);
                          },
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'API Ключи',
                          style: Theme.of(context).textTheme.titleLarge,
                        ),
                        const SizedBox(height: 16),
                        TextField(
                          controller: _openRouterKeyController,
                          decoration: InputDecoration(
                            labelText: 'OpenRouter API Key',
                            hintText: 'Введите ключ OpenRouter',
                            border: const OutlineInputBorder(),
                            suffixIcon: IconButton(
                              icon: const Icon(Icons.save),
                              onPressed: () {
                                settings.setOpenRouterKey(
                                  _openRouterKeyController.text,
                                );
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                    content: Text('Ключ OpenRouter сохранен'),
                                  ),
                                );
                              },
                            ),
                          ),
                          obscureText: true,
                        ),
                        const SizedBox(height: 16),
                        TextField(
                          controller: _vseGptKeyController,
                          decoration: InputDecoration(
                            labelText: 'VSEGPT API Key',
                            hintText: 'Введите ключ VSEGPT',
                            border: const OutlineInputBorder(),
                            suffixIcon: IconButton(
                              icon: const Icon(Icons.save),
                              onPressed: () {
                                settings.setVseGptKey(
                                  _vseGptKeyController.text,
                                );
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                    content: Text('Ключ VSEGPT сохранен'),
                                  ),
                                );
                              },
                            ),
                          ),
                          obscureText: true,
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Информация',
                          style: Theme.of(context).textTheme.titleLarge,
                        ),
                        const SizedBox(height: 8),
                        const Text(
                          'Приложение поддерживает двух провайдеров AI:\n\n'
                          '• OpenRouter - международный сервис с доступом к различным моделям\n'
                          '• VSEGPT - российский сервис с поддержкой русскоязычных моделей\n\n'
                          'Для работы необходимо получить API ключ на сайте выбранного провайдера.',
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}