import 'package:flutter/material.dart';
import '../models/ledger_entry.dart';
import '../theme/nordic_theme.dart';
import '../widgets/budget_summary_card.dart';
import 'add_expense_screen.dart';

class BudgetHomeScreen extends StatefulWidget {
  const BudgetHomeScreen({super.key});

  @override
  State<BudgetHomeScreen> createState() => _BudgetHomeScreenState();
}

class _BudgetHomeScreenState extends State<BudgetHomeScreen> {
  final List<LedgerEntry> _entries = LedgerEntry.seedEntries();
  EntryKind? _kindFilter;
  SpendCategory? _catFilter;

  double get _totalIncome => _entries
      .where((e) => e.isIncome)
      .fold<double>(0, (s, e) => s + e.amount);

  double get _totalExpense => _entries
      .where((e) => !e.isIncome)
      .fold<double>(0, (s, e) => s + e.amount);

  List<LedgerEntry> get _visibleEntries => _entries.where((e) {
        if (_kindFilter != null && e.kind != _kindFilter) return false;
        if (_catFilter != null && e.category != _catFilter) return false;
        return true;
      }).toList();

  Future<void> _openAddScreen() async {
    final added = await Navigator.of(context).push<LedgerEntry>(
      MaterialPageRoute(builder: (_) => const AddExpenseScreen()),
    );
    if (added != null) {
      setState(() => _entries.insert(0, added));
    }
  }

