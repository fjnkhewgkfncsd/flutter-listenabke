import 'package:flutter/material.dart';

void main() {
  runApp(
    MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(body: Home()),
    ),
  );
}

class ColorInfo {
  final String name;
  final Color color;

  ColorInfo(this.name, this.color);

  
}

final List<ColorInfo> colors = [
    ColorInfo('Red', Colors.red),
    ColorInfo('Blue', Colors.blue),
    ColorInfo('Green', Colors.green),
    ColorInfo('Pink', Colors.pink),
];

class CountController extends ChangeNotifier {
  final Map<String, int> counts = {};

  CountController() {
    for (final c in colors) {
      counts[c.name] = 0;
    }
  }

  void incrementCount(String colorName) {
    counts[colorName] = counts[colorName]! + 1;
    notifyListeners();
  }
}

CountController countController = CountController();

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _currentIndex == 0
          ? ColorTapsScreen()
          : StatisticsScreen(),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        items: [
          BottomNavigationBarItem(
            icon: Icon(Icons.tap_and_play),
            label: 'Taps',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.bar_chart),
            label: 'Statistics',
          ),
        ],
      ),
    );
  }
}

class ColorTapsScreen extends StatelessWidget {
  const ColorTapsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Color Taps')),
      body: ListenableBuilder(
        listenable: countController,
        builder: (context, child) {
          return Column(
            children: [
              for(final c in colors)
                ColorTap(
                  color: c,
                  tapCount: countController.counts[c.name]!,
                  onTap: () => countController.incrementCount(c.name),
                )
            ],
          );
        },
      ),
    );
  }
}

class ColorTap extends StatelessWidget {
  final ColorInfo color;
  final int tapCount;
  final VoidCallback onTap;

  const ColorTap({
    super.key,
    required this.color,
    required this.tapCount,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: color.color,
          borderRadius: BorderRadius.circular(10),
        ),
        width: double.infinity,
        height: 100,
        child: Center(
          child: Text(
            'Taps: $tapCount',
            style: TextStyle(fontSize: 24, color: Colors.white),
          ),
        ),
      ),
    );
  }
}

class StatisticsScreen extends StatelessWidget {

  const StatisticsScreen({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Statistics')),
      body: ListenableBuilder(
        listenable: countController,
        builder :(context, child) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                for(final c in colors)
                  Text(
                    '${c.name}: ${countController.counts[c.name]} taps',
                    style: TextStyle(fontSize: 24),
                  )
              ],
            ),
          );
        },
      ),
    );
  }
}
