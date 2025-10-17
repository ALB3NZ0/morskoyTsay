import 'dart:io';
import 'dart:convert';

void main() {
  stdout.encoding = utf8;
  stdout.write('Введите данные: ');      
  String? input = stdin.readLineSync(encoding: utf8); 
  stdout.writeln('Вы ввели: $input');   
}