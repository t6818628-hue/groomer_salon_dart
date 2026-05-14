import 'dart:io';
import '../data/grooming_database.dart';
import '../data/owner_repository.dart';
import '../data/pet_repository.dart';
import '../data/groomer_repository.dart';
import '../data/service_repository.dart';
import '../data/appointment_repository.dart';
import '../data/supply_repository.dart';
import '../domain/owner.dart';
import '../domain/pet.dart';
import '../domain/groomer.dart';
import '../domain/service.dart';
import '../domain/appointment.dart';
import '../domain/supply.dart';
import 'input_helper.dart';

void runMenu(GroomingDatabase db) {
  final ownerRepo = OwnerRepository(db.sqlite);
  final petRepo = PetRepository(db.sqlite);
  final groomerRepo = GroomerRepository(db.sqlite);
  final serviceRepo = ServiceRepository(db.sqlite);
  final appointmentRepo = AppointmentRepository(db.sqlite);
  final supplyRepo = SupplyRepository(db.sqlite);

  while (true) {
    stdout.writeln("""
____ГРУМИНГ-САЛОН:
1 - список владельцев
2 - добавить владельца
3 - удалить владельца
4 - список питомцев
5 - добавить питомца
6 - удалить питомца
7 - список грумеров
8 - добавить грумера
9 - удалить грумера
10 - список услуг
11 - добавить услугу
12 - удалить услугу
13 - список записей
14 - добавить запись
15 - удалить запись
16 - список расходных материалов
17 - добавить расходный материал
18 - удалить расходный материал
19 - показать всё из БД
0 - выход
Выберите пункт:""");

    final choice = stdin.readLineSync()?.trim() ?? '';
    switch (choice) {
      case '1':
        _printOwners(ownerRepo);
        break;
      case '2':
        _addOwner(ownerRepo);
        break;
      case '3':
        _deleteOwner(ownerRepo);
        break;
      case '4':
        _printPets(petRepo, ownerRepo);
        break;
      case '5':
        _addPet(petRepo, ownerRepo);
        break;
      case '6':
        _deletePet(petRepo, ownerRepo);
        break;
      case '7':
        _printGroomers(groomerRepo);
        break;
      case '8':
        _addGroomer(groomerRepo);
        break;
      case '9':
        _deleteGroomer(groomerRepo);
        break;
      case '10':
        _printServices(serviceRepo);
        break;
      case '11':
        _addService(serviceRepo);
        break;
      case '12':
        _deleteService(serviceRepo);
        break;
      case '13':
        _printAppointments(appointmentRepo, petRepo, groomerRepo, serviceRepo);
        break;
      case '14':
        _addAppointment(appointmentRepo, petRepo, groomerRepo, serviceRepo, ownerRepo);
        break;
      case '15':
        _deleteAppointment(appointmentRepo);
        break;
      case '16':
        _printSupplies(supplyRepo);
        break;
      case '17':
        _addSupply(supplyRepo);
        break;
      case '18':
        _deleteSupply(supplyRepo);
        break;
      case '19':
        _printAllFromDb(ownerRepo, petRepo, groomerRepo, serviceRepo, appointmentRepo, supplyRepo);
        break;
      case '0':
        stdout.writeln('До свидания!');
        return;
      default:
        stdout.writeln('Неизвестная команда.');
    }
    stdout.writeln();
  }
}

void _printOwners(OwnerRepository repo) {
  final list = repo.getAllOwners();
  if (list.isEmpty) {
    stdout.writeln('Владельцев нет.');
    return;
  }
  for (final o in list) {
    stdout.writeln('id: ${o.id} | ${o.name} | ${o.phone}');
  }
}

void _addOwner(OwnerRepository repo) {
  final id = askString('id владельца: ');
  final name = askString('имя: ');
  final phone = askString('телефон: ');

  repo.insertOwner(Owner(id: id, name: name, phone: phone));
  stdout.writeln('Владелец сохранён.');
}

void _deleteOwner(OwnerRepository repo) {
  _printOwners(repo);
  final id = askString('id владельца для удаления: ');
  repo.deleteOwner(id);
  stdout.writeln('Удалено.');
}

void _printPets(PetRepository petRepo, OwnerRepository ownerRepo) {
  final list = petRepo.getAllPets();
  if (list.isEmpty) {
    stdout.writeln('Питомцев нет.');
    return;
  }
  for (final p in list) {
    final owner = ownerRepo.getOwnerById(p.ownerId);
    stdout.writeln('id: ${p.id} | ${p.name} | ${p.species} | возраст: ${p.age} | владелец: ${owner?.name ?? p.ownerId}');
  }
}

void _addPet(PetRepository petRepo, OwnerRepository ownerRepo) {
  stdout.writeln('Доступные владельцы:');
  _printOwners(ownerRepo);
  
  final id = askString('id питомца: ');
  final name = askString('кличка: ');
  final species = askString('вид: ');
  final age = askPositiveInt('возраст (лет): ');
  final ownerId = askString('id владельца: ');

  petRepo.insertPet(Pet(id: id, name: name, species: species, age: age, ownerId: ownerId));
  stdout.writeln('Питомец сохранён.');
}

void _deletePet(PetRepository petRepo, OwnerRepository ownerRepo) {
  _printPets(petRepo, ownerRepo);
  final id = askString('id питомца для удаления: ');
  petRepo.deletePet(id);
  stdout.writeln('Удалено.');
}

void _printGroomers(GroomerRepository repo) {
  final list = repo.getAllGroomers();
  if (list.isEmpty) {
    stdout.writeln('Грумеров нет.');
    return;
  }
  for (final g in list) {
    stdout.writeln('id: ${g.id} | ${g.name} | ${g.phone} | опыт: ${g.experienceYears} лет');
  }
}

