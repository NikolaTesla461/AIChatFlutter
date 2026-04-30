import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:fl_chart/fl_chart.dart';
import '../providers/statistics_provider.dart';

class ExpensesChartScreen extends StatelessWidget {
  const ExpensesChartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Expenses Chart'),
      ),
      body: Consumer<StatisticsProvider>(
        builder: (context, statistics, child) {
          if (statistics.dailyCosts.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.bar_chart,
                      size: 64, color: Theme.of(context).colorScheme.outline),
                  const SizedBox(height: 16),
                  Text('No data yet',
                      style: Theme.of(context).textTheme.headlineSmall),
                  const SizedBox(height: 8),
                  Text('Start chatting to see expenses',
                      style: Theme.of(context).textTheme.bodyLarge),
                ],
              ),
            );
          }

          final sortedEntries = statistics.dailyCosts.entries.toList()
            ..sort((a, b) => a.key.compareTo(b.key));

          final last7Days = sortedEntries.length > 7
              ? sortedEntries.sublist(sortedEntries.length - 7)
              : sortedEntries;

          final maxValue = last7Days.isEmpty
              ? 1.0
              : last7Days.map((e) => e.value).reduce((a, b) => a > b ? a : b) *
                  1.2;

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
                        Text('Daily Expenses (Last 7 days)',
                            style: Theme.of(context).textTheme.titleLarge),
                        const SizedBox(height: 24),
                        SizedBox(
                          height: 300,
                          child: BarChart(
                            BarChartData(
                              alignment: BarChartAlignment.spaceAround,
                              maxY: maxValue,
                              barGroups: last7Days.asMap().entries.map((entry) {
                                return BarChartGroupData(
                                  x: entry.key,
                                  barRods: [
                                    BarChartRodData(
                                      toY: entry.value.value,
                                      color:
                                          Theme.of(context).colorScheme.primary,
                                      width: 32,
                                      borderRadius: const BorderRadius.only(
                                        topLeft: Radius.circular(6),
                                        topRight: Radius.circular(6),
                                      ),
                                    ),
                                  ],
                                );
                              }).toList(),
                              titlesData: FlTitlesData(
                                show: true,
                                bottomTitles: AxisTitles(
                                  sideTitles: SideTitles(
                                    showTitles: true,
                                    getTitlesWidget: (value, meta) {
                                      if (value.toInt() >= 0 &&
                                          value.toInt() < last7Days.length) {
                                        final dateStr =
                                            last7Days[value.toInt()].key;
                                        final date = DateTime.tryParse(dateStr);
                                        if (date != null) {
                                          return Text(
                                            '${date.day}/${date.month}',
                                            style:
                                                const TextStyle(fontSize: 12),
                                          );
                                        }
                                      }
                                      return const Text('');
                                    },
                                  ),
                                ),
                                leftTitles: AxisTitles(
                                  sideTitles: SideTitles(
                                    showTitles: true,
                                    getTitlesWidget: (value, meta) {
                                      return Text(
                                        '\$${value.toStringAsFixed(3)}',
                                        style: const TextStyle(fontSize: 10),
                                      );
                                    },
                                  ),
                                ),
                              ),
                              borderData: FlBorderData(show: false),
                              gridData: FlGridData(
                                show: true,
                                drawVerticalLine: false,
                              ),
                            ),
                          ),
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
                        Text('Details',
                            style: Theme.of(context).textTheme.titleLarge),
                        const SizedBox(height: 8),
                        ...last7Days.reversed.map((entry) {
                          return ListTile(
                            dense: true,
                            leading: const Icon(Icons.calendar_today, size: 20),
                            title: Text(entry.key),
                            trailing: Text(
                              '\$${entry.value.toStringAsFixed(4)}',
                              style: Theme.of(context).textTheme.titleMedium,
                            ),
                          );
                        }),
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
