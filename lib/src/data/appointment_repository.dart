import 'package:sqlite3/sqlite3.dart';
import '../domain/appointment.dart';

class AppointmentRepository {
  final Database _sqlite;

  AppointmentRepository(this._sqlite);

  void insertAppointment(Appointment appointment) {
    _sqlite.execute(
      'INSERT OR REPLACE INTO appointments(id,petId,groomerId,serviceId,time) VALUES(?,?,?,?,?)',
      [appointment.id, appointment.petId, appointment.groomerId, appointment.serviceId, appointment.time.toIso8601String()],
    );
  }

  List<Appointment> getAllAppointments() {
    final rows = _sqlite.select('SELECT id,petId,groomerId,serviceId,time FROM appointments');
    return rows.map((row) => Appointment.fromMap(row)).toList();
  }

  Appointment? getAppointmentById(String id) {
    final rows = _sqlite.select('SELECT id,petId,groomerId,serviceId,time FROM appointments WHERE id=?', [id]);
    return rows.isNotEmpty ? Appointment.fromMap(rows.first) : null;
  }

  void updateAppointment(String id, String petId, String groomerId, String serviceId, DateTime time) {
    _sqlite.execute('UPDATE appointments SET petId=?, groomerId=?, serviceId=?, time=? WHERE id=?', [petId, groomerId, serviceId, time.toIso8601String(), id]);
  }

  void deleteAppointment(String id) {
    _sqlite.execute('DELETE FROM appointments WHERE id=?', [id]);
  }
}