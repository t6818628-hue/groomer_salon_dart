import 'package:sqlite3/sqlite3.dart';
import '../domain/groomer.dart';

class GroomerRepository {
  final Database _sqlite;

  GroomerRepository(this._sqlite);

  void insertGroomer(Groomer groomer) {
    _sqlite.execute(
      'INSERT OR REPLACE INTO groomers(id,name,phone,experienceYears) VALUES(?,?,?,?)',
      [groomer.id, groomer.name, groomer.phone, groomer.experienceYears],
    );
  }

  List<Groomer> getAllGroomers() {
    final rows = _sqlite.select('SELECT id,name,phone,experienceYears FROM groomers');
    return rows.map((row) => Groomer.fromMap(row)).toList();
  }

  Groomer? getGroomerById(String id) {
    final rows = _sqlite.select('SELECT id,name,phone,experienceYears FROM groomers WHERE id=?', [id]);
    return rows.isNotEmpty ? Groomer.fromMap(rows.first) : null;
  }

  void updateGroomer(String id, String name, String phone, int experienceYears) {
    _sqlite.execute('UPDATE groomers SET name=?, phone=?, experienceYears=? WHERE id=?', [name, phone, experienceYears, id]);
  }

  void deleteGroomer(String id) {
    _sqlite.execute('DELETE FROM groomers WHERE id=?', [id]);
  }
}