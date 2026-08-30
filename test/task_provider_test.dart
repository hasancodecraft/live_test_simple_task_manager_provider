import 'package:flutter_test/flutter_test.dart';
import 'package:simple_task_manager_provider/providers/task_provider.dart';

void main() {
  test('adds, toggles and deletes a task', () {
    final taskProvider = TaskProvider();

    taskProvider.addTask('Read Flutter notes');
    expect(taskProvider.tasks.length, 1);
    expect(taskProvider.tasks.first.title, 'Read Flutter notes');
    expect(taskProvider.tasks.first.isCompleted, false);

    taskProvider.toggleTask(0);
    expect(taskProvider.tasks.first.isCompleted, true);

    taskProvider.deleteTask(0);
    expect(taskProvider.tasks.isEmpty, true);
  });

  test('does not add an empty task', () {
    final taskProvider = TaskProvider();

    taskProvider.addTask('   ');

    expect(taskProvider.tasks.isEmpty, true);
  });
}
