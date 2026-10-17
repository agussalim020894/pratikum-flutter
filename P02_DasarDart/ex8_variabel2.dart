//nilai default variabel
// [Dart 3 / null safety] variabel yang boleh bernilai null harus diberi tanda "?"
void main(List<String> args) {
  int? x;
  print(x is Null);
  print(x);
  x = 1;
  print(x is Null);
  print(x is int);
  print(x);
}
