import 'package:flutter/material.dart';
import 'models/calculadora.dart';

void main() {
  runApp(const MiCalculadora());
}

class MiCalculadora extends StatelessWidget {
  const MiCalculadora({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Calculadora',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFFFF5722)),
        useMaterial3: true,
      ),
      home: const PantallaPrincipal(),
    );
  }
}

class PantallaPrincipal extends StatefulWidget {
  const PantallaPrincipal({super.key});

  @override
  State<PantallaPrincipal> createState() => _PantallaPrincipalState();
}

class _PantallaPrincipalState extends State<PantallaPrincipal> {
  final Calculadora _calculadora = Calculadora();

  void _actualizarPantalla() {
    setState(() {});
  }

  void _ingresarNumero(String numero) {
    _calculadora.ingresarNumero(numero);
    _actualizarPantalla();
  }

  void _operacion(String op) {
    _calculadora.seleccionarOperador(op);
    _actualizarPantalla();
  }

  void _igual() {
    _calculadora.calcular();
    _actualizarPantalla();
  }

  void _limpiar() {
    _calculadora.limpiar();
    _actualizarPantalla();
  }

  void _borrar() {
    _calculadora.borrarUltimo();
    _actualizarPantalla();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Calculadora'),
        centerTitle: true,
        backgroundColor: const Color(0xFFFF5722),
      ),
      backgroundColor: Colors.white,
      body: Center(
        child: SizedBox(
          width: 360,
          child: Column(
            children: [
              // Pantalla de expresión y resultado
              Container(
                margin: const EdgeInsets.fromLTRB(12, 20, 12, 20),
                alignment: Alignment.centerRight,
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                decoration: BoxDecoration(
                  color: Colors.white,
                  border: Border.all(color: Colors.grey[300]!),
                  borderRadius: BorderRadius.circular(12),
                ),
                height: 120,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    // Pantalla de expresión (pequeña, arriba)
                    Text(
                      _calculadora.pantallaPrincipal,
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.normal,
                        color: Colors.grey[700],
                      ),
                    ),
                    // Pantalla de resultado (grande, abajo)
                    Text(
                      _calculadora.pantalla,
                      style: const TextStyle(
                        fontSize: 44,
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                      ),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: GridView.count(
                  crossAxisCount: 4,
                  childAspectRatio: 1.0,
                  scrollDirection: Axis.vertical,
                  physics: const NeverScrollableScrollPhysics(),
                  padding: const EdgeInsets.all(12),
                  mainAxisSpacing: 10,
                  crossAxisSpacing: 10,
                  children: [
                    // Fila 1
                    _botonRedondo('C', Colors.grey[300]!, () => _limpiar(), Colors.black),
                    _botonRedondo('⌫', Colors.grey[300]!, () => _borrar(), Colors.black),
                    _botonRedondo('%', Colors.grey[300]!, () {}, Colors.black),
                    _botonRedondo('÷', const Color(0xFFFF5722), () => _operacion('÷'), Colors.white),
                    // Fila 2
                    _botonRedondo('7', Colors.grey[300]!, () => _ingresarNumero('7'), Colors.black),
                    _botonRedondo('8', Colors.grey[300]!, () => _ingresarNumero('8'), Colors.black),
                    _botonRedondo('9', Colors.grey[300]!, () => _ingresarNumero('9'), Colors.black),
                    _botonRedondo('×', const Color(0xFFFF5722), () => _operacion('×'), Colors.white),
                    // Fila 3
                    _botonRedondo('4', Colors.grey[300]!, () => _ingresarNumero('4'), Colors.black),
                    _botonRedondo('5', Colors.grey[300]!, () => _ingresarNumero('5'), Colors.black),
                    _botonRedondo('6', Colors.grey[300]!, () => _ingresarNumero('6'), Colors.black),
                    _botonRedondo('-', const Color(0xFFFF5722), () => _operacion('-'), Colors.white),
                    // Fila 4
                    _botonRedondo('1', Colors.grey[300]!, () => _ingresarNumero('1'), Colors.black),
                    _botonRedondo('2', Colors.grey[300]!, () => _ingresarNumero('2'), Colors.black),
                    _botonRedondo('3', Colors.grey[300]!, () => _ingresarNumero('3'), Colors.black),
                    _botonRedondo('+', const Color(0xFFFF5722), () => _operacion('+'), Colors.white),
                    // Fila 5
                    _botonRedondo('0', Colors.grey[300]!, () => _ingresarNumero('0'), Colors.black),
                    _botonRedondo('.', Colors.grey[300]!, () => _ingresarNumero('.'), Colors.black),
                    _botonRedondo('=', const Color(0xFFFF5722), () => _igual(), Colors.white),
                    SizedBox.shrink(),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _boton(String label, Color color, VoidCallback onPressed) {
    return Container(
      margin: const EdgeInsets.all(0),
      child: Material(
        color: color,
        borderRadius: BorderRadius.circular(8),
        child: InkWell(
          onTap: onPressed,
          borderRadius: BorderRadius.circular(8),
          child: Center(
            child: Text(
              label,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _botonRedondo(String label, Color color, VoidCallback onPressed, Color textColor) {
    return Material(
      color: color,
      borderRadius: BorderRadius.circular(100),
      child: InkWell(
        onTap: onPressed,
        borderRadius: BorderRadius.circular(100),
        child: Center(
          child: Text(
            label,
            style: TextStyle(
              color: textColor,
              fontSize: 28,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }
}
