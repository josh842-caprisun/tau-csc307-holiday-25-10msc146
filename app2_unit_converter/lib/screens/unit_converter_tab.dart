import 'package:flutter/material.dart';
import '../models/unit_math.dart';
import '../theme/nordic_theme.dart';

class UnitConverterTab extends StatefulWidget {
  const UnitConverterTab({super.key});

  @override
  State<UnitConverterTab> createState() => _UnitConverterTabState();
}

class _UnitConverterTabState extends State<UnitConverterTab> {
  final TextEditingController _controller = TextEditingController(text: '37');

  MeasureGroup _group = MeasureGroup.temperature;
  String _from = '°C';
  String _to = '°F';
  String? _error;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _changeGroup(MeasureGroup next) {
    final specs = UnitMath.groups[next]!;
    setState(() {
      _group = next;
      _from = specs[0].code;
      _to = specs[1].code;
      _error = null;
    });
  }

  void _onInputChanged(String raw) {
    final text = raw.trim();
    setState(() {
      if (text.isEmpty) {
        _error = 'Enter a numeric value.';
      } else if (double.tryParse(text) == null) {
        _error = 'Invalid number format.';
      } else {
        _error = null;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final specs = UnitMath.groups[_group]!;
    final parsed = double.tryParse(_controller.text.trim());
    final converted = parsed == null
        ? null
        : UnitMath.convert(group: _group, value: parsed, from: _from, to: _to);

    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 520),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Category switcher
              SegmentedButton<MeasureGroup>(
                showSelectedIcon: false,
                segments: const [
                  ButtonSegment(
                    value: MeasureGroup.temperature,
                    label: Text('Temperature'),
                  ),
                  ButtonSegment(
                    value: MeasureGroup.length,
                    label: Text('Length'),
                  ),
                  ButtonSegment(
                    value: MeasureGroup.weight,
                    label: Text('Weight'),
                  ),
                ],
                selected: {_group},
                onSelectionChanged: (s) => _changeGroup(s.first),
              ),
              const SizedBox(height: 16),

              // Input + chip unit picker card
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Input Value',
                        style: TextStyle(
                          fontSize: 12.5,
                          fontWeight: FontWeight.w600,
                          color: NordicColors.muted,
                        ),
                      ),
                      const SizedBox(height: 8),
                      TextField(
                        key: const Key('converter-value-field'),
                        controller: _controller,
                        keyboardType: const TextInputType.numberWithOptions(
                          decimal: true,
                          signed: true,
                        ),
                        onChanged: _onInputChanged,
                        style: const TextStyle(
                          fontFamily: 'RobotoMono',
                          fontSize: 20,
                          fontWeight: FontWeight.w700,
                        ),
                        decoration: InputDecoration(
                          hintText: '0.0',
                          errorText: _error,
                          suffixText: _from,
                        ),
                      ),
                      const SizedBox(height: 14),
                      const Text(
                        'From Unit',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: NordicColors.muted,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: specs
                            .map(
                              (u) => ChoiceChip(
                                label: Text('${u.name} (${u.code})'),
                                selected: _from == u.code,
                                onSelected: (_) =>
                                    setState(() => _from = u.code),
                              ),
                            )
                            .toList(),
                      ),
                      const SizedBox(height: 12),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text(
                            'Target Unit',
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                              color: NordicColors.muted,
                            ),
                          ),
                          TextButton.icon(
                            key: const Key('swap-units-button'),
                            onPressed: () => setState(() {
                              final t = _from;
                              _from = _to;
                              _to = t;
                            }),
                            icon: const Icon(Icons.swap_vert_rounded, size: 17),
                            label: const Text('Swap'),
                          ),
                        ],
                      ),
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: specs
                            .map(
                              (u) => ChoiceChip(
                                label: Text('${u.name} (${u.code})'),
                                selected: _to == u.code,
                                onSelected: (_) => setState(() => _to = u.code),
                              ),
                            )
                            .toList(),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),

              // Aubergine result banner
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: NordicColors.aubergine,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'LIVE OUTPUT',
                      style: TextStyle(
                        fontFamily: 'RobotoMono',
                        fontSize: 10.5,
                        letterSpacing: 1.0,
                        color: NordicColors.mintBright,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      converted == null
                          ? '--'
                          : '${UnitMath.format(converted)} $_to',
                      key: const Key('conversion-result-text'),
                      style: const TextStyle(
                        fontFamily: 'RobotoMono',
                        fontSize: 30,
                        fontWeight: FontWeight.w700,
                        color: NordicColors.aubergineText,
                      ),
                    ),
                    if (parsed != null) ...[
                      const SizedBox(height: 12),
                      Divider(
                        height: 1,
                        color: Colors.white.withValues(alpha: 0.12),
                      ),
                      const SizedBox(height: 10),
                      Wrap(
                        spacing: 14,
                        runSpacing: 6,
                        children: specs
                            .where((u) => u.code != _from && u.code != _to)
                            .map((u) {
                              final v = UnitMath.convert(
                                group: _group,
                                value: parsed,
                                from: _from,
                                to: u.code,
                              );
                              return Text(
                                '${UnitMath.format(v)} ${u.code}',
                                style: const TextStyle(
                                  fontFamily: 'RobotoMono',
                                  fontSize: 12,
                                  color: Color(0xFFC5BBD9),
                                ),
                              );
                            })
                            .toList(),
                      ),
                    ],
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
