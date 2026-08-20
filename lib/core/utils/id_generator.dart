import 'dart:math';

class IdGenerator {
  IdGenerator._();

  static final _random = Random.secure();

  static String generate() {
    final timestamp = DateTime.now().millisecondsSinceEpoch.toRadixString(36);
    final random = List.generate(12, (_) => _randomChar()).join();
    return '$timestamp$random';
  }

  static String _randomChar() {
    const chars = 'abcdefghijklmnopqrstuvwxyz0123456789';
    return chars[_random.nextInt(chars.length)];
  }
}
