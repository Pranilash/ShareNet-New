// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.


import 'package:network_image_mock/network_image_mock.dart';
import 'package:sharenet_app/main.dart';

void main() {
  testWidgets('Counter increments smoke test', (WidgetTester tester) async {
    await mockNetworkImagesFor(() async {
      // Build our app and trigger a frame.
      await tester.pumpWidget(ShareNetApp());

      // Verify that our counter starts at 0.
      // The counter widget is no longer present, so you may want to update this test for your new UI.
      // For now, just check that the app loads without error.
      expect(find.byType(MaterialApp), findsOneWidget);
    });
  });
}
