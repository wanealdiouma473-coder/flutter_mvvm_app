import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_mvvm_app/main.dart';

void main() {
  testWidgets('affiche l’état de chargement puis la liste des utilisateurs', (tester) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('Chargement des utilisateurs...'), findsOneWidget);

    await tester.pump(const Duration(milliseconds: 800));
    await tester.pumpAndSettle();

    expect(find.text('Annuaire MVVM'), findsOneWidget);
    expect(find.text('Fatima wane'), findsOneWidget);
  });
}
