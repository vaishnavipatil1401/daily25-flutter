extension StringX on String {
  String get firstWord => trim().split(RegExp(r'\s+')).first;
}
