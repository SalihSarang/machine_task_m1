import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:machine_task_m1/features/notification_screen/presentation/widgets/notification_card.dart';

void main() {
  Widget buildTestableWidget(Widget child) {
    return ScreenUtilInit(
      designSize: const Size(375, 812),
      builder: (context, _) => MaterialApp(
        home: Scaffold(
          body: child,
        ),
      ),
    );
  }

  group('[Widget Testing] NotificationCard Widget Tests', () {
    const tTitle = 'Order Placed Successfully!';
    const tDescription = 'Your order #12345 has been placed and confirmed.';
    const tTime = '2 hours ago';
    const tImageUrl = 'assets/notification_icons/order_placed.svg';

    testWidgets('should render notification title, description, and time correctly', (WidgetTester tester) async {
      // Arrange & Act
      await tester.pumpWidget(
        buildTestableWidget(
          const NotificationCard(
            title: tTitle,
            description: tDescription,
            time: tTime,
            imageUrl: tImageUrl,
          ),
        ),
      );

      // Assert
      expect(find.text(tTitle), findsOneWidget);
      expect(find.text(tDescription), findsOneWidget);
      expect(find.text(tTime), findsOneWidget);
    });
  });
}
