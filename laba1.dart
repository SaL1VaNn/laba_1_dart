import 'dart:math';

void main() {
  double x = 1.23 * 10; 
  double y = 4.6 * 10;  
  double z = 36.6 / 10; 

  Function ft = outer(x, y, z);

  for (int i = 0; i <= 10; i++) {
    ft();
  }
}

Function outer(double x, double y, double z) {
  Function b = (double x, double y, double z) {
    double numerator = y + pow(atan(x * x + z), 0.1).toDouble();
    double denominator = 2 + pow(sin(pow(y, 3)), 2).toDouble();
    double expTerm = exp((x + z) / y);
    return x * (numerator / denominator + expTerm);
  };


  return () {
    double bb = b(x, y, z);

    double numerator = pow((x + y).abs(), 0.3).toDouble() / (bb * bb) + z;
    double denominator = 1 + exp(-(x - z)) + pow(y.abs(), 0.43).toDouble();
    double a = pow(1 + y, 2).toDouble() * (numerator / denominator);

    print("x=$x; y=$y; z=$z; b=$bb; a=$a");

    x++; 
  };
}



