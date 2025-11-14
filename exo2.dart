import 'dart:io';

void main(){
  try{
    stdout.write('Saisissez votre age:');
    String? input=stdin.readLineSync();
    int age=int.parse(input!);
    print("Votre age est: $age");
  } on FormatException{
    print("Format non valide: Please saisissez un nombre entier");
  } finally{
    print("Fin d'operation");
  }
}