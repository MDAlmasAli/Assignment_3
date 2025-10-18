import 'dart:io';

void main() {
  final expenseList = <double>[];
  print('Enter your expenses one by one. Type "done" when you’re finished.');

  String? inputLine;

  while (true) {
    stdout.write('> ');
    inputLine = stdin.readLineSync();

    if (inputLine == null || inputLine.toLowerCase().trim() == 'done') {
      break;
    }

    var amount = double.tryParse(inputLine.trim());
    if (amount != null) {
      expenseList.add(amount);
    } else {
      print('Hmm, that doesn’t look like a number.');
    }
  }

  double totalSpent = 0.0;
  for (var i = 0; i < expenseList.length; i++) {
    totalSpent += expenseList[i];
  }

  print('You’ve spent a total of: \$${totalSpent.toStringAsFixed(2)}');
}
