import 'package:flutter_test/flutter_test.dart';
import 'package:pulse/main.dart';

void main() {
  testWidgets('App should render login screen', (WidgetTester tester) async {
    await tester.pumpWidget(const PulseApp(isLoggedIn: false));
    expect(find.text('Welcome to Pulse'), findsOneWidget);
  });
}
