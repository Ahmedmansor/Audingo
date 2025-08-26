abstract class AppRegex {
  // add basic regex as static members as RegEx object
  static final number = RegExp(r'(^[0-9]*$)');
  static final onlyCharacters = RegExp(r'(^[a-zA-Z\u0600-\u06FF]*$)');
  static final onlyCharactersWithSpace = RegExp(r'^[a-zA-Z\u0600-\u06FF\s]*$');
  static final noSpecialCharacters = RegExp(r'^[a-zA-Z0-9]+$');
  static final noSpecialCharactersWithSpace = RegExp(r'^[a-zA-Z0-9 ]+$');
  static final RegExp email = RegExp(
    r"^[a-zA-Z0-9]+[a-zA-Z0-9.!#$%&'*+-/=?^_`{|}~]*@[a-zA-Z0-9]+(?:[.-][a-zA-Z0-9]+)*\.[a-zA-Z]{2,}$",
  );
  static final RegExp passwordRegex = RegExp(
    r'^(?=.*[a-z])(?=.*[A-Z])(?=.*\d).{8,}$',
  );

  //mobile number regex must start with 01
  static final RegExp mobileNumber = RegExp(r'^01\d{9}$');

  static final RegExp upperCaseRegex = RegExp(r'[A-Z]');
  static final RegExp lowerCaseRegex = RegExp(r'[a-z]');
  static final RegExp digitRegex = RegExp(r'[0-9]');
}
