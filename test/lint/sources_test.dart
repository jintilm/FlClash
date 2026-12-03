import 'dart:io';

import 'package:path/path.dart' as p;
import 'package:test/test.dart';

import 'sources.dart';

void main() {
  test('source paths match repository allow lists on every host', () {
    final relative = p.join('lib', 'views', 'proxies', 'group_tabs.dart');
    const expected = 'lib/views/proxies/group_tabs.dart';
    expect(sourcePath(relative), expected);
    expect(sourcePath(p.join(Directory.current.path, relative)), expected);
    expect(sourcePath(expected), expected);
    expect(sourcePath(r'lib\views\proxies\group_tabs.dart'), expected);
  });
}
