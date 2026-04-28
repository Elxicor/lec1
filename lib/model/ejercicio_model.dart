class EjercicioModel {
  final double suma;
  final double sumaCuadrados;
  final double promedio;
  final double maximo;
  final double minimo;

  EjercicioModel({
    required this.suma,
    required this.sumaCuadrados,
    required this.promedio,
    required this.maximo,
    required this.minimo,
  });

  static EjercicioModel calcular(List<double> valores) {

    double suma = 0;
    double sumaCuadrados = 0;
    double maximo = valores[0];
    double minimo = valores[0];

    for (double v in valores) {
      suma += v;
      sumaCuadrados += v * v;
      if (v > maximo) maximo = v;
      if (v < minimo) minimo = v;
    }

    double promedio = suma / valores.length;

    return EjercicioModel(
      suma: suma,
      sumaCuadrados: sumaCuadrados,
      promedio: promedio,
      maximo: maximo,
      minimo: minimo,
    );
  }
}