import 'package:flutter/material.dart';
import 'package:flutter_application_1/widgets/buttons.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Tello Calculadora',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        scaffoldBackgroundColor: Colors.blueGrey[50], // Cambia el color de fondo aquí
      ),
      home: const MyHomePage(title: 'CALCULADORA TIN'),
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
  final TextEditingController _ctrlDisplay = TextEditingController(text: ""); 
  double aux1 = 0;
  double aux2 = 0;
  String operacion = "";

  void setAux1(String sim) {
    if (_ctrlDisplay.text.isNotEmpty) {
      operacion = sim;
      aux1 = double.parse(_ctrlDisplay.text);
      _ctrlDisplay.text = "";
    }
  }

  void setAux2() {
    if (_ctrlDisplay.text.isNotEmpty) {
      aux2 = double.parse(_ctrlDisplay.text);
    }
  }

  void calcular() {
    double resultado = 0;
    if (operacion == "+") {
      resultado = aux1 + aux2;
    } else if (operacion == "-") {
      resultado = aux1 - aux2;
    } else if (operacion == "*") {
      resultado = aux1 * aux2;
    } else if (operacion == "/") {
      resultado = aux2 != 0 ? aux1 / aux2 : 0;
    }

    setState(() {
      if (resultado % 1 == 0) {
        _ctrlDisplay.text = resultado.toInt().toString();
      } else {
        _ctrlDisplay.text = resultado.toString();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: _ctrlDisplay,
              readOnly: true,
              textAlign: TextAlign.right,
              style: const TextStyle(fontSize: 40, fontWeight: FontWeight.bold),
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                contentPadding: EdgeInsets.all(20),
              ),
            ),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                BtnLight(numero: "7", onClick: (n) => _ctrlDisplay.text += n),
                BtnLight(numero: "8", onClick: (n) => _ctrlDisplay.text += n),
                BtnLight(numero: "9", onClick: (n) => _ctrlDisplay.text += n),
                ElevatedButton(onPressed: () => setAux1("/"), child: const Text("/")),
              ],
            ),
            const SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                BtnLight(numero: "4", onClick: (n) => _ctrlDisplay.text += n),
                BtnLight(numero: "5", onClick: (n) => _ctrlDisplay.text += n),
                BtnLight(numero: "6", onClick: (n) => _ctrlDisplay.text += n),
                ElevatedButton(onPressed: () => setAux1("*"), child: const Text("*")),
              ],
            ),
            const SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                BtnLight(numero: "1", onClick: (n) => _ctrlDisplay.text += n),
                BtnLight(numero: "2", onClick: (n) => _ctrlDisplay.text += n),
                BtnLight(numero: "3", onClick: (n) => _ctrlDisplay.text += n),
                ElevatedButton(onPressed: () => setAux1("-"), child: const Text("-")),
              ],
            ),
            const SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton(
                  style: ElevatedButton.styleFrom(backgroundColor: const Color.fromARGB(255, 138, 228, 111)),
                  onPressed: () => setState(() => _ctrlDisplay.clear()), 
                  child: const Text("C")
                ),
                BtnLight(numero: "0", onClick: (n) => _ctrlDisplay.text += n),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(backgroundColor: const Color.fromARGB(255, 129, 207, 218)),
                  onPressed: () {
                    setAux2();
                    calcular();
                  }, 
                  child: const Text("=")
                ),
                ElevatedButton(onPressed: () => setAux1("+"), child: const Text("+")),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
