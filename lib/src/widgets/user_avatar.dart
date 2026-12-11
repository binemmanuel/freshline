import 'package:natively/natively.dart';

class UserAvatar extends StatelessWidget {
  const UserAvatar({
    required this.size,
    required this.fill,
    required this.child,
    this.outline,
  });

  final double size;
  final Color fill;
  final Color? outline;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: .center,
      height: size,
      width: size,

      decoration: BoxDecoration(
        border: outline == null ? null : .all(color: outline!),
        shape: .circle,
        color: fill,
      ),

      child: child,
    );
  }
}
