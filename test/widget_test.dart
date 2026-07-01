import 'package:flutter_test/flutter_test.dart';
import 'package:foodgo/main.dart';

void main() {
  testWidgets('shows splash then navigates to login', (tester) async {
    await tester.pumpWidget(const FoodgoApp());

    expect(find.text('Start Now'), findsOneWidget);
    expect(find.text('Welcome Back'), findsNothing);

    await tester.tap(find.text('Start Now'));
    await tester.pumpAndSettle();

    expect(find.text('Welcome Back'), findsOneWidget);
    expect(find.text('Login'), findsWidgets);
  });
}
