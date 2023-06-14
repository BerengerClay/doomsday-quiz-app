import 'package:flutter/material.dart';
import 'dart:math';
import 'package:intl/intl.dart';


int score = 0;
DateTime startDate = DateTime(1900, 1, 1);
DateTime endDate = DateTime(2100, 12, 31);

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Doomsday Quiz',
      theme: ThemeData(
        colorScheme: const ColorScheme.dark(),
        useMaterial3: true,
      ),
      home: const MyHomePage(title: 'Doomsday Quiz Home Page'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  int? inputDay;
  int? trueDay;
  DateTime randomDate = generateRandomDate();

  Future<void> setInputDay(x) async {
    inputDay = x;
    trueDay = randomDate.weekday;
    if (x == trueDay) {
      score += 1;
    } else {
      score = 0;
    }
    setState(() {});
    await Future.delayed(const Duration(milliseconds: 200));
    inputDay = null;
    randomDate = generateRandomDate();
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            ChoseYears(),
            Text(
              'Score : ${score}',
              style: TextStyle(
                fontSize: 30, // Taille du texte en pixels
              ),
            ),
            Container(
              margin: EdgeInsets.all(50),
              // Marge de 10 pixels autour du conteneur
              child: Text(
                DateFormat('dd/MM/yyyy').format(randomDate),
                style: Theme.of(context).textTheme.headlineMedium,
              ),
            ),
            DayButton(
                text: 'lundi',
                color: inputDay == null || inputDay != 1
                    ? Colors.blue
                    : (inputDay == trueDay ? Colors.green : Colors.red),
                onPressed: () => setInputDay(1)),
            DayButton(
                text: 'mardi',
                color: inputDay == null || inputDay != 2
                    ? Colors.blue
                    : (inputDay == trueDay ? Colors.green : Colors.red),
                onPressed: () => setInputDay(2)),
            DayButton(
                text: 'mercredi',
                color: inputDay == null || inputDay != 3
                    ? Colors.blue
                    : (inputDay == trueDay ? Colors.green : Colors.red),
                onPressed: () => setInputDay(3)),
            DayButton(
                text: 'jeudi',
                color: inputDay == null || inputDay != 4
                    ? Colors.blue
                    : (inputDay == trueDay ? Colors.green : Colors.red),
                onPressed: () => setInputDay(4)),
            DayButton(
                text: 'vendredi',
                color: inputDay == null || inputDay != 5
                    ? Colors.blue
                    : (inputDay == trueDay ? Colors.green : Colors.red),
                onPressed: () => setInputDay(5)),
            DayButton(
                text: 'samedi',
                color: inputDay == null || inputDay != 6
                    ? Colors.blue
                    : (inputDay == trueDay ? Colors.green : Colors.red),
                onPressed: () => setInputDay(6)),
            DayButton(
                text: 'dimanche',
                color: inputDay == null || inputDay != 7
                    ? Colors.blue
                    : (inputDay == trueDay ? Colors.green : Colors.red),
                onPressed: () => setInputDay(7)),
          ],
        ),
      ), // This trailing comma makes auto-formatting nicer for build methods.
    );
  }
}

class DayButton extends StatefulWidget {
  const DayButton({
    Key? key,
    required this.text,
    required this.color,
    required this.onPressed,
  }) : super(key: key);

  final String text;
  final Color color;
  final VoidCallback onPressed;

  @override
  DayButtonState createState() => DayButtonState();
}

class DayButtonState extends State<DayButton> {
  @override
  Widget build(BuildContext context) {
    return TextButton(
      onPressed: widget.onPressed,
      style: ButtonStyle(
        foregroundColor: MaterialStateProperty.all<Color>(Colors.white),
        backgroundColor: MaterialStateProperty.all<Color>(widget.color),
        padding: MaterialStateProperty.all<EdgeInsetsGeometry>(
          const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        ),
        shape: MaterialStateProperty.all<RoundedRectangleBorder>(
          RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
        ),
      ),
      child: Text(widget.text),
    );
  }
}

DateTime generateRandomDate() {
  final random = Random();

  final minYear = startDate.year;
  final maxYear = endDate.year;
  final randomYear = minYear + random.nextInt(maxYear - minYear + 1);

  const minMonth = 1;
  const maxMonth = 12;
  final randomMonth = minMonth + random.nextInt(maxMonth - minMonth + 1);

  final daysInMonth = DateTime(randomYear, randomMonth + 1, 0).day;
  const minDay = 1;
  final maxDay = daysInMonth;
  final randomDay = minDay + random.nextInt(maxDay - minDay + 1);

  final randomDate = DateTime(randomYear, randomMonth, randomDay);

  return randomDate;
}

class ChoseYears extends StatelessWidget {
  ChoseYears({Key? key}) : super(key: key);

  TextEditingController controllerStart = TextEditingController(text: DateFormat('yyyy').format(startDate),);
  TextEditingController controllerEnd = TextEditingController(text: DateFormat('yyyy').format(endDate),);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(bottom: 50, left: 30, right: 30),
      child: Row(
        children: [
          Expanded(
            child: TextField(
              controller: controllerStart,
              decoration: const InputDecoration(
                labelText: 'Année de début',
                hintText: 'Entrez l\'année de début',
              ),
              onChanged: (value) {
                startDate = DateTime(
                    int.tryParse(value) ?? 0, startDate.month, startDate.day);
                print(startDate);
              },
            ),
          ),
          const SizedBox(width: 16),
          // Ajoute une marge horizontale entre les champs de texte
          Expanded(
            child: TextField(
              controller: controllerEnd,
              decoration: const InputDecoration(
                  labelText: 'Année de fin',
                  hintText: 'Entrez l\'année de fin',),
              onChanged: (value) {
                endDate = DateTime(
                    int.tryParse(value) ?? 0, endDate.month, endDate.day);
                print(endDate);
              },
            ),
          ),
        ],
      ),
    );
  }
}
