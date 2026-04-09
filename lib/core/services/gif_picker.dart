import 'dart:math';

abstract final class GifPicker {
  static const _yes = [
    'assets/gif/yes/bazinga1.gif',
    'assets/gif/yes/bazinga2.gif',
    'assets/gif/yes/bazinga3.gif',
  ];

  static const _no = [
    'assets/gif/no/notbazinga.gif',
    'assets/gif/no/notbazinga2.gif',
  ];

  static final _rng = Random();
  static String? _lastYes;
  static String? _lastNo;

  static String pick(int percentage) {
    final isYes = percentage >= 50;
    final list = isYes ? _yes : _no;
    final last = isYes ? _lastYes : _lastNo;

    String picked;
    if (list.length == 1) {
      picked = list[0];
    } else {
      do {
        picked = list[_rng.nextInt(list.length)];
      } while (picked == last);
    }

    if (isYes) {
      _lastYes = picked;
    } else {
      _lastNo = picked;
    }
    return picked;
  }
}
