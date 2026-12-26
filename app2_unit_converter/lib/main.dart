import 'package:flutter/material.dart';
import 'screens/cgpa_calculator_tab.dart';
import 'screens/unit_converter_tab.dart';
import 'theme/nordic_theme.dart';

void main() {
  runApp(const UtilityToolkitApp());
}

class UtilityToolkitApp extends StatelessWidget {
  const UtilityToolkitApp({super.key, this.initialTabIndex = 0});

  final int initialTabIndex;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Metric & GPA Studio',
      debugShowCheckedModeBanner: false,
      theme: NordicTheme.light(),
      home: DefaultTabController(
        length: 2,
        initialIndex: initialTabIndex,
        child: Scaffold(
          appBar: AppBar(
            titleSpacing: 20,
            title: const Text(
              'Metric & GPA Studio',
              style: TextStyle(
                fontWeight: FontWeight.w700,
                fontSize: 19,
                letterSpacing: -0.3,
              ),
            ),
            bottom: PreferredSize(
              preferredSize: const Size.fromHeight(54),
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 0, 20, 8),
                child: Container(
                  height: 44,
                  padding: const EdgeInsets.all(4),
                  decoration: BoxDecoration(
                    color: NordicColors.tint,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: TabBar(
                    dividerColor: Colors.transparent,
                    indicatorSize: TabBarIndicatorSize.tab,
                    indicator: BoxDecoration(
                      color: NordicColors.card,
                      borderRadius: BorderRadius.circular(9),
                    ),
                    labelColor: NordicColors.plum,
                    unselectedLabelColor: NordicColors.muted,
                    labelStyle: const TextStyle(
                      fontFamily: 'Sora',
                      fontWeight: FontWeight.w600,
                      fontSize: 13,
                    ),
                    tabs: const [
                      Tab(text: 'Unit Converter'),
                      Tab(text: 'CGPA Calculator'),
                    ],
                  ),
                ),
              ),
            ),
          ),
          body: const SafeArea(
            child: TabBarView(
              children: [
                UnitConverterTab(),
                CgpaCalculatorTab(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
