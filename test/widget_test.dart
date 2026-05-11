import 'package:flutter_test/flutter_test.dart';
import 'package:autodrive_showroom/main.dart';

void main() {
  testWidgets('AutoDrive Showroom app loads correctly', (WidgetTester tester) async {
    await tester.pumpWidget(const AutoDriveApp());

    await tester.pump(const Duration(seconds: 1));

    expect(find.text('AutoDrive Showroom'), findsWidgets);
    expect(find.text('Premium car marketplace manager'), findsOneWidget);
  });
}