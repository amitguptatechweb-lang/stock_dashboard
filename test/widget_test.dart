import 'package:flutter_test/flutter_test.dart';
import 'package:stock_dashboard/main.dart';

void main() {
  testWidgets('Dashboard app loads', (WidgetTester tester) async {
    await tester.pumpWidget(const StockDashboardApp());
    await tester.pump();

    expect(find.text('Market Dashboard'), findsOneWidget);
    expect(find.text('Search by name or ticker...'), findsOneWidget);
  });
}