  void _deleteEntry(LedgerEntry entry) {
    final idx = _entries.indexOf(entry);
    setState(() => _entries.remove(entry));

    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text('Deleted "${entry.title}"'),
          action: SnackBarAction(
            label: 'UNDO',
            textColor: const Color(0xFF3FD1A5),
            onPressed: () {
              setState(() {
                _entries.insert(idx.clamp(0, _entries.length), entry);
              });
            },
          ),
        ),
      );
  }

  @override
  Widget build(BuildContext context) {
    final visible = _visibleEntries;

    return Scaffold(
      appBar: AppBar(
        titleSpacing: 20,
        title: const Text(
          'Spend Flow',
          style: TextStyle(
            fontWeight: FontWeight.w700,
            fontSize: 19,
            letterSpacing: -0.3,
          ),
        ),
        actions: [
          if (_kindFilter != null || _catFilter != null)
            TextButton(
              onPressed: () => setState(() {
                _kindFilter = null;
                _catFilter = null;
              }),
              child: const Text('Clear'),
            ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        key: const Key('add-transaction-fab'),
        elevation: 0,
        focusElevation: 0,
        hoverElevation: 0,
        highlightElevation: 0,
        onPressed: _openAddScreen,
        backgroundColor: NordicColors.plum,
        foregroundColor: Colors.white,
        icon: const Icon(Icons.add_rounded),
        label: const Text(
          'Add Entry',
          style: TextStyle(fontWeight: FontWeight.w600),
        ),
      ),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 540),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 6, 20, 12),
                  child: BudgetSummaryCard(
                    entries: _entries,
                    income: _totalIncome,
                    expense: _totalExpense,
                  ),
                ),

                // Type filter pills
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Row(
                    children: [
                      _KindTab(
                        label: 'All',
                        active: _kindFilter == null,
                        onTap: () => setState(() => _kindFilter = null),
                      ),
                      const SizedBox(width: 8),
                      _KindTab(
                        label: 'Income',
                        active: _kindFilter == EntryKind.income,
                        onTap: () =>
                            setState(() => _kindFilter = EntryKind.income),
                      ),
                      const SizedBox(width: 8),
                      _KindTab(
                        label: 'Expense',
                        active: _kindFilter == EntryKind.expense,
                        onTap: () =>
                            setState(() => _kindFilter = EntryKind.expense),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 10),

                // Category filter chips
                SizedBox(
                  height: 38,
                  child: ListView(
                    scrollDirection: Axis.horizontal,
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(right: 8),
                        child: FilterChip(
                          label: const Text('All'),
                          selected: _catFilter == null,
                          onSelected: (_) => setState(() => _catFilter = null),
                        ),
                      ),
                      ...SpendCategory.values.map(
                        (cat) => Padding(
                          padding: const EdgeInsets.only(right: 8),
                          child: FilterChip(
                            label: Text(cat.label),
                            selected: _catFilter == cat,
                            onSelected: (_) => setState(
                              () => _catFilter = _catFilter == cat ? null : cat,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 10),

                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Recent Activity (${visible.length})',
                        style: const TextStyle(
                          fontSize: 14.5,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const Text(
                        'Swipe left to remove',
                        style: TextStyle(
                          fontFamily: 'RobotoMono',
                          fontSize: 10.5,
                          color: NordicColors.muted,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 8),

                Expanded(
                  child: visible.isEmpty
                      ? const Center(
                          child: Text(
                            'No matching transactions.',
                            style: TextStyle(color: NordicColors.muted),
                          ),
                        )
                      : ListView.builder(
                          padding: const EdgeInsets.fromLTRB(20, 2, 20, 88),
                          itemCount: visible.length,
                          itemBuilder: (context, i) {
                            final item = visible[i];
                            return Padding(
                              padding: const EdgeInsets.only(bottom: 10),
                              child: Dismissible(
                                key: ValueKey(item.id),
                                direction: DismissDirection.endToStart,
                                onDismissed: (_) => _deleteEntry(item),
                                background: Container(
                                  alignment: Alignment.centerRight,
                                  padding: const EdgeInsets.only(right: 20),
                                  decoration: BoxDecoration(
                                    color: NordicColors.crimson,
                                    borderRadius: BorderRadius.circular(18),
                                  ),
                                  child: const Icon(
                                    Icons.delete_outline_rounded,
                                    color: Colors.white,
                                  ),
                                ),
                                child: Card(
                                  child: ListTile(
                                    contentPadding: const EdgeInsets.symmetric(
                                      horizontal: 14,
                                      vertical: 5,
                                    ),
                                    leading: Container(
                                      width: 40,
                                      height: 40,
                                      decoration: BoxDecoration(
                                        color: item.category.color
                                            .withValues(alpha: 0.12),
                                        borderRadius: BorderRadius.circular(12),
                                      ),
                                      child: Icon(
                                        item.category.icon,
                                        size: 20,
                                        color: item.category.color,
                                      ),
                                    ),
                                    title: Text(
                                      item.title,
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: const TextStyle(
                                        fontWeight: FontWeight.w600,
                                        fontSize: 14,
                                      ),
                                    ),
                                    subtitle: Text(
                                      '${item.category.label} · ${LedgerEntry.formatDate(item.date)}',
                                      style: const TextStyle(
                                        fontFamily: 'RobotoMono',
                                        fontSize: 11,
                                        color: NordicColors.muted,
                                      ),
                                    ),
                                    trailing: Text(
                                      '${item.isIncome ? '+' : '-'}${LedgerEntry.formatNaira(item.amount)}',
                                      style: TextStyle(
                                        fontFamily: 'RobotoMono',
                                        fontSize: 13,
                                        fontWeight: FontWeight.w700,
                                        color: item.isIncome
                                            ? NordicColors.mint
                                            : NordicColors.ink,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            );
                          },
                        ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _KindTab extends StatelessWidget {
  const _KindTab({
    required this.label,
    required this.active,
    required this.onTap,
  });

  final String label;
  final bool active;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: InkWell(
        borderRadius: BorderRadius.circular(10),
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 9),
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: active ? NordicColors.aubergine : NordicColors.card,
            borderRadius: BorderRadius.circular(10),
            border: Border.all(
              color: active ? NordicColors.aubergine : NordicColors.border,
            ),
          ),
          child: Text(
            label,
            style: TextStyle(
              fontSize: 12.5,
              fontWeight: FontWeight.w600,
              color:
                  active ? NordicColors.aubergineText : NordicColors.muted,
            ),
          ),
        ),
      ),
    );
  }
}
