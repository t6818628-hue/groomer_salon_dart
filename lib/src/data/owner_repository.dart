import 'package:sqlite3/sqlite3.dart';
import '../domain/owner.dart';

class OwnerRepository {
  final Database _sqlite;

  OwnerRepository(this._sqlite);

  void insertOwner(Owner owner) {
    _sqlite.execute(
      'INSERT OR REPLACE INTO owners(id,name,phone) VALUES(?,?,?)',
      [owner.id, owner.name, owner.phone],
    );
  }

  List<Owner> getAllOwners() {
    final rows = _sqlite.select('SELECT id,name,phone FROM owners');
    return rows.map((row) => Owner.fromMap(row)).toList();
  }

  Owner? getOwnerById(String id) {
    final rows = _sqlite.select('SELECT id,name,phone FROM owners WHERE id=?', [id]);
    return rows.isNotEmpty ? Owner.fromMap(rows.first) : null;
  }

  void updateOwner(String id, String name, String phone) {
    _sqlite.execute('UPDATE owners SET name=?, phone=? WHERE id=?', [name, phone, id]);
  }

  void deleteOwner(String id) {
    _sqlite.execute('DELETE FROM owners WHERE id=?', [id]);
  }
}