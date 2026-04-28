import '../model/ejercicio_model.dart';

class EjercicioController {

  String procesar(List<String> valores) {
    try {

      List<double> nums = [];
      for (String s in valores) {
        nums.add(double.parse(s));
      }

      final r = EjercicioModel.calcular(nums);

      return '''
      Suma:              ${r.suma.toStringAsFixed(2)}
      Suma de cuadrados: ${r.sumaCuadrados.toStringAsFixed(2)}
      Promedio:          ${r.promedio.toStringAsFixed(2)}
      Máximo:            ${r.maximo.toStringAsFixed(2)}
      Mínimo:            ${r.minimo.toStringAsFixed(2)}
      ''';

    } catch (e) {
      return 'Ingrese valores válidos en todos los campos';
    }
  }
}