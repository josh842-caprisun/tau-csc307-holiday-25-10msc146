import 'package:flutter/material.dart';
import '../models/ledger_entry.dart';
import '../theme/nordic_theme.dart';

class BudgetSummaryCard extends StatelessWidget {
  const BudgetSummaryCard({
    super.key,
    required this.entries,
    required this.income,
    required this.expense,
  });

  final List<LedgerEntry> entries;
  final double income;
  final double expense;

  @override
  Widget build(BuildContext context) {
    final balance = income - expense;

    // Expense breakdown per category
    final Map<SpendCategory, double> byCategory = {
      for (final c in SpendCategory.values) c: 0,
    };
    for (final e in entries.where((e) => !e.isIncome)) {
      byCategory[e.category] = (byCategory[e.category] ?? 0) + e.amount;
    }

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'NET BALANCE',
                  style: TextStyle(
                    fontFamily: 'RobotoMono',
                    fontSize: 11,
                    fontWeight: FontWeight.w500,
                    color: NordicColors.muted,
                  ),
                ),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 9, vertical: 3),
                  decoration: BoxDecoration(
                    color: NordicColors.tint,
                    borderRadius: BorderRadius.circular(99),
                  ),
                  child: Text(
                    '${entries.length} entries',
                    style: const TextStyle(
                      fontFamily: 'RobotoMono',
                      fontSize: 10.5,
                      fontWeight: FontWeight.w700,
                      color: NordicColors.plum,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 6),
            Text(
              LedgerEntry.formatNaira(balance),
              key: const Key('remaining-balance-text'),
              style: const TextStyle(
                fontFamily: 'RobotoMono',
                fontSize: 30,
                fontWeight: FontWeight.w700,
                color: NordicColors.ink,
              ),
            ),
            const SizedBox(height: 14),
            Row(
              children: [
                Expanded(
                  child: Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: NordicColors.mintSoft,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Income',
                          style: TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w600,
                            color: NordicColors.mint,
                          ),
                        ),
                        const SizedBox(height: 3),
                        Text(
                          LedgerEntry.formatNaira(income),
                          style: const TextStyle(
                            fontFamily: 'RobotoMono',
                            fontSize: 14,
                            fontWeight: FontWeight.w700,
                            color: NordicColors.ink,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: NordicColors.crimsonSoft,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Expenses',
                          style: TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w600,
                            color: NordicColors.crimson,
                          ),
                        ),
                        const SizedBox(height: 3),
                        Text(
                          LedgerEntry.formatNaira(expense),
                          style: const TextStyle(
                            fontFamily: 'RobotoMono',
                            fontSize: 14,
                            fontWeight: FontWeight.w700,
                            color: NordicColors.ink,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
            if (expense > 0) ...[
              const SizedBox(height: 14),
              ClipRRect(
                borderRadius: BorderRadius.circular(99),
                child: SizedBox(
                  height: 8,
                  child: Row(
                    children: SpendCategory.values
                        .where((c) => (byCategory[c] ?? 0) > 0)
                        .map(
                          (c) => Expanded(
                            flex: ((byCategory[c]! / expense) * 100)
                                .round()
                                .clamp(1, 100),
                            child: Container(color: c.color),
                          ),
                        )
                        .toList(),
                  ),
                ),
              ),
              const SizedBox(height: 8),
              Wrap(
                spacing: 12,
                runSpacing: 4,
                children: SpendCategory.values
                    .where((c) => (byCategory[c] ?? 0) > 0)
                    .map(
                      (c) => Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Container(
                            width: 8,
                            height: 8,
                            decoration: BoxDecoration(
                              color: c.color,
                              shape: BoxShape.circle,
                            ),
                          ),
                          const SizedBox(width: 5),
                          Text(
                            '${c.label} ${((byCategory[c]! / expense) * 100).round()}%',
                            style: const TextStyle(
                              fontFamily: 'RobotoMono',
                              fontSize: 10.5,
                              color: NordicColors.muted,
                            ),
                          ),
                        ],
                      ),
                    )
                    .toList(),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
