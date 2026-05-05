
/// Definiert Maßeinheiten mit ihrem Umrechnungsfaktor zu Millimeter
enum MeasurementSystem {
  mm(1.0),
  cm(10.0),
  dm(100.0),
  m(1000.0),
  inch(25.4),
  feet(304.8);

  /// Umrechnungsfaktor zu Millimeter
  final double factor;
  const MeasurementSystem(this.factor);
}

///Klasse mit Breite und Höhe eines Dreiecks.
///durch Getter und Setter hat man Zugriff auf alle unterstützten Maßeinheiten
class Triangle {
  double _widthInMm;
  double _heightInMm;

  ///interner Konstruktor,direkte Erstellung nicht erlaubt
  ///Breite und Höhe müssen größer als 0 sein
  Triangle._internal(this._widthInMm, this._heightInMm)
      : assert(_widthInMm > 0),
        assert(_heightInMm > 0);

  ///Unversalkonstruktor nimmt werte entgegen und rechnet um
  factory Triangle({               
    required double width,
    required double height,
    required MeasurementSystem system,
  }) => Triangle._internal(width * system.factor, height * system.factor);

  /// Erstellt ein [Triangle] mit Werten in Millimeter
  factory Triangle.fromMm(double width, double height) =>
      Triangle(width: width, height: height, system: MeasurementSystem.mm);
  /// Erstellt ein [Triangle] mit Werten in Zentimeter
  factory Triangle.fromCm(double width, double height) =>
      Triangle(width: width, height: height, system: MeasurementSystem.cm);
  factory Triangle.fromDm(double width, double height) =>
      Triangle(width: width, height: height, system: MeasurementSystem.dm);
  factory Triangle.fromM(double width, double height) =>
      Triangle(width: width, height: height, system: MeasurementSystem.m);
  factory Triangle.fromInch(double width, double height) =>
      Triangle(width: width, height: height, system: MeasurementSystem.inch);
  factory Triangle.fromFeet(double width, double height) =>
      Triangle(width: width, height: height, system: MeasurementSystem.feet);

  // Hilfsmethode zur Validierung, Wert muss größer als 0 sein
  double _v(double v) { assert(v > 0); return v; } //assert wird in app ignoriert

  // Getters – Breite
  double get widthInMm   => _widthInMm;
  double get widthInCm   => _widthInMm / MeasurementSystem.cm.factor;
  double get widthInDm   => _widthInMm / MeasurementSystem.dm.factor;
  double get widthInM    => _widthInMm / MeasurementSystem.m.factor;
  double get widthInInch => _widthInMm / MeasurementSystem.inch.factor;
  double get widthInFeet => _widthInMm / MeasurementSystem.feet.factor;

  // Getters – Höhe
  double get heightInMm   => _heightInMm;
  double get heightInCm   => _heightInMm / MeasurementSystem.cm.factor;
  double get heightInDm   => _heightInMm / MeasurementSystem.dm.factor;
  double get heightInM    => _heightInMm / MeasurementSystem.m.factor;
  double get heightInInch => _heightInMm / MeasurementSystem.inch.factor;
  double get heightInFeet => _heightInMm / MeasurementSystem.feet.factor;

  // Setters – Breite validiert zuerst danach wird mit Faktor multipliziert
  set widthInMm(double v)   => _widthInMm = _v(v);
  set widthInCm(double v)   => _widthInMm = _v(v) * MeasurementSystem.cm.factor;
  set widthInDm(double v)   => _widthInMm = _v(v) * MeasurementSystem.dm.factor;
  set widthInM(double v)    => _widthInMm = _v(v) * MeasurementSystem.m.factor;
  set widthInInch(double v) => _widthInMm = _v(v) * MeasurementSystem.inch.factor;
  set widthInFeet(double v) => _widthInMm = _v(v) * MeasurementSystem.feet.factor;

  // Setters – Höhe
  set heightInMm(double v)   => _heightInMm = _v(v);
  set heightInCm(double v)   => _heightInMm = _v(v) * MeasurementSystem.cm.factor;
  set heightInDm(double v)   => _heightInMm = _v(v) * MeasurementSystem.dm.factor;
  set heightInM(double v)    => _heightInMm = _v(v) * MeasurementSystem.m.factor;
  set heightInInch(double v) => _heightInMm = _v(v) * MeasurementSystem.inch.factor;
  set heightInFeet(double v) => _heightInMm = _v(v) * MeasurementSystem.feet.factor;

  // Formel für die Dreiecksfläche
  double get areaInMm2 => 0.5 * _widthInMm * _heightInMm;

  
  ///gibt eine formatierte Textdarstellung des [Triangle] zurück.
  ///zeigt Breite und Höhe in allen Maßeinheiten sowie die Fläche in mm².
  @override
  String toString() => '''
 Triangle 
  Breite : ${widthInMm.toStringAsFixed(2)} mm  │ ${widthInCm.toStringAsFixed(2)} cm  │ ${widthInM.toStringAsFixed(4)} m
           ${widthInInch.toStringAsFixed(3)} inch  │ ${widthInFeet.toStringAsFixed(4)} feet
  Höhe   : ${heightInMm.toStringAsFixed(2)} mm  │ ${heightInCm.toStringAsFixed(2)} cm  │ ${heightInM.toStringAsFixed(4)} m
           ${heightInInch.toStringAsFixed(3)} inch  │ ${heightInFeet.toStringAsFixed(4)} feet
  Fläche : ${areaInMm2.toStringAsFixed(2)} mm²
''';
}