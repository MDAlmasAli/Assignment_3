void main() {
  var personInfo = {
    'name': 'Rahim',
    'address': 'Dhaka',
    'age': 24,
    'country': 'Bangladesh'
  };

  if (personInfo.containsKey('country')) {
    personInfo['country'] = 'Canada';
  }

  for (var key in personInfo.keys) {
    print('$key: ${personInfo[key]}');
  }

}
