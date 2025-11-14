void verifierMotdepasse(String mp){
  if (mp.length<6){
    throw Exception("Password too shoort");
  }
}

void main (){
  try{
    verifierMotdepasse("abc");
  } catch (e){
    print("Error: $e");
  }
}