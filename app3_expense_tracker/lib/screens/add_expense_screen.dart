import 'package:flutter/material.dart';
import '../models/ledger_entry.dart';
import '../theme/nordic_theme.dart';

class AddExpenseScreen extends StatefulWidget {
  const AddExpenseScreen({super.key});

  @override
  State<AddExpenseScreen> createState() => _AddExpenseScreenState();
}

class _AddExpenseScreenState extends State<AddExpenseScreen> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _amountController = TextEditingController();

  EntryKind _kind = EntryKind.expense;
  SpendCategory _category = SpendCategory.food;
  DateTime _date = DateTime.now();

  @override
  void dispose() {
    _titleController.dispose();
    _amountController.dispose();
    super.dispose();
  }

  Future<void> _selectDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _date,
      firstDate: DateTime(2024),
      lastDate: DateTime(2030),
    );
    if (picked != null) {
      setState(() => _date = picked);
    }
  }

  void _submit() {
    if (!(_formKey.currentState?.validate() ?? false)) return;

    Navigator.of(context).pop(
      LedgerEntry(
        id: DateTime.now().microsecondsSinceEpoch.toString(),
        title: _titleController.text.trim(),
        amount: double.parse(_amountController.text.trim()),
        kind: _kind,
        category: _category,
        date: _date,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'New Entry',
          style: TextStyle(fontWeight: FontWeight.w700, fontSize: 19),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 10, 20, 28),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 520),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    SegmentedButton<EntryKind>(
                      showSelectedIcon: false,
                      segments: const [
                        ButtonSegment(
                          value: EntryKind.expense,
                          label: Text('Expense'),
                          icon: Icon(Icons.arrow_upward_rounded, size: 17),
                        ),
                        ButtonSegment(
                          value: EntryKind.income,
                          label: Text('Income'),
                          icon: Icon(Icons.arrow_downward_rounded, size: 17),
                        ),
                      ],
                      selected: {_kind},
                      onSelectionChanged: (s) => setState(() => _kind = s.first),
                    ),
                    const SizedBox(height: 16),

                    Card(
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            TextFormField(
                              key: const Key('tx-title-field'),
                              controller: _titleController,
                              decoration: const InputDecoration(
                                labelText: 'Description',
                                hintText: 'e.g. Campus Shuttle',
                              ),
                              validator: (v) =>
                                  (v == null || v.trim().length < 2)
                                      ? 'Enter a valid description.'
                                      : null,
                            ),
                            const SizedBox(height: 14),
                            TextFormField(
                              key: const Key('tx-amount-field'),
                              controller: _amountController,
                              keyboardType:
                                  const TextInputType.numberWithOptions(
                                decimal: true,
                              ),
                              style: const TextStyle(
                                fontFamily: 'RobotoMono',
                                fontWeight: FontWeight.w700,
                              ),
                              decoration: const InputDecoration(
                                labelText: 'Amount (NGN)',
                                hintText: '3500',
                                prefixText: 'NGN ',
                              ),
                              validator: (v) {
                                final n = double.tryParse((v ?? '').trim());
                                if (n == null || n <= 0) {
                                  return 'Enter an amount above 0.';
                                }
                                return null;
                              },
                            ),
                            const SizedBox(height: 16),
                            const Text(
                              'Category',
                              style: TextStyle(
                                fontSize: 12.5,
                                fontWeight: FontWeight.w600,
                                color: NordicColors.muted,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Wrap(
                              spacing: 8,
                              runSpacing: 8,
                              children: SpendCategory.values
                                  .map(
                                    (c) => ChoiceChip(
                                      avatar: Icon(c.icon, size: 16),
                                      label: Text(c.label),
                                      selected: _category == c,
                                      onSelected: (_) =>
                                          setState(() => _category = c),
                                    ),
                                  )
                                  .toList(),
                            ),
                            const SizedBox(height: 16),
                            ListTile(
                              key: const Key('tx-date-tile'),
                              contentPadding: const EdgeInsets.symmetric(
                                horizontal: 12,
                                vertical: 2,
                              ),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                                side: const BorderSide(
                                  color: NordicColors.border,
                                ),
                              ),
                              leading: const Icon(
                                Icons.event_outlined,
                                color: NordicColors.plum,
                              ),
                              title: const Text(
                                'Date',
                                style: TextStyle(
                                  fontSize: 11.5,
                                  color: NordicColors.muted,
                                ),
                              ),
                              subtitle: Text(
                                LedgerEntry.formatDate(_date),
                                style: const TextStyle(
                                  fontFamily: 'RobotoMono',
                                  fontWeight: FontWeight.w700,
                                  color: NordicColors.ink,
                                ),
                              ),
                              trailing: const Text(
                                'Pick',
                                style: TextStyle(
                                  fontWeight: FontWeight.w600,
                                  color: NordicColors.plum,
                                ),
                              ),
                              onTap: _selectDate,
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 18),

                    FilledButton.icon(
                      key: const Key('tx-save-button'),
                      onPressed: _submit,
                      style: FilledButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 15),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                      ),
                      icon: const Icon(Icons.check_rounded, size: 18),
                      label: const Text(
                        'Save Entry',
                        style: TextStyle(fontWeight: FontWeight.w600),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
