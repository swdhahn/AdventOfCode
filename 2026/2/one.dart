import 'dart:io';

void main(List<String> args) {
  String line = File("input.txt").readAsLinesSync().elementAt(0);
  int dT = 0;
  String last = "r";
  for (int i = 0; i < line.length; i++) {
    dT += goNext(line[i], last);
    last = line[i];
  }
  print('$dT');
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
