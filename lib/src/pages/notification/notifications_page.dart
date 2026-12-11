import 'package:freshline/src/pages/workspace/widgets/widgets.dart';
import 'package:freshline/src/utils/screen.dart';
import 'package:natively/natively.dart';

class NotificationsPage extends StatelessWidget {
  const NotificationsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const AppBar(title: const Text('Notifications')),

      body: Scrollbar(
        child: ListView.separated(
          padding: Screen.safePadding(context),
          itemCount: notifications.length,

          itemBuilder: (context, index) {
            return Panel(
              child: Text(
                notifications.first.body,
                style: const TextStyle(fontSize: 16),
              ),
            );
          },

          separatorBuilder: (context, index) => const SizedBox(height: 10),
        ),
      ),
    );
  }
}

class const Notification({
  final String? title,
  required final String body,
});

final notifications = [
  const Notification(
    body: 'Your next payout of ₦620k is scheduled for today.',
  ),
];
