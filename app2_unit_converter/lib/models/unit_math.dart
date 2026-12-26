enum MeasureGroup { temperature, length, weight }

class UnitSpec {
  const UnitSpec({required this.code, required this.name});

  final String code;
  final String name;
}

class UnitMath {
  static const Map<MeasureGroup, List<UnitSpec>> groups = {
    MeasureGroup.temperature: [
      UnitSpec(code: '°C', name: 'Celsius'),
      UnitSpec(code: '°F', name: 'Fahrenheit'),
      UnitSpec(code: 'K', name: 'Kelvin'),
    ],
    MeasureGroup.length: [
      UnitSpec(code: 'm', name: 'Meters'),
      UnitSpec(code: 'ft', name: 'Feet'),
      UnitSpec(code: 'cm', name: 'Centimeters'),
      UnitSpec(code: 'km', name: 'Kilometers'),
    ],
    MeasureGroup.weight: [
      UnitSpec(code: 'kg', name: 'Kilograms'),
      UnitSpec(code: 'lb', name: 'Pounds'),
      UnitSpec(code: 'g', name: 'Grams'),
    ],
  };

  static double convert({
    required MeasureGroup group,
    required double value,
    required String from,
    required String to,
  }) {
    if (from == to) return value;

    switch (group) {
      case MeasureGroup.temperature:
        final double c = switch (from) {
          '°F' => (value - 32) * 5 / 9,
          'K' => value - 273.15,
          _ => value,
        };
        return switch (to) {
          '°F' => (c * 9 / 5) + 32,
          'K' => c + 273.15,
          _ => c,
        };
      case MeasureGroup.length:
        const toMeters = {'m': 1.0, 'ft': 0.3048, 'cm': 0.01, 'km': 1000.0};
        return (value * (toMeters[from] ?? 1.0)) / (toMeters[to] ?? 1.0);
      case MeasureGroup.weight:
        const toKg = {'kg': 1.0, 'lb': 0.45359237, 'g': 0.001};
        return (value * (toKg[from] ?? 1.0)) / (toKg[to] ?? 1.0);
    }
  }

  static String format(double val) {
    if (val.abs() < 1e-9) return '0';
    return val.toStringAsFixed(4).replaceFirst(RegExp(r'\.?0+$'), '');
  }
}
