import 'dart:io';

class Depreciacion {
  double costo;
  double valorSalvamento;
  int vidaUtil;

  Depreciacion(this.costo, this.valorSalvamento, this.vidaUtil);

  double get montoDepreciable => costo - valorSalvamento;

  // 1. Metodo Lineal (L)
  void lineal() {
    double cuota = montoDepreciable / vidaUtil;
    print("\n--- Depreciación Lineal ---");
    for (int i = 1; i <= vidaUtil; i++) {
      print("Año $i: \$${cuota.toStringAsFixed(2)}");
    }
  }

  // 2. Regresivo 1 (Rs1)
  void sumaDigitos() {
    int suma = (vidaUtil * (vidaUtil + 1)) ~/ 2;
    print("\n--- Depreciación Suma de Dígitos (Rs1) ---");
    for (int i = 1; i <= vidaUtil; i++) {
      double cuota = (vidaUtil - i + 1) / suma * montoDepreciable;
      print("Año $i: \$${cuota.toStringAsFixed(2)}");
    }
  }

  // 3. Saldo Decreciente 2 (DB2)
  void saldoDecreciente2() {
    double tasa = 2.0 / vidaUtil;
    double valorLibros = costo;
    print("\n--- Saldo Decreciente 2 (DB2) ---");
    for (int i = 1; i <= vidaUtil; i++) {
      double cuota = valorLibros * tasa;
      
      if (valorLibros - cuota < valorSalvamento) {
        cuota = valorLibros - valorSalvamento;
      }
      print("Año $i: \$${cuota.toStringAsFixed(2)}");
      valorLibros -= cuota;
    }
  }

  // 4 y 5. Combinados (DB1/SL y DB2/SL)
  // Nota: Cambia a lineal cuando la cuota lineal es mayor a la decreciente
  void combinado(double factor) {
    double tasaDB = factor / vidaUtil;
    double valorLibros = costo;
    print("\n--- Saldo Decreciente $factor / Lineal ---");
    
    for (int i = 1; i <= vidaUtil; i++) {
      double cuotaDB = valorLibros * tasaDB;
      double cuotaSL = (valorLibros - valorSalvamento) / (vidaUtil - i + 1);
      
      double cuotaFinal = (cuotaSL > cuotaDB) ? cuotaSL : cuotaDB;
      
      if (valorLibros - cuotaFinal < valorSalvamento) {
        cuotaFinal = valorLibros - valorSalvamento;
      }
      
      print("Año $i: \$${cuotaFinal.toStringAsFixed(2)} ${cuotaSL > cuotaDB ? '(Cambiado a SL)' : ''}");
      valorLibros -= cuotaFinal;
    }
  }

  // 6. Convenio de Medio Año
  void medioAno() {
    double cuotaAnual = montoDepreciable / vidaUtil;
    print("\n--- Convenio de Medio Año ---");
    print("Año 1 (Medio): \$${(cuotaAnual / 2).toStringAsFixed(2)}");
    for (int i = 2; i <= vidaUtil; i++) {
      print("Año $i: \$${cuotaAnual.toStringAsFixed(2)}");
    }
    print("Año ${vidaUtil + 1} (Medio restante): \$${(cuotaAnual / 2).toStringAsFixed(2)}");
  }

  // 7. Guia de Usuario
  void guiaUsuario(List<double> porcentajes) {
    print("\n--- Guía de Usuario ---");
    for (int i = 0; i < porcentajes.length; i++) {
      double cuota = costo * (porcentajes[i] / 100);
      print("Año ${i + 1}: \$${cuota.toStringAsFixed(2)}");
    }
  }

  // 8. Amortización definida por el usuario
  void definidoUsuario(double unidadesTotales, List<double> unidadesPorPeriodo) {
    double factor = montoDepreciable / unidadesTotales;
    print("\n--- Amortización por Unidades de Producción ---");
    for (int i = 0; i < unidadesPorPeriodo.length; i++) {
      double cuota = unidadesPorPeriodo[i] * factor;
      print("Periodo ${i + 1}: \$${cuota.toStringAsFixed(2)}");
    }
  }
}

void main() {
  print("--- SISTEMA DE ACTIVOS FIJOS ---");
  stdout.write("Ingrese el costo del activo: ");
  double costo = double.parse(stdin.readLineSync()!);
  stdout.write("Ingrese el valor de salvamento: ");
  double salvamento = double.parse(stdin.readLineSync()!);
  stdout.write("Ingrese la vida util (year): ");
  int vida = int.parse(stdin.readLineSync()!);

  var dep = Depreciacion(costo, salvamento, vida);

  bool salir = false;
  while (!salir) {
    print("\n--- MENU DE METODOS ---");
    print("1. Lineal (L)");
    print("2. Regresivo 1 (Rs1)");
    print("3. Saldo decreciente 2 (DB2)");
    print("4. DB1/SL (Combinado)");
    print("5. DB2/SL (Combinado)");
    print("6. Convenio de medio año");
    print("7. Guia de usuario (Porcentajes)");
    print("8. Definido por usuario (Unidades)");
    print("9. Salir");
    stdout.write("Seleccione una opcion: ");
    
    String? opcion = stdin.readLineSync();

    switch (opcion) {
      case '1': dep.lineal(); break;
      case '2': dep.sumaDigitos(); break;
      case '3': dep.saldoDecreciente2(); break;
      case '4': dep.combinado(1.0); break;
      case '5': dep.combinado(2.0); break;
      case '6': dep.medioAno(); break;
      case '7': 
        dep.guiaUsuario([20, 30, 25, 15, 10]);
        break;
      case '8':
        dep.definidoUsuario(10000, [2000, 3000, 5000]);
        break;
      case '9': salir = true; break;
      default: print("Opcion Invalida");
    }
  }
}