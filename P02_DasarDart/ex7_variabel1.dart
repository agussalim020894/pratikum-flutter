void main(List<String> args) {
  double panjang, lebar, luas, keliling;
  panjang = 10.4;
  lebar = 8.5;
  luas = panjang * lebar;
  keliling =
      2 *
      panjang *
      lebar; // sesuai modul (rumus keliling yang benar: 2 * (panjang + lebar))
  print('Luas persegi panjang\t\t: ' + luas.toString());
  print('Keliling persegi panjang\t: ' + keliling.toString());
}
