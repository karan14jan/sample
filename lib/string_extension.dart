extension CamelCase on String {
  String doCamelCase(String myString) {
    return myString.substring(0, 1).toUpperCase() +
        myString.substring(1, myString.length - 1).toLowerCase();
  }
}
