import 'package:material_ui/material_ui.dart';
import 'calculadora/calculadora_page.dart';

void main() {
  runApp(const Calculadora());
}

class Calculadora extends StatelessWidget{
  const Calculadora({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
       useMaterial3: true,
       colorSchemeSeed: Colors.pink
      ),
      home: const CalculadoraPage(),
    );
  }
}

