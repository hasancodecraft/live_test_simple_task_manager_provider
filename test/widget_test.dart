import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:simple_task_manager_provider/main.dart';
import 'package:simple_task_manager_provider/providers/task_provider.dart';

void main() {
  Widget createApp() {
    return ChangeNotifierProvider(
      create: (_) => TaskProvider(),
      child: const TaskManagerApp(),
    );
  }

  testWidgets('shows empty message and adds a task', (tester) async {
    await tester.pumpWidget(createApp());

    expect(find.text('No Tasks Available'), findsOneWidget);

    await tester.enterText(find.byType(TextField), 'Complete assignment');
    await tester.tap(find.text('Add Task'));
    await tester.pump();

    expect(find.text('Complete assignment'), findsOneWidget);
    expect(find.text('No Tasks Available'), findsNothing);
  });

  testWidgets('toggles and deletes a task', (tester) async {
    await tester.pumpWidget(createApp());

    await tester.enterText(find.byType(TextField), 'Practice Provider');
    await tester.tap(find.text('Add Task'));
    await tester.pump();

    final checkbox = find.byType(Checkbox);
    expect(checkbox, findsOneWidget);
    await tester.tap(checkbox);
    await tester.pump();
    expect(tester.widget<Checkbox>(checkbox).value, true);

    await tester.tap(find.byIcon(Icons.delete_outline));
    await tester.pump();
    expect(find.text('Practice Provider'), findsNothing);
    expect(find.text('No Tasks Available'), findsOneWidget);
  });
}
