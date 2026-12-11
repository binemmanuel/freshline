import 'package:freshline/src/pages/pages.dart';
import 'package:freshline/src/utils/icons.dart';
import 'package:natively/natively.dart';

enum WorkspaceTab({
  required final String label,
  required final String path,
  required final Glyph icon,
}) {
  overview(path: '/overview', icon: Glyph.home, label: 'Overview'),
  inventory(path: '/inventory', icon: Glyph.box, label: 'Inventory'),
  shipments(path: '/shipments', icon: Glyph.truck, label: 'Shipments'),
  account(path: '/account', icon: Glyph.account, label: 'Account');

  Widget builder(NativeRouteState? state) {
    return switch (this) {
      .overview => const OverviewTab(),
      .inventory => const InventoryTab(),
      .shipments => const ShipmentsTab(),
      .account => const AccountTab(),
    };
  }

  Widget builderTab() {
    return switch (this) {
      .overview => const OverviewTab(),
      .inventory => const InventoryTab(),
      .shipments => const ShipmentsTab(),
      .account => const AccountTab(),
    };
  }

  static WorkspaceTab fromIndex(int index) {
    return .values[index];
  }
}
