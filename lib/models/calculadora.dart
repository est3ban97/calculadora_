class Calculadora {
  String pantalla = '0';
  String pantallaPrincipal = '0';
  String operadorActual = '';
  double numeroAnterior = 0;
  bool debeReemplazarPantalla = false;

  // Función para formatear números sin decimales innecesarios
  String formatearNumero(double num) {
    if (num == num.toInt()) {
      return num.toInt().toString();
    }
    return num.toString();
  }

  void ingresarNumero(String digito) {
    // Si debe reemplazar la pantalla, empieza nuevo número
    if (debeReemplazarPantalla) {
      pantalla = digito;
      debeReemplazarPantalla = false;
    } else {
      if (pantalla == '0' && digito != '.') {
        pantalla = digito;
      } else if (digito == '.' && pantalla.contains('.')) {
        return;
      } else {
        pantalla += digito;
      }
    }
    
    // Actualizar pantalla mostrando el operador si existe
    if (operadorActual.isNotEmpty) {
      String numAnteriorFormato = formatearNumero(numeroAnterior);
      pantallaPrincipal = '$numAnteriorFormato $operadorActual $pantalla';
    } else {
      pantallaPrincipal = pantalla;
    }
  }

  void seleccionarOperador(String operador) {
    if (debeReemplazarPantalla == false) {
      numeroAnterior = double.parse(pantalla);
    } else {
      calcular();
      numeroAnterior = double.parse(pantallaPrincipal.split(' ').last);
    }
    operadorActual = operador;
    debeReemplazarPantalla = true;
    
    // Mostrar el número anterior con el operador
    String numAnteriorFormato = formatearNumero(numeroAnterior);
    pantallaPrincipal = '$numAnteriorFormato $operador';
  }

  void calcular() {
    if (operadorActual.isEmpty) return;

    List<String> partes = pantallaPrincipal.split(' ');
    double numeroActual = 0;
    
    if (partes.length >= 3) {
      numeroActual = double.parse(partes.last);
    } else {
      return;
    }
    
    double resultado = 0;

    switch (operadorActual) {
      case '+':
        resultado = numeroAnterior + numeroActual;
        break;
      case '-':
        resultado = numeroAnterior - numeroActual;
        break;
      case '×':
        resultado = numeroAnterior * numeroActual;
        break;
      case '÷':
        if (numeroActual == 0) {
          pantallaPrincipal = 'Error';
          pantalla = 'Error';
          operadorActual = '';
          return;
        }
        resultado = numeroAnterior / numeroActual;
        break;
    }

    String resultadoStr = resultado.toStringAsFixed(2).replaceAll(RegExp(r'\.?0+$'), '');
    pantalla = resultadoStr;
    pantallaPrincipal = resultadoStr;
    operadorActual = '';
    debeReemplazarPantalla = true;
  }

  void limpiar() {
    pantalla = '0';
    pantallaPrincipal = '0';
    operadorActual = '';
    numeroAnterior = 0;
    debeReemplazarPantalla = false;
  }

  void borrarUltimo() {
    if (pantallaPrincipal.length > 1) {
      pantallaPrincipal = pantallaPrincipal.substring(0, pantallaPrincipal.length - 1);
      
      // Actualizar pantalla también
      List<String> partes = pantallaPrincipal.split(' ');
      if (partes.length >= 3) {
        pantalla = partes.last;
      } else if (partes.length == 2) {
        pantalla = '0';
      } else {
        pantalla = partes[0];
      }
    } else {
      pantalla = '0';
      pantallaPrincipal = '0';
    }
  }
}