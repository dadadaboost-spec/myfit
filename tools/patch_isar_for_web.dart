// Чинит сгенерированные Isar *.g.dart файлы для web-сборки.
//
// Проблема: Isar генерирует 64-битные xxh3-хеши имён коллекций как const-литералы;
// Dart→JS не пропускает int литералы > 2^53.
//
// Решение: усекаем литералы до 53 битов — они остаются уникальными в рамках одной
// БД (у нас всего ~13 коллекций), и константность сохраняется.
//
// Запуск (идемпотентно, безопасно прогонять после каждого build_runner):
//   dart run tools/patch_isar_for_web.dart

import 'dart:io';

const int _maxSafe = 1 << 53; // 9007199254740992

void main() {
  final dir = Directory('lib');
  if (!dir.existsSync()) {
    stderr.writeln('lib/ not found, run from project root');
    exit(1);
  }
  var patched = 0;
  for (final f in dir.listSync(recursive: true).whereType<File>()) {
    if (!f.path.endsWith('.g.dart')) continue;
    final src = f.readAsStringSync();
    if (!src.contains('IsarCollectionGenerator') &&
        !src.contains('IsarObjectAdapter')) {
      continue;
    }
    final out = _patchSource(src);
    if (out != src) {
      f.writeAsStringSync(out);
      patched++;
    }
  }
  stdout.writeln('Patched $patched file(s).');
}

String _patchSource(String src) {
  final re = RegExp(r"(?<![\w'])(-?\d{16,20})(?!['\w])");
  return src.replaceAllMapped(re, (m) {
    final raw = m.group(1)!;
    final n = int.parse(raw);
    if (n.abs() < _maxSafe) return raw;
    // bit-and в Dart работает с int, но 53-битная маска (1 << 53) - 1 безопасна.
    const mask = (1 << 53) - 1; // 9007199254740991
    final truncated = n.isNegative ? -((-n) & mask) : (n & mask);
    return truncated.toString();
  });
}
