//tipe list
// [Dart 3] konstruktor List<int>() sudah dihapus, diganti List<int>.empty(growable: true)
void main(List<String> args) {
  List<int> list1 = [];
  List<int> list2 = List<int>.empty(growable: true);
  for (int i = 0; i < 3; i++) {
    int value = (i + 1) * 10;
    list1.add(value);
    list2.add(value);
  }
  print('list1: ' + list1.toString());
  print('list2: ' + list2.toString());
}
