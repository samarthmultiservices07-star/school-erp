import 'dart:convert';

/// Local hash for passwords and PINs stored in the browser database.
/// Not a substitute for a server-side password hash.
String hashSecret(String value) {
  const seed = 'school-erp-v1';
  var h1 = 0x811c9dc5;
  var h2 = 0x01000193;
  for (final byte in utf8.encode('$seed::$value')) {
    h1 = (h1 ^ byte) * 0x01000193;
    h2 = (h2 + byte) * 0x85ebca6b;
  }
  String hex(int n) => (n & 0xffffffff).toRadixString(16).padLeft(8, '0');
  return '${hex(h1)}${hex(h2)}';
}
