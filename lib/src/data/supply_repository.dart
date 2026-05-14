import 'package:sqlite3/sqlite3.dart';
import '../domain/supply.dart';

class SupplyRepository {
  final Database _sqlite;

  SupplyRepository(this._sqlite);

  void insertSupply(Supply supply) {
    _sqlite.execute(
      'INSERT OR REPLACE INTO supplies(id,name,quantity,price) VALUES(?,?,?,?)',
      [supply.id, supply.name, supply.quantity, supply.price],
    );
  }

  List<Supply> getAllSupplies() {
    final rows = _sqlite.select('SELECT id,name,quantity,price FROM supplies');
    return rows.map((row) => Supply.fromMap(row)).toList();
  }

  Supply? getSupplyById(String id) {
    final rows = _sqlite.select('SELECT id,name,quantity,price FROM supplies WHERE id=?', [id]);
    return rows.isNotEmpty ? Supply.fromMap(rows.first) : null;
  }

  void updateSupply(String id, String name, int quantity, double price) {
    _sqlite.execute('UPDATE supplies SET name=?, quantity=?, price=? WHERE id=?', [name, quantity, price, id]);
  }

  void deleteSupply(String id) {
    _sqlite.execute('DELETE FROM supplies WHERE id=?', [id]);
  }
}