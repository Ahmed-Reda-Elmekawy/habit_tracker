import 'dart:convert';
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Weekly report: one row per habit, one column per day.
/// The week data is a placeholder. It is generated once with random values
/// and stored, because a real week of history does not exist yet.
class ReportsScreen extends StatefulWidget {
  const ReportsScreen({super.key});

  @override
  State<ReportsScreen> createState() => _ReportsScreenState();
}

class _ReportsScreenState extends State<ReportsScreen> {
  static const days = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
  Map<String, List<int>> weeklyData = {};
  List<String> habits = [];

  @override
  void initState() {
    super.initState();
    _loadWeeklyData();
  }

  Future<void> _loadWeeklyData() async {
    final prefs = await SharedPreferences.getInstance();
    final selected = prefs.getString('selectedHabitsMap');
    habits = selected == null
        ? []
        : (jsonDecode(selected) as Map<String, dynamic>).keys.toList();
    if (habits.isEmpty) {
      setState(() => weeklyData = {});
      return;
    }
    var stored = prefs.getString('weeklyData');
    if (stored == null) {
      final random = Random();
      final generated = {
        for (final h in habits) h: List.generate(7, (_) => random.nextBool() ? 1 : 0),
      };
      stored = jsonEncode(generated);
      await prefs.setString('weeklyData', stored);
    }
    final decoded = jsonDecode(stored) as Map<String, dynamic>;
    setState(() {
      weeklyData = decoded.map((k, v) => MapEntry(k, List<int>.from(v)));
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue.shade700,
        foregroundColor: Colors.white,
        title: const Text('Weekly Report'),
      ),
      body: weeklyData.isEmpty
          ? const Center(
              child: Text('No data available. Please configure habits first.',
                  style: TextStyle(fontSize: 16, color: Colors.grey)),
            )
          : SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: SingleChildScrollView(
                child: DataTable(columns: _columns(), rows: _rows()),
              ),
            ),
    );
  }

  List<DataColumn> _columns() {
    return [
      const DataColumn(
          label: Text('Habit', style: TextStyle(fontWeight: FontWeight.bold))),
      for (final d in days)
        DataColumn(
            label: Text(d, style: const TextStyle(fontWeight: FontWeight.bold))),
    ];
  }

  List<DataRow> _rows() {
    return habits.map((habit) {
      return DataRow(cells: [
        DataCell(Text(habit)),
        for (var i = 0; i < 7; i++)
          DataCell(
            weeklyData[habit]?[i] == 1
                ? const Icon(Icons.check_circle, color: Colors.green)
                : const Icon(Icons.cancel, color: Colors.red),
          ),
      ]);
    }).toList();
  }
}
