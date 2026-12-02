import 'dart:io';

void main(List<String> args) {
  String rline = File("input.txt").readAsLinesSync().elementAt(0);
  String line = sortList(rline);
  int dT = 0;
  String last = "r";
  for (int i = 0; i < line.length; i++) {
    dT += goNext(line[i], last);
    last = line[i];
  }
  print('$dT');
}

int offset(String letter) {
  String order = "roygbv";

  return (order.indexOf(letter) - 1 + order.length) % order.length;
}

String sortList(String prevLine) {
  List<String> line = prevLine.split('');
  line.sort((a, b) => offset(b).compareTo(offset(a)));
  print(line);
  return line.join();
}

// returns distance
int goNext(String instruction, String last) {
  String order = "roygbv";

  int start = order.indexOf(last);
  int dT = 1;
  for (; dT < order.length + 1; ++dT) {
    if (order[(dT + start) % order.length] == instruction) {
      print("$last $start $dT ${order[dT % order.length]} $instruction");
      break;
    }
  }
  return dT;
}
