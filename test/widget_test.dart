import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:bottom_navigation_tabbar/main.dart';

void main() {
  testWidgets('BottomNavigationBar and TabBar interaction test', (WidgetTester tester) async {
    // Construa o aplicativo
    await tester.pumpWidget(const MyApp());  // Aqui o const está correto, pois o MyApp agora é um widget const

    // Verifique se o BottomNavigationBar está presente
    expect(find.byType(BottomNavigationBar), findsOneWidget);

    // Verifique se as abas da TabBar são exibidas ao navegar para a primeira tela
    expect(find.text('Tab 1'), findsOneWidget);
    expect(find.text('Tab 2'), findsNothing);

    // Clique na segunda aba da BottomNavigationBar
    await tester.tap(find.byIcon(Icons.search));
    await tester.pump();

    // Verifique se a segunda tela foi carregada
    expect(find.text('Tab 2'), findsOneWidget);

    // Clique novamente na primeira aba da BottomNavigationBar
    await tester.tap(find.byIcon(Icons.home));
    await tester.pump();

    // Verifique se a primeira tela foi carregada novamente
    expect(find.text('Tab 1'), findsOneWidget);
  });
}
