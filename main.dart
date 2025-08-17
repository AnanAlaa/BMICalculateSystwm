import 'package:flutter/material.dart';

void main() {
  runApp(BMICalculatorApp());
}

class BMICalculatorApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark().copyWith(
        primaryColor: Colors.black,
        scaffoldBackgroundColor: const Color(0xFF0A0E21),
      ),
      home: InputPage(),
    );
  }
}

class InputPage extends StatefulWidget {
  @override
  _InputPageState createState() => _InputPageState();
}

class _InputPageState extends State<InputPage> {
  bool isMale = true;
  int height = 177;
  int weight = 70;
  int age = 20;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('BMI Calculator'),
        centerTitle: true,
        backgroundColor: Colors.black,
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(
            child: Row(
              children: [
                Expanded(
                  child: GenderCard(
                    icon: Icons.male,
                    label: 'Male',
                    selected: isMale,
                    onTap: () => setState(() => isMale = true),
                  ),
                ),
                Expanded(
                  child: GenderCard(
                    icon: Icons.female,
                    label: 'Female',
                    selected: !isMale,
                    onTap: () => setState(() => isMale = false),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: Card(
              color: const Color(0xFF1D1E33),
              margin: EdgeInsets.all(12),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text('Height', style: TextStyle(fontSize: 18, color: Colors.white70)),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.baseline,
                    textBaseline: TextBaseline.alphabetic,
                    children: [
                      Text(height.toString(), style: TextStyle(fontSize: 40, fontWeight: FontWeight.bold)),
                      Text(' cm'),
                    ],
                  ),
                  Slider(
                    value: height.toDouble(),
                    min: 120,
                    max: 220,
                    activeColor: Colors.pink,
                    onChanged: (val) => setState(() => height = val.round()),
                  ),
                ],
              ),
            ),
          ),
          Expanded(
            child: Row(
              children: [
                Expanded(
                  child: CounterCard(
                    label: 'Weight',
                    value: weight,
                    onIncrement: () => setState(() => weight++),
                    onDecrement: () => setState(() => weight--),
                  ),
                ),
                Expanded(
                  child: CounterCard(
                    label: 'Age',
                    value: age,
                    onIncrement: () => setState(() => age++),
                    onDecrement: () => setState(() => age--),
                  ),
                ),
              ],
            ),
          ),
          GestureDetector(
            onTap: () {
              double bmi = weight / ((height / 100) * (height / 100));
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => ResultPage(bmi: bmi),
                ),
              );
            },
            child: Container(
              color: Colors.pink,
              margin: EdgeInsets.only(top: 10),
              width: double.infinity,
              height: 60,
              child: Center(
                child: Text('Calculate', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class GenderCard extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool selected;
  final VoidCallback onTap;

  GenderCard({required this.icon, required this.label, required this.selected, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Card(
        color: selected ? Colors.pink : const Color(0xFF1D1E33),
        margin: EdgeInsets.all(12),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 60),
            SizedBox(height: 10),
            Text(label, style: TextStyle(fontSize: 18)),
          ],
        ),
      ),
    );
  }
}

class CounterCard extends StatelessWidget {
  final String label;
  final int value;
  final VoidCallback onIncrement;
  final VoidCallback onDecrement;

  CounterCard({required this.label, required this.value, required this.onIncrement, required this.onDecrement});

  @override
  Widget build(BuildContext context) {
    return Card(
      color: const Color(0xFF1D1E33),
      margin: EdgeInsets.all(12),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(label, style: TextStyle(fontSize: 18, color: Colors.white70)),
          Text(value.toString(), style: TextStyle(fontSize: 40, fontWeight: FontWeight.bold)),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              IconButton(
                onPressed: onDecrement,
                icon: Icon(Icons.remove_circle, color: Colors.white),
              ),
              IconButton(
                onPressed: onIncrement,
                icon: Icon(Icons.add_circle, color: Colors.white),
              ),
            ],
          )
        ],
      ),
    );
  }
}

class ResultPage extends StatelessWidget {
  final double bmi;

  ResultPage({required this.bmi});

  String get resultText {
    if (bmi < 18.5) return 'UNDERWEIGHT';
    else if (bmi < 24.9) return 'NORMAL';
    else if (bmi < 29.9) return 'OVERWEIGHT';
    else return 'OBESE';
  }

  String get interpretation {
    if (bmi < 18.5) return 'You are underweight. Try to eat more!';
    else if (bmi < 24.9) return 'You have a normal body weight. Good job!';
    else if (bmi < 29.9) return 'You are overweight. Try to exercise more!';
    else return 'You are obese. Consider consulting a doctor.';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('BMI Calculator'),
        backgroundColor: Colors.black,
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(
            child: Container(
              padding: EdgeInsets.all(16),
              alignment: Alignment.bottomLeft,
              child: Text('Your Result', style: TextStyle(fontSize: 40, fontWeight: FontWeight.bold)),
            ),
          ),
          Expanded(
            flex: 5,
            child: Card(
              color: const Color(0xFF1D1E33),
              margin: EdgeInsets.all(12),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Text(resultText, style: TextStyle(color: Colors.green, fontSize: 22, fontWeight: FontWeight.bold)),
                  Text(bmi.toStringAsFixed(1), style: TextStyle(fontSize: 80, fontWeight: FontWeight.bold)),
                  Text(interpretation, style: TextStyle(fontSize: 18), textAlign: TextAlign.center),
                ],
              ),
            ),
          ),
          GestureDetector(
            onTap: () => Navigator.pop(context),
            child: Container(
              color: Colors.pink,
              margin: EdgeInsets.only(top: 10),
              width: double.infinity,
              height: 60,
              child: Center(
                child: Text('Re-Calculate', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
              ),
            ),
          ),
        ],
      ),
    );
  }
}