void _addGroomer(GroomerRepository repo) {
  final id = askString('id грумера: ');
  final name = askString('имя: ');
  final phone = askString('телефон: ');
  final experience = askPositiveInt('опыт (лет): ');

  repo.insertGroomer(Groomer(id: id, name: name, phone: phone, experienceYears: experience));
  stdout.writeln('Грумер сохранён.');
}

void _deleteGroomer(GroomerRepository repo) {
  _printGroomers(repo);
  final id = askString('id грумера для удаления: ');
  repo.deleteGroomer(id);
  stdout.writeln('Удалено.');
}

void _printServices(ServiceRepository repo) {
  final list = repo.getAllServices();
  if (list.isEmpty) {
    stdout.writeln('Услуг нет.');
    return;
  }
  for (final s in list) {
    stdout.writeln('id: ${s.id} | ${s.title} | ${s.price} ₽ | ${s.durationMinutes} мин');
  }
}

void _addService(ServiceRepository repo) {
  final id = askString('id услуги: ');
  final title = askString('название: ');
  final price = askPositiveDouble('цена (₽): ');
  final duration = askPositiveInt('длительность (мин): ');

  repo.insertService(GroomingService(id: id, title: title, price: price, durationMinutes: duration));
  stdout.writeln('Услуга сохранена.');
}

void _deleteService(ServiceRepository repo) {
  _printServices(repo);
  final id = askString('id услуги для удаления: ');
  repo.deleteService(id);
  stdout.writeln('Удалено.');
}

void _printAppointments(AppointmentRepository appRepo, PetRepository petRepo, GroomerRepository groomerRepo, ServiceRepository serviceRepo) {
  final list = appRepo.getAllAppointments();
  if (list.isEmpty) {
    stdout.writeln('Записей нет.');
    return;
  }
  for (final a in list) {
    final pet = petRepo.getPetById(a.petId);
    final groomer = groomerRepo.getGroomerById(a.groomerId);
    final service = serviceRepo.getServiceById(a.serviceId);
    stdout.writeln('id: ${a.id} | питомец: ${pet?.name ?? a.petId} | грумер: ${groomer?.name ?? a.groomerId} | услуга: ${service?.title ?? a.serviceId} | ${a.time.toLocal()}');
  }
}

void _addAppointment(AppointmentRepository appRepo, PetRepository petRepo, GroomerRepository groomerRepo, ServiceRepository serviceRepo, OwnerRepository ownerRepo) {
  stdout.writeln('Доступные владельцы и их питомцы:');
  _printOwners(ownerRepo);
  stdout.writeln('Доступные питомцы:');
  _printPets(petRepo, ownerRepo);
  stdout.writeln('Доступные грумеры:');
  _printGroomers(groomerRepo);
  stdout.writeln('Доступные услуги:');
  _printServices(serviceRepo);

  final id = askString('id записи: ');
  final petId = askString('id питомца: ');
  final groomerId = askString('id грумера: ');
  final serviceId = askString('id услуги: ');
  final time = askDateTime('дата и время (например 2026-05-14 14:30): ');

  appRepo.insertAppointment(Appointment(id: id, petId: petId, groomerId: groomerId, serviceId: serviceId, time: time));
  stdout.writeln('Запись сохранена.');
}

void _deleteAppointment(AppointmentRepository repo) {
  final list = repo.getAllAppointments();
  if (list.isEmpty) {
    stdout.writeln('Записей нет.');
    return;
  }
  for (final a in list) {
    stdout.writeln('id: ${a.id} | ${a.time.toLocal()}');
  }
  final id = askString('id записи для удаления: ');
  repo.deleteAppointment(id);
  stdout.writeln('Удалено.');
}

void _printSupplies(SupplyRepository repo) {
  final list = repo.getAllSupplies();
  if (list.isEmpty) {
    stdout.writeln('Расходных материалов нет.');
    return;
  }
  for (final s in list) {
    stdout.writeln('id: ${s.id} | ${s.name} | кол-во: ${s.quantity} | цена: ${s.price} ₽');
  }
}

void _addSupply(SupplyRepository repo) {
  final id = askString('id материала: ');
  final name = askString('название: ');
  final quantity = askPositiveInt('количество: ');
  final price = askPositiveDouble('цена за шт (₽): ');

  repo.insertSupply(Supply(id: id, name: name, quantity: quantity, price: price));
  stdout.writeln('Материал сохранён.');
}

void _deleteSupply(SupplyRepository repo) {
  _printSupplies(repo);
  final id = askString('id материала для удаления: ');
  repo.deleteSupply(id);
  stdout.writeln('Удалено.');
}

void _printAllFromDb(OwnerRepository ownerRepo, PetRepository petRepo, GroomerRepository groomerRepo, ServiceRepository serviceRepo, AppointmentRepository appRepo, SupplyRepository supplyRepo) {
  stdout.writeln('ВЛАДЕЛЬЦЫ:');
  _printOwners(ownerRepo);
  stdout.writeln('ПИТОМЦЫ:');
  _printPets(petRepo, ownerRepo);
  stdout.writeln('ГРУМЕРЫ:');
  _printGroomers(groomerRepo);
  stdout.writeln('УСЛУГИ:');
  _printServices(serviceRepo);
  stdout.writeln('ЗАПИСИ:');
  _printAppointments(appRepo, petRepo, groomerRepo, serviceRepo);
  stdout.writeln('РАСХОДНЫЕ МАТЕРИАЛЫ:');
  _printSupplies(supplyRepo);
}