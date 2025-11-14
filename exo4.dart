class MotdepassCourtException implements
Exception{
  String message;
  MotdepassCourtException(this.message);

  @override
  String toString()=>
  "MotdepassCourtException: $message";
}

void verifierMotdepasse(String mp){
  if (mp.length < 6){
    throw MotdepassCourtException("Your password have to contain at least 6 characters");
  }
}


void main(){
  try{
    verifierMotdepasse("123");
  }catch (e) {
    print("Error: $e");
  }
}