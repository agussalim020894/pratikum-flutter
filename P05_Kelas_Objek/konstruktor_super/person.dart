// [Dart 3 / null safety] atribut yang diisi di badan konstruktor diberi "late"
class Person {
  late String name;
  Person({String name = 'no_name'}) {
    print('constructor Person dipanggil');
    this.name = name;
  }
}
