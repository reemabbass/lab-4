import 'package:material_ui/material_ui.dart';

void main() => runApp(const GradesApp());

class GradesApp extends StatelessWidget {
  const GradesApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'ציוני תלמידים',
      theme: ThemeData(scaffoldBackgroundColor: const Color(0xFFFFF7FE)),
      home: const Directionality(
        textDirection: TextDirection.rtl,
        child: GradesPage(),
      ),
    );
  }
}

class GradesPage extends StatefulWidget {
  const GradesPage({super.key});

  @override
  State<GradesPage> createState() => _GradesPageState();
}

class _GradesPageState extends State<GradesPage> {
  final grades = {
    'רים': 96,
    'סלים': 83,
    'יוסף': 55,
    'אבי': 56,
    'בן': 43,
    'עומר': 78,
  };

  void change(String name, int delta) {
    setState(() {
      grades[name] = (grades[name]! + delta).clamp(0, 100).toInt();
    });
  }

  @override
  Widget build(BuildContext context) {
    final average = grades.values.reduce((a, b) => a + b) / grades.length;
    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          children: [
            Text(
              'ממוצע: ${average.toStringAsFixed(1)}',
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(height: 12),
            for (final entry in grades.entries)
              studentRow(entry.key, entry.value),
          ],
        ),
      ),
    );
  }

  Widget studentRow(String name, int grade) {
    final passed = grade > 55;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Icon(
            passed ? Icons.check_circle : Icons.cancel,
            color: passed ? Colors.green : Colors.red,
            semanticLabel: passed ? 'עבר' : 'נכשל',
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(name, style: const TextStyle(fontSize: 18)),
                Text(
                  'ציון: $grade',
                  style: TextStyle(color: Colors.grey.shade700),
                ),
              ],
            ),
          ),
          IconButton(
            tooltip: 'הורדת נקודה ל$name',
            onPressed: grade > 0 ? () => change(name, -1) : null,
            icon: const Icon(Icons.remove),
          ),
          IconButton(
            tooltip: 'הוספת נקודה ל$name',
            onPressed: grade < 100 ? () => change(name, 1) : null,
            icon: const Icon(Icons.add),
          ),
        ],
      ),
    );
  }
}
