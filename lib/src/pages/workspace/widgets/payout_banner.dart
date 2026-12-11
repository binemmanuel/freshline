import 'package:freshline/src/utils/icons.dart';
import 'package:natively_widgets/natively_widgets.dart';
import 'package:freshline/src/utils/theme.dart';
import 'package:natively/natively.dart';

const supplierName = 'Adeyemi Family Farms';
const shipmentId = 'SHP-0918';
const shipmentTotal = '₦214,600';

class PayoutBanner extends StatelessWidget {
  const PayoutBanner({super.key, this.onPressed});

  final VoidCallback? onPressed;

  bool get active => true;
  bool get booked => false;

  @override
  Widget build(BuildContext context) {
    final palette = FreshPalette.of(context);

    return Panel(
      padding: const .fromLTRB(12, 10, 10, 10),
      fill: palette.mint,

      child: Row(
        children: [
          Container(
            alignment: .center,
            height: 42,
            width: 42,

            decoration: BoxDecoration(
              borderRadius: const .all(.circular(12)),
              color: palette.paper,
            ),

            child: Glyph.money.icon(color: palette.teal),
          ),

          const SizedBox(width: 11),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,

              children: [
                Text(
                  active
                      ? '₦2.1M pending payout'
                      : booked
                      ? '$shipmentTotal held in escrow'
                      : 'Escrow released',
                  style: const TextStyle(fontSize: 18, fontWeight: .w600),
                ),

                const SizedBox(height: 2),

                Text(
                  active
                      ? '₦620k releases today · 9 lots in escrow'
                      : booked
                      ? 'Releases after delivery is confirmed'
                      : '$shipmentTotal released to the supplier',
                  style: TextStyle(fontSize: 12, color: palette.muted),
                ),
              ],
            ),
          ),

          SizedBox.square(
            dimension: 48,

            child: IconButton(
              ios: const IOSButtonStyle(appearance: .plain),
              tooltip: 'View payouts',
              onPressed: onPressed,

              icon: Glyph.next.icon(size: 15, color: palette.muted),
            ),
          ),
        ],
      ),
    );
  }
}

class Panel extends StatelessWidget {
  const Panel({
    required this.child,
    this.padding = const .all(16),
    this.fill,
    this.outline,
    this.radius = 19,
  });

  final Widget child;
  final EdgeInsets padding;
  final Color? fill;
  final Color? outline;
  final double radius;

  @override
  Widget build(BuildContext context) {
    final palette = FreshPalette.of(context);

    return Container(
      width: double.infinity,
      padding: padding,

      decoration: BoxDecoration(
        border: .all(color: outline ?? palette.line),
        borderRadius: .all(.circular(radius)),
        color: fill ?? palette.panel,
      ),

      child: child,
    );
  }
}
