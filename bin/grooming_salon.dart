import 'package:grooming_salon/grooming_salon.dart';

void main(List<String> arguments) {
  final db = GroomingDatabase.inApp();
  try {
    runMenu(db);
  } finally {
    db.close();
  }
}