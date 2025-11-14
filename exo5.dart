import 'dart:ffi';
import 'dart:io';

class NombreNegatifException implements
Exception{
  String message;
  NombreNegatifException(this.message);

  @override
  String toString()=>
  "NombreNegatifException: $message";
}

void main(){
  try {
    stdout.write("Saisissez un nombre:");
    String? input=stdin.readLineSync();
    int nombre=int.parse(input!);

    if(nombre<0){
      throw NombreNegatifException("the number can't be negative");
    }

    print("Le carré de ce nombre est: ${nombre*nombre}");
  } catch (e) {
    print("Error: $e");
  } finally {
    print("Terminer!!!");
  }
}