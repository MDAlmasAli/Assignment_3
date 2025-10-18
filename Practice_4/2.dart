void main() {
  final fruitSet = {'mango', 'banana', 'orange', 'apple'};

  var fruitList = fruitSet.toList();
  for (var i = 0; i < fruitList.length; i++) {
    print(fruitList[i]);
  }
}
