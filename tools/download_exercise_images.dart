// Скачивает 0.jpg и 1.jpg для всех упражнений из training.json,
// складывает их плоско: assets/exercises/{id}_0.jpg, {id}_1.jpg
// (Flutter не подхватывает поддиректории в pubspec.yaml автоматически.)
//
// Запуск: dart run tools/download_exercise_images.dart

import 'dart:convert';
import 'dart:io';

const _base = 'https://raw.githubusercontent.com/yuhonas/free-exercise-db/main/exercises/';

Future<void> main() async {
  final trainingJson = await File('assets/seed/training.json').readAsString();
  final data = jsonDecode(trainingJson) as Map<String, dynamic>;
  final exercises = (data['exercises'] as List).cast<Map<String, dynamic>>();
  final ids = exercises.map((e) => e['exerciseDbId'] as String?).whereType<String>().toSet();

  final client = HttpClient();
  var ok = 0, miss = 0;
  await Directory('assets/exercises').create(recursive: true);
  for (final id in ids) {
    for (final frame in const ['0.jpg', '1.jpg']) {
      final outFile = File('assets/exercises/${id}_$frame');
      if (outFile.existsSync()) { ok++; continue; }
      final uri = Uri.parse('$_base$id/$frame');
      try {
        final req = await client.getUrl(uri);
        final resp = await req.close();
        if (resp.statusCode == 200) {
          await resp.pipe(outFile.openWrite());
          ok++;
          stdout.write('.');
        } else {
          miss++;
          stderr.writeln('\n  [${resp.statusCode}] $uri');
        }
      } catch (e) {
        miss++;
        stderr.writeln('\n  [err] $uri: $e');
      }
    }
  }
  client.close();
  stdout.writeln('\nDone. ok=$ok miss=$miss');
}
