import 'package:test/test.dart';
import 'package:grooming_salon/grooming_salon.dart';

void main() {
  group('Тесты валидации - обязательное текстовое поле', () {
    test('пустая строка - false', () {
      expect(isNotEmptyString(''), false);
      expect(isNotEmptyString('   '), false);
      expect(isNotEmptyString(null), false);
    });

    test('непустая строка - true', () {
      expect(isNotEmptyString('текст'), true);
      expect(isNotEmptyString('  текст  '), true);
    });
  });

  group('Тесты валидации - числовое поле больше 0', () {
    test('число > 0 - true', () {
      expect(isPositiveNumber(5), true);
      expect(isPositiveNumber(0.1), true);
    });

    test('число <= 0 - false', () {
      expect(isPositiveNumber(0), false);
      expect(isPositiveNumber(-5), false);
    });
  });

  group('Тесты валидации - дата и время', () {
    test('корректная дата - true', () {
      expect(isValidDateTime('2026-05-14T14:30:00'), true);
      expect(isValidDateTime('2026-05-14 14:30'), true);
    });

    test('некорректная дата - false', () {
      expect(isValidDateTime('не дата'), false);
      expect(isValidDateTime('2026-13-45'), false);
    });
  });

  group('Тесты модели Owner', () {
    test('toMap и fromMap работают корректно', () {
      final owner = Owner(id: '1', name: 'Байматова Айназик', phone: '79123456789');
      final map = owner.toMap();
      final restored = Owner.fromMap(map);
      
      expect(restored.id, equals(owner.id));
      expect(restored.name, equals(owner.name));
      expect(restored.phone, equals(owner.phone));
    });
  });

  group('Тесты модели Pet', () {
    test('toMap и fromMap работают корректно', () {
      final pet = Pet(id: '1', name: 'Бобик', species: 'собака', age: 5, ownerId: 'owner1');
      final map = pet.toMap();
      final restored = Pet.fromMap(map);
      
      expect(restored.id, equals(pet.id));
      expect(restored.name, equals(pet.name));
      expect(restored.species, equals(pet.species));
      expect(restored.age, equals(pet.age));
      expect(restored.ownerId, equals(pet.ownerId));
    });
  });

  group('Тесты модели Groomer', () {
    test('toMap и fromMap работают корректно', () {
      final groomer = Groomer(id: '1', name: 'Рахимова Саммира', phone: '79123456789', experienceYears: 5);
      final map = groomer.toMap();
      final restored = Groomer.fromMap(map);
      
      expect(restored.id, equals(groomer.id));
      expect(restored.name, equals(groomer.name));
      expect(restored.phone, equals(groomer.phone));
      expect(restored.experienceYears, equals(groomer.experienceYears));
    });
  });

  group('Тесты модели GroomingService', () {
    test('toMap и fromMap работают корректно', () {
      final service = GroomingService(id: '1', title: 'Стрижка', price: 1500.0, durationMinutes: 60);
      final map = service.toMap();
      final restored = GroomingService.fromMap(map);
      
      expect(restored.id, equals(service.id));
      expect(restored.title, equals(service.title));
      expect(restored.price, equals(service.price));
      expect(restored.durationMinutes, equals(service.durationMinutes));
    });
  });

  group('Тесты модели Appointment', () {
    test('toMap и fromMap работают корректно', () {
      final dateTime = DateTime(2026, 5, 14, 14, 30);
      final appointment = Appointment(
        id: '1', 
        petId: 'pet1', 
        groomerId: 'groomer1', 
        serviceId: 'service1', 
        time: dateTime
      );
      final map = appointment.toMap();
      final restored = Appointment.fromMap(map);
      
      expect(restored.id, equals(appointment.id));
      expect(restored.petId, equals(appointment.petId));
      expect(restored.groomerId, equals(appointment.groomerId));
      expect(restored.serviceId, equals(appointment.serviceId));
      expect(restored.time.toIso8601String(), equals(appointment.time.toIso8601String()));
    });
  });

  group('Тесты модели Supply', () {
    test('toMap и fromMap работают корректно', () {
      final supply = Supply(id: '1', name: 'Шампунь', quantity: 10, price: 500.0);
      final map = supply.toMap();
      final restored = Supply.fromMap(map);
      
      expect(restored.id, equals(supply.id));
      expect(restored.name, equals(supply.name));
      expect(restored.quantity, equals(supply.quantity));
      expect(restored.price, equals(supply.price));
    });
  });
}