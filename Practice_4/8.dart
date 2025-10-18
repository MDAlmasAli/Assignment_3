import 'dart:io';

void main() {
  var taskList = <String>[];

  print('Simple To-Do (type: add <task>, remove <index or text>, list, exit)');

  while (true) {
    stdout.write('cmd> ');
    var rawInput = stdin.readLineSync();
    if (rawInput == null) break;

    var command = rawInput.trim();
    if (command.isEmpty) continue;

    var lowerCmd = command.toLowerCase();

    if (lowerCmd == 'exit') {
      break;
    } else if (lowerCmd.startsWith('add ')) {
      var task = command.substring(4).trim();
      if (task.isEmpty) {
        print('Task can’t be empty.');
      } else {
        taskList.add(task);
        print('Added task #${taskList.length - 1}: "$task"');
      }
    } else if (lowerCmd.startsWith('remove ')) {
      var target = command.substring(7).trim();
      var index = int.tryParse(target);
      if (index != null) {
        if (index >= 0 && index < taskList.length) {
          var removedTask = taskList.removeAt(index);
          print('Removed by index [$index]: "$removedTask"');
        } else {
          print('No task at index $index.');
        }
      } else {
        var success = taskList.remove(target);
        if (success) {
          print('Removed by text: "$target"');
        } else {
          print('Couldn’t find task: "$target"');
        }
      }
    } else if (lowerCmd == 'list') {
      if (taskList.isEmpty) {
        print('Nothing to do right now.');
      } else {
        for (var i = 0; i < taskList.length; i++) {
          print('[$i] ${taskList[i]}');
        }
      }
    } else {
      print('Unknown command. Try: add, remove, list, or exit.');
    }
  }

  print('Goodbye!');
}
