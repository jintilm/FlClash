import 'dart:io';

import 'package:path/path.dart' as p;

const sourceRoots = ['lib'];

List<FileSystemEntity> sourceEntities() => [
  for (final root in sourceRoots) ...Directory(root).listSync(recursive: true),
];

String sourcePath(String path) => p.relative(path).replaceAll('\\', '/');
