import 'triangle.dart';

/// Einstiegspunkt der Anwendung.
void main() {
  
  ///erstellt ein Dreieck mit Werten in Zentimeter
  final t = Triangle.fromCm(3, 5);
  print(' Ursprünglich ');
  print(t);

  print('Breite in Inch: ${t.widthInInch.toStringAsFixed(3)}');  //rundet auf drei Nachkommastellen
  print('Höhe in Feet:   ${t.heightInFeet.toStringAsFixed(4)}'); //Getter genutzt

  t.widthInCm = 10;
  print('\n Nach t.widthInCm = 10 ');
  print(t);

  t.heightInInch = 2;
  print('\n Nach t.heightInInch = 2 ');
  print(t);

  ///erstellt ein zweites Dreieck direkt mit Metern über den Universalkonstruktor
  final t2 = Triangle(width: 1, height: 0.5, system: MeasurementSystem.m);
  print('\n Triangle aus Metern ');
  print(t2);
}