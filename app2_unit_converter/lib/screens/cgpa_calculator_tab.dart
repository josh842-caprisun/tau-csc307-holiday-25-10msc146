import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../models/course_record.dart';
import '../theme/nordic_theme.dart';

class CgpaCalculatorTab extends StatefulWidget {
  const CgpaCalculatorTab({super.key});

  @override
  State<CgpaCalculatorTab> createState() => _CgpaCalculatorTabState();
}

class _CgpaCalculatorTabState extends State<CgpaCalculatorTab> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _codeController = TextEditingController();
  final TextEditingController _unitsController = TextEditingController();
  String _grade = 'A';

  final List<CourseRecord> _courses = [
    const CourseRecord(id: '1', code: 'CSC 307', units: 3, grade: 'A'),
    const CourseRecord(id: '2', code: 'CSC 303', units: 3, grade: 'B'),
    const CourseRecord(id: '3', code: 'CSC 305', units: 3, grade: 'A'),
  ];

  @override
  void dispose() {
    _codeController.dispose();
    _unitsController.dispose();
    super.dispose();
  }

  void _addCourse() {
    if (!(_formKey.currentState?.validate() ?? false)) return;

    setState(() {
      _courses.insert(
        0,
        CourseRecord(
          id: DateTime.now().microsecondsSinceEpoch.toString(),
          code: _codeController.text.trim().toUpperCase(),
          units: int.parse(_unitsController.text.trim()),
          grade: _grade,
        ),
      );
      _codeController.clear();
      _unitsController.clear();
      _grade = 'A';
    });
  }

  @override
  Widget build(BuildContext context) {
    final gpa = CourseRecord.computeGpa(_courses);
    final units = CourseRecord.totalUnits(_courses);
    final standing = CourseRecord.standingLabel(gpa);

    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 520),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Radial GPA gauge summary card
              Container(
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: NordicColors.aubergine,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  children: [
                    SizedBox(
                      width: 88,
                      height: 88,
                      child: CustomPaint(
                        painter: _GpaRingPainter(progress: (gpa / 5.0).clamp(0, 1)),
                        child: Center(
                          child: Text(
                            gpa.toStringAsFixed(2),
                            key: const Key('gpa-readout-text'),
                            style: const TextStyle(
                              fontFamily: 'RobotoMono',
                              fontSize: 20,
                              fontWeight: FontWeight.w700,
                              color: NordicColors.aubergineText,
                            ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 18),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
                              color: NordicColors.mint.withValues(alpha: 0.25),
                              borderRadius: BorderRadius.circular(99),
                            ),
                            child: Text(
                              standing,
                              style: const TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.w600,
                                color: NordicColors.mintBright,
                              ),
                            ),
                          ),
                          const SizedBox(height: 8),
                          const Text(
                            '5.0 Scale Cumulative GPA',
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                              color: NordicColors.aubergineText,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            '${_courses.length} courses · $units total units',
                            style: const TextStyle(
                              fontFamily: 'RobotoMono',
                              fontSize: 11.5,
                              color: Color(0xFFB5AACB),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),

              // Course form with tappable grade pills
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(
                              flex: 3,
                              child: TextFormField(
                                key: const Key('course-code-field'),
                                controller: _codeController,
                                textCapitalization:
                                    TextCapitalization.characters,
                                decoration: const InputDecoration(
                                  labelText: 'Course Code',
                                  hintText: 'CSC 309',
                                ),
                                validator: (v) =>
                                    (v == null || v.trim().isEmpty)
                                        ? 'Enter code'
                                        : null,
                              ),
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              flex: 2,
                              child: TextFormField(
                                key: const Key('course-units-field'),
                                controller: _unitsController,
                                keyboardType: TextInputType.number,
                                decoration: const InputDecoration(
                                  labelText: 'Units',
                                  hintText: '3',
                                ),
                                validator: (v) {
                                  final n = int.tryParse((v ?? '').trim());
                                  if (n == null || n <= 0 || n > 6) {
                                    return '1-6 only';
                                  }
                                  return null;
                                },
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        const Text(
                          'Select Grade',
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: NordicColors.muted,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Row(
                          children: CourseRecord.pointsMap.keys.map((g) {
                            final active = _grade == g;
                            return Expanded(
                              child: Padding(
                                padding: const EdgeInsets.only(right: 6),
                                child: InkWell(
                                  borderRadius: BorderRadius.circular(10),
                                  onTap: () => setState(() => _grade = g),
                                  child: Container(
                                    padding: const EdgeInsets.symmetric(
                                      vertical: 9,
                                    ),
                                    alignment: Alignment.center,
                                    decoration: BoxDecoration(
                                      color: active
                                          ? NordicColors.plum
                                          : NordicColors.tint,
                                      borderRadius: BorderRadius.circular(10),
                                    ),
                                    child: Text(
                                      g,
                                      style: TextStyle(
                                        fontFamily: 'RobotoMono',
                                        fontWeight: FontWeight.w700,
                                        color: active
                                            ? Colors.white
                                            : NordicColors.ink,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            );
                          }).toList(),
                        ),
                        const SizedBox(height: 14),
                        FilledButton.icon(
                          key: const Key('add-course-button'),
                          onPressed: _addCourse,
                          style: FilledButton.styleFrom(
                            padding: const EdgeInsets.symmetric(vertical: 14),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          icon: const Icon(Icons.add_rounded, size: 18),
                          label: const Text(
                            'Add Course',
                            style: TextStyle(fontWeight: FontWeight.w600),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 16),

              const Text(
                'Course List',
                style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700),
              ),
              const SizedBox(height: 8),
              if (_courses.isEmpty)
                const Card(
                  child: Padding(
                    padding: EdgeInsets.all(22),
                    child: Text(
                      'No courses yet. Add your first course above.',
                      textAlign: TextAlign.center,
                      style: TextStyle(color: NordicColors.muted),
                    ),
                  ),
                )
              else
                for (int i = 0; i < _courses.length; i++) ...[
                  Card(
                    child: ListTile(
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 2,
                      ),
                      leading: CircleAvatar(
                        backgroundColor: NordicColors.tint,
                        child: Text(
                          _courses[i].grade,
                          style: const TextStyle(
                            fontFamily: 'RobotoMono',
                            fontWeight: FontWeight.w700,
                            color: NordicColors.plum,
                          ),
                        ),
                      ),
                      title: Text(
                        _courses[i].code,
                        style: const TextStyle(fontWeight: FontWeight.w700),
                      ),
                      subtitle: Text(
                        '${_courses[i].units} units · ${_courses[i].weightedPoints} pts',
                        style: const TextStyle(
                          fontFamily: 'RobotoMono',
                          fontSize: 11.5,
                          color: NordicColors.muted,
                        ),
                      ),
                      trailing: IconButton(
                        tooltip: 'Remove course',
                        onPressed: () => setState(
                          () => _courses.removeWhere(
                            (c) => c.id == _courses[i].id,
                          ),
                        ),
                        icon: const Icon(
                          Icons.delete_outline_rounded,
                          color: NordicColors.crimson,
                        ),
                      ),
                    ),
                  ),
                  if (i < _courses.length - 1) const SizedBox(height: 8),
                ],
            ],
          ),
        ),
      ),
    );
  }
}

class _GpaRingPainter extends CustomPainter {
  const _GpaRingPainter({required this.progress});

  final double progress;

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = (size.shortestSide / 2) - 6;

    final track = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 7
      ..color = Colors.white.withValues(alpha: 0.14);

    final arc = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 7
      ..strokeCap = StrokeCap.round
      ..color = NordicColors.mintBright;

    canvas.drawCircle(center, radius, track);
    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      -math.pi / 2,
      2 * math.pi * progress,
      false,
      arc,
    );
  }

  @override
  bool shouldRepaint(covariant _GpaRingPainter old) => old.progress != progress;
}
