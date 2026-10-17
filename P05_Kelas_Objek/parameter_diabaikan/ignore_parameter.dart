// [Dart 3 / null safety] doingHobby bersifat opsional -> tipe nullable (Function(String)?)
class Mahasiswa {
  String name;
  Function(String name)? doingHobby;
  Mahasiswa(this.name, {this.doingHobby});
  void takeARest() {
    if (doingHobby != null) {
      doingHobby!(name);
    }
  }
}
