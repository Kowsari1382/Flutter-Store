class Person {
  String? Username;
  String? Password;
  String? Email;
  int? Number;
  bool? IsAdmin;
  bool? IsActive;
  Person(String username, String password, String email, int number, bool isadmin, bool isactive){
    Username = username;
    Password = password;
    Email = email;
    Number = number;
    IsAdmin = isadmin;
    IsActive = isactive;
  }
}