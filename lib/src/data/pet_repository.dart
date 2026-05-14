import 'package:sqlite3/sqlite3.dart';
import '../domain/pet.dart';

class PetRepository {
  final Database _sqlite;

  PetRepository(this._sqlite);

  void insertPet(Pet pet) {
    _sqlite.execute(
      'INSERT OR REPLACE INTO pets(id,name,species,age,ownerId) VALUES(?,?,?,?,?)',
      [pet.id, pet.name, pet.species, pet.age, pet.ownerId],
    );
  }

  List<Pet> getAllPets() {
    final rows = _sqlite.select('SELECT id,name,species,age,ownerId FROM pets');
    return rows.map((row) => Pet.fromMap(row)).toList();
  }

  List<Pet> getPetsByOwner(String ownerId) {
    final rows = _sqlite.select('SELECT id,name,species,age,ownerId FROM pets WHERE ownerId=?', [ownerId]);
    return rows.map((row) => Pet.fromMap(row)).toList();
  }

  Pet? getPetById(String id) {
    final rows = _sqlite.select('SELECT id,name,species,age,ownerId FROM pets WHERE id=?', [id]);
    return rows.isNotEmpty ? Pet.fromMap(rows.first) : null;
  }

  void updatePet(String id, String name, String species, int age, String ownerId) {
    _sqlite.execute('UPDATE pets SET name=?, species=?, age=?, ownerId=? WHERE id=?', [name, species, age, ownerId, id]);
  }

  void deletePet(String id) {
    _sqlite.execute('DELETE FROM pets WHERE id=?', [id]);
  }
}