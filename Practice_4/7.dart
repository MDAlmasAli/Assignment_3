void main() {
  var phoneBook = {
    'Lima': '01711-111111',
    'Rana': '01722-222222',
    'John': '01733-333333',
    'Anik': '01744-444444',
    'Sadia': '01755-555555'
  };

  var fourLetterNames = [];

  for (var name in phoneBook.keys) {
    if (name.length == 4) {
      fourLetterNames.add(name);
    }
  }

  print('Keys with length 4: $fourLetterNames');
}
