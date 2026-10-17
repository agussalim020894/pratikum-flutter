// Jalankan:
//   dart ex18_async_await_future.dart 1   -> mode 1 (await)
//   dart ex18_async_await_future.dart 2   -> mode 2 (then)
// Jika dijalankan tanpa argumen (mis. tombol Run di VS Code), dipakai mode 1.
void main(List<String> args) async {
  var p = Person();
  print('job 1');
  print('job 2');
  p.getData();
  print('job 3 : ' + p.name);
  print('job 4');
  int mode = args.isNotEmpty ? int.parse(args[0]) : 1;
  if (mode == 1) {
    await p.getDataAsync();
    print('job 5 : ' + p.name);
    print('job 6');
  } else if (mode == 2) {
    p.getDataAsync().then((_) {
      print('job 5 : ' + p.name);
    });
    print('job 6');
  }
}

class Person {
  String name = 'default name';

  void getData() {
    name = 'Joko';
    print('get data [done]');
  }

  Future<void> getDataAsync() async {
    await Future.delayed(Duration(seconds: 3));
    name = 'Badu';
    print('get data async [done]');
  }
}
