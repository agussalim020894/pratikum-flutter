void main(List<String> args) {
  print(2 is int);
  print(2 is num);
  print(2 is! String);
  print([1, 2, 3] is Map);

  num? a = 9;
  num b = 10;
  print((a as int).isOdd);
  print((a as int).isEven);

  int maks = (a > b ? a : b) as int;
  print('Nilai max dari $a dan $b adalah $maks');

  a = null;
  int c = (a ?? b) as int;
  print('Nilai c: $c');
}
