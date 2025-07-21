import 'package:mi_libreria/mi_libreria.dart';

void main() async {
  print('hola');
  var miLibreria = MiLibreria();
  miLibreria.createTable();
  miLibreria.insertData();
  print('miLibreria: ${miLibreria.db.select('SELECT * FROM mi_libreria')}');
}
