import 'dart:io';
import '../domain/validators.dart';

String askString(String label, {bool required = true}) {
  while (true) {
    stdout.write(label);
    final input = stdin.readLineSync()?.trim() ?? '';
    
    if (required && !isNotEmptyString(input)) {
      print('Ошибка: поле не может быть пустым');
      continue;
    }
    
    return input;
  }
}

int askPositiveInt(String label) {
  while (true) {
    stdout.write(label);
    final input = stdin.readLineSync()?.trim() ?? '';
    
    if (input.isEmpty) {
      print('Ошибка: введите число');
      continue;
    }
    
    final number = int.tryParse(input);
    if (number == null) {
      print('Ошибка: введите целое число');
      continue;
    }
    
    if (!isPositiveNumber(number)) {
      print('Ошибка: число должно быть больше 0');
      continue;
    }
    
    return number;
  }
}

double askPositiveDouble(String label) {
  while (true) {
    stdout.write(label);
    final input = stdin.readLineSync()?.trim()?.replaceAll(',', '.') ?? '';
    
    if (input.isEmpty) {
      print('Ошибка: введите число');
      continue;
    }
    
    final number = double.tryParse(input);
    if (number == null) {
      print('Ошибка: введите число');
      continue;
    }
    
    if (!isPositiveNumber(number)) {
      print('Ошибка: число должно быть больше 0');
      continue;
    }
    
    return number;
  }
}

DateTime askDateTime(String label) {
  while (true) {
    stdout.write(label);
    final input = stdin.readLineSync()?.trim() ?? '';
    
    if (!isValidDateTime(input)) {
      print('Ошибка: введите дату и время (2026-05-14 14:30 или 2026-05-14T14:30:00)');
      continue;
    }
    
    return DateTime.parse(input);
  }
}