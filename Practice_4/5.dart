void main() {
  var friendList = ['Anik', 'Lima', 'Arif', 'Sumi', 'Borna', 'Akash', 'Mitu'];
  var aNames = <String>[];

  for (var i = 0; i < friendList.length; i++) {
    var name = friendList[i];
    if (name.toLowerCase().startsWith('a')) {
      aNames.add(name);
    }
  }

  print('Friends starting with A: $aNames');
}
