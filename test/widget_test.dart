import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:nex_scholars/app.dart';

void main() {
  testWidgets('renders the NexScholars login experience', (tester) async {
    await tester.pumpWidget(const ProviderScope(child: NexScholarsApp()));
    await tester.pumpAndSettle();

    expect(find.text('NexScholars'), findsWidgets);
    expect(find.text('Sign in'), findsWidgets);
  });
}
