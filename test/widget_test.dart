import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mobil_final/core/theme.dart';
import 'package:mobil_final/models/record.dart';
import 'package:mobil_final/widgets/common.dart';

void main() {
  test('Sosyal kimlik sıralamadan bağımsızdır', () {
    expect(pairKey('alice', 'bob'), pairKey('bob', 'alice'));
    expect(pairKey('alice', 'bob'), isNot(pairKey('alice', 'carol')));
  });
  test('Kaydedilen öğe anahtarları kullanıcı ve türü ayırır', () {
    expect(savedKey('alice', 'article', '123'), '5_alice_article_123');
    expect(
      savedKey('alice', 'article', '123'),
      isNot(savedKey('bob', 'article', '123')),
    );
  });
  testWidgets('LitCollab işareti açık ve koyu temada görünür', (tester) async {
    for (final brightness in Brightness.values) {
      await tester.pumpWidget(
        MaterialApp(
          theme: LitTheme.build(brightness),
          home: const Scaffold(body: Center(child: Brand())),
        ),
      );
      expect(find.text('L'), findsOneWidget);
    }
  });
}
