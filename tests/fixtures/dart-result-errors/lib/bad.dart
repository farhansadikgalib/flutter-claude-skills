void a() {
  try {
    b();
  } catch (_) {
    // swallowed
  }
  try {
    b();
  } on FormatException {}
}
void b() {}
