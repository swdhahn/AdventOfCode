import 'dart:io';

void main(List<String> args) {
  List<String> lines = readFile("input.txt");
  Map<String, int> map = {};

  for (int i = 0; i < lines.length; i++) {
    map[lines[i]] = (map[lines[i]] ?? 0) + 1;
  }
  var sorted = map.entries.toList()..sort((a, b) => a.value.compareTo(b.value));
  int j = 1;
  int k = 0;

  for (var n in sorted) {
    j *= int.parse(n.key.trim());
    print('${n.key} $k $j');
    k++;
    if (k > 2) break;
  }

  print('$j');
}

List<String> readFile(String fileName) => File(fileName).readAsLinesSync();
