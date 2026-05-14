import 'package:sqlite3/sqlite3.dart';
import '../domain/service.dart';

class ServiceRepository {
  final Database _sqlite;

  ServiceRepository(this._sqlite);

  void insertService(GroomingService service) {
    _sqlite.execute(
      'INSERT OR REPLACE INTO services(id,title,price,durationMinutes) VALUES(?,?,?,?)',
      [service.id, service.title, service.price, service.durationMinutes],
    );
  }

  List<GroomingService> getAllServices() {
    final rows = _sqlite.select('SELECT id,title,price,durationMinutes FROM services');
    return rows.map((row) => GroomingService.fromMap(row)).toList();
  }

  GroomingService? getServiceById(String id) {
    final rows = _sqlite.select('SELECT id,title,price,durationMinutes FROM services WHERE id=?', [id]);
    return rows.isNotEmpty ? GroomingService.fromMap(rows.first) : null;
  }

  void updateService(String id, String title, double price, int durationMinutes) {
    _sqlite.execute('UPDATE services SET title=?, price=?, durationMinutes=? WHERE id=?', [title, price, durationMinutes, id]);
  }

  void deleteService(String id) {
    _sqlite.execute('DELETE FROM services WHERE id=?', [id]);
  }
}