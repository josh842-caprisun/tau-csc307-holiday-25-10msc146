class CourseRecord {
  const CourseRecord({
    required this.id,
    required this.code,
    required this.units,
    required this.grade,
  });

  final String id;
  final String code;
  final int units;
  final String grade;

  static const Map<String, int> pointsMap = {
    'A': 5,
    'B': 4,
    'C': 3,
    'D': 2,
    'E': 1,
    'F': 0,
  };

  int get gradePoint => pointsMap[grade] ?? 0;

  int get weightedPoints => units * gradePoint;

  static double computeGpa(List<CourseRecord> items) {
    if (items.isEmpty) return 0.0;
    final totalUnits = items.fold<int>(0, (sum, c) => sum + c.units);
    if (totalUnits == 0) return 0.0;
    final totalPoints = items.fold<int>(0, (sum, c) => sum + c.weightedPoints);
    return totalPoints / totalUnits;
  }

  static int totalUnits(List<CourseRecord> items) =>
      items.fold<int>(0, (sum, c) => sum + c.units);

  static String standingLabel(double gpa) {
    if (gpa >= 4.50) return 'First Class';
    if (gpa >= 3.50) return 'Second Class Upper';
    if (gpa >= 2.40) return 'Second Class Lower';
    if (gpa >= 1.50) return 'Third Class';
    if (gpa > 0) return 'Pass Standing';
    return 'Add Courses';
  }
}
