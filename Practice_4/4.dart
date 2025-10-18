void main() {
  var dayNames = <String>[];

  var allDays = [
    'Monday',
    'Tuesday',
    'Wednesday',
    'Thursday',
    'Friday',
    'Saturday',
    'Sunday'
  ];

  for (var i = 0; i < allDays.length; i++) {
    dayNames.add(allDays[i]);
  }

  print(dayNames.join(', '));
}
