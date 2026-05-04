import 'dart:math';

class CalculatorBrain {
  CalculatorBrain({required this.height, required this.weight});

  final int height;
  final int weight;

  late double _bmi; // Dùng 'late' vì biến này sẽ được tính toán sau

  String calculateBMI() {
    _bmi = weight / pow(height / 100, 2);
    return _bmi.toStringAsFixed(1); // Làm tròn 1 chữ số thập phân
  }

  String getResult() {
    if (_bmi >= 25) {
      return 'Thừa cân';
    } else if (_bmi > 18.5) {
      return 'Bình thường';
    } else {
      return 'Thiếu cân';
    }
  }

  String getInterpretation() {
    if (_bmi >= 25) {
      return 'Bạn có cân nặng cao hơn mức bình thường. Hãy cố gắng tập thể dục nhiều hơn.';
    } else if (_bmi >= 18.5) {
      return 'Bạn có cân nặng bình thường. Rất tốt!';
    } else {
      return 'Bạn có cân nặng thấp hơn mức bình thường. Bạn nên ăn nhiều hơn một chút.';
    }
  }
}
