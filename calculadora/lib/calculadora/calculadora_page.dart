import 'package:material_ui/material_ui.dart';

class CalculadoraPage extends StatelessWidget{
  const CalculadoraPage ({super.key});
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
       body: Container(
        width: double.infinity,
        height: double.infinity,
        color: const Color(0xFFF8BBD0),
        child: Column(
          children: [
            //Pantalla
            Container(
              width: double.infinity,
              height: 200,
              padding: const EdgeInsets.all(16),
              color: const Color(0xFFFCE4EC),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Text(
                    '0',
                    style: TextStyle(
                      fontSize: 48,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFFAD1457),
                    ),
                  ),
                ],
              ),
            ),
            //Teclado
            Expanded(
              child: Column(
                children: [
                  Expanded(
                    child: Row(
                      children: [
                        Boton(texto: 'Ans', color: Color(0xfff48fb1)),
                        Boton(texto: '%', color: Color(0xfff48fb1)),
                        Boton(texto: 'CE', color: Color(0xffec407a)),
                        Boton(texto: 'AC', color: Color(0xffec407a)),
                      ],
                    ),
                  ), 
                  Expanded(
                    child: Row(
                      children: [
                        Boton(texto: '7', color: Colors.white),
                        Boton(texto: '8', color: Colors.white),
                        Boton(texto: '9', color: Colors.white),
                        Boton(texto: '/', color: Color(0xfff48fb1)),
                      ],
                    ),
                  ),
                  Expanded(
                    child: Row(
                      children: [
                        Boton(texto: '4', color: Colors.white),
                        Boton(texto: '5', color: Colors.white),
                        Boton(texto: '6', color: Colors.white),
                        Boton(texto: 'x', color: Color(0xfff48fb1)),
                      ],
                    ),
                  ),
                  Expanded(
                    child: Row(
                      children: [
                        Boton(texto: '1', color: Colors.white),
                        Boton(texto: '2', color: Colors.white),
                        Boton(texto: '3', color: Colors.white),
                        Boton(texto: '-', color: Color(0xfff48fb1)),
                      ],
                    ),
                  ),
                  Expanded(
                    child: Row(
                      children: [
                        Boton(texto: '0', color: Colors.white),
                        Boton(texto: '00', color: Colors.white),
                        Boton(texto: '.', color: Colors.white),
                        Boton(texto: '+', color: Color(0xfff48fb1)),
                      ],
                    ),
                  ),
                  Expanded(
                    child: Row(
                      children: [
                        Boton(texto: '000', color: Colors.white),
                        Boton(texto: '(', color: Color(0xfff48fb1)),
                        Boton(texto: ')', color: Color(0xfff48fb1)),
                        Boton(texto: '=', color: Color(0xffad1457)),
                      ],
                    ),
                  )
                ],
              ),
            ),
          ]
        ),
      ),
    );
  }
}

class Boton extends StatelessWidget{
  final String texto;
  final Color color;

  const Boton({super.key, required this.texto, required this.color});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        margin: const EdgeInsets.all(6),
        decoration: BoxDecoration(
          color: color, 
          borderRadius: BorderRadius.circular(22)
        ),
        child: Center(
          child:Text(
            texto,
            style: const TextStyle(
              fontSize: 26,
              fontWeight: FontWeight.w500,
              color: Color(0xff880e4f),
            ),
          )
        )
      )
    );
  }
}