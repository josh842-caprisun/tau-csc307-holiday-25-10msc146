import 'package:flutter/material.dart';
import '../theme/nordic_theme.dart';

enum EntryKind { income, expense }

enum SpendCategory {
  food('Food', Icons.lunch_dining_outlined, NordicColors.plum),
  transport('Transport', Icons.commute_outlined, NordicColors.sky),
  data('Data', Icons.cell_tower_rounded, NordicColors.amber),
  other('Other', Icons.category_outlined, NordicColors.mint);

  const SpendCategory(this.label, this.icon, this.color);

  final String label;
  final IconData icon;
  final Color color;
}

class LedgerEntry {
  const LedgerEntry({
    required this.id,
    required this.title,
    required this.amount,
    required this.kind,
    required this.category,
    required this.date,
  });

  final String id;
  final String title;
  final double amount;
  final EntryKind kind;
  final SpendCategory category;
  final DateTime date;

  bool get isIncome => kind == EntryKind.income;

  static String formatNaira(double value) {
    final neg = value < 0;
    final whole = value.abs().round().toString();
    final out = StringBuffer();
    for (int i = 0; i < whole.length; i++) {
      final fromEnd = whole.length - i;
      out.write(whole[i]);
      if (fromEnd > 1 && fromEnd % 3 == 1) {
        out.write(',');
      }
    }
    return '${neg ? '-' : ''}NGN ${out.toString()}';
  }

  static String formatDate(DateTime date) {
    const months = [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec',
    ];
    return '${months[date.month - 1]} ${date.day.toString().padLeft(2, '0')}, ${date.year}';
  }

  static List<LedgerEntry> seedEntries() {
    final now = DateTime.now();
    return [
      LedgerEntry(
        id: 'e1',
        title: 'Monthly Stipend',
        amount: 55000,
        kind: EntryKind.income,
        category: SpendCategory.other,
        date: now.subtract(const Duration(days: 5)),
      ),
      LedgerEntry(
        id: 'e2',
        title: 'Groceries & Fruit Pack',
        amount: 8400,
        kind: EntryKind.expense,
        category: SpendCategory.food,
        date: now.subtract(const Duration(days: 4)),
      ),
      LedgerEntry(
        id: 'e3',
        title: 'Campus Bus Pass',
        amount: 5200,
        kind: EntryKind.expense,
        category: SpendCategory.transport,
        date: now.subtract(const Duration(days: 2)),
      ),
      LedgerEntry(
        id: 'e4',
        title: '40GB Data Bundle',
        amount: 7500,
        kind: EntryKind.expense,
        category: SpendCategory.data,
        date: now.subtract(const Duration(days: 1)),
      ),
      LedgerEntry(
        id: 'e5',
        title: 'Tutoring Session Fee',
        amount: 12000,
        kind: EntryKind.income,
        category: SpendCategory.other,
        date: now,
      ),
    ];
  }
}
