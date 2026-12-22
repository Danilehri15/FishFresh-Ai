import 'dart:convert';
import 'package:fish_fresh_app/data/repositories/app_provider.dart';
import 'package:fish_fresh_app/ui/features/chatbot/chatbot_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  testWidgets('you can keep typing in the chat without clicking the field', (
    tester,
  ) async {
    SharedPreferences.setMockInitialValues({});
    final asked = <Map<String, dynamic>>[];
    final server = MockClient((r) async {
      if (!r.url.path.endsWith('/api/chat')) return http.Response('{}', 200);
      asked.add(jsonDecode(r.body));
      return http.Response(jsonEncode({'reply': 'In the fridge.'}), 200);
    });
    bool typing() => tester
        .state<EditableTextState>(find.byType(EditableText))
        .widget
        .focusNode
        .hasFocus;
    Future<void> settle() async {
      for (var i = 0; i < 6; i++) {
        await tester.pump(const Duration(milliseconds: 100));
      }
    }

    await http.runWithClient(() async {
      final app = AppStateProvider();
      await tester.pumpWidget(
        ChangeNotifierProvider.value(
          value: app,
          child: const MaterialApp(home: ChatbotView()),
        ),
      );
      await settle();
      expect(typing(), isTrue); // ready as soon as the chat opens

      await tester.enterText(find.byType(TextField), 'Where do I keep fish?');
      await tester.testTextInput.receiveAction(TextInputAction.send); // Enter
      await settle();
      expect(find.text('In the fridge.', findRichText: true), findsOneWidget);
      expect(
        find.widgetWithText(TextField, 'Where do I keep fish?'),
        findsNothing,
      );
      expect(typing(), isTrue);

      await tester.enterText(find.byType(TextField), 'How long?');
      await tester.tap(find.byTooltip('Send'));
      await settle();
      expect(typing(), isTrue);
      // the server gets the earlier messages, so "how long" has a meaning
      expect(asked.last['query'], 'How long?');
      expect(asked.last['history'].first['content'], 'Where do I keep fish?');

      await tester.pumpWidget(const SizedBox());
      app.dispose();
    }, () => server);
  });
}
