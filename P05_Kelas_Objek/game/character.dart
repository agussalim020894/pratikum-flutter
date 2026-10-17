// [Dart 3 / null safety] _healthPoint diberi nilai awal 0
class Character {
  int _healthPoint = 0;
  int get healthPoint => _healthPoint;
  set healthPoint(int value) {
    if (value < 0) {
      value *= -1;
    }
    _healthPoint = value;
  }
}
