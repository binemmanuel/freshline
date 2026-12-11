import 'package:freshline/src/widgets/round_action.dart';
import 'package:freshline/src/widgets/user_avatar.dart';
import 'package:freshline/src/utils/icons.dart';
import 'package:freshline/src/utils/theme.dart';
import 'package:natively/natively.dart';

import '../pages.dart';
import 'widgets/widgets.dart';

class WorkspacePage extends StatefulWidget {
  const WorkspacePage({super.key});

  @override
  State<WorkspacePage> createState() => _WorkspacePageState();
}

class _WorkspacePageState extends State<WorkspacePage> {
  WorkspaceTab currentTab = .values.first;

  @override
  Widget build(BuildContext context) {
    final palette = FreshPalette.of(context);

    return Scaffold(
      appBar: AppBar(
        centerTitle: false,

        leading: UserAvatar(
          outline: palette.line,
          fill: palette.mint,
          size: 48,

          child: Text(
            'TO',
            style: TextStyle(
              color: palette.teal,
              fontWeight: .w700,
              fontSize: 19,
            ),
          ),
        ),

        title: const Greeting(active: true),

        actions: [
          RoundAction.toolbar(
            Glyph.bell,
            label: 'Notifications',
            onPressed: () => Navigator.pushPath(
              context,
              rootNavigator: true,
              '/workspace/notifications',
            ),
          ),
        ],
      ),

      body: IndexedStack(
        index: currentTab.index,
        children: WorkspaceTab.values.map((tab) {
          return tab.builderTab();
        }).toList(),
      ),

      bottomNavigationBar: NavigationBar(
        selectedIndex: currentTab.index,
        labelBehavior: .alwaysShow,

        onDestinationSelected: (index) {
          setState(() => currentTab = WorkspaceTab.fromIndex(index));
        },

        destinations: WorkspaceTab.values.map((tab) {
          return NavigationDestination(
            icon: tab.icon.tabIcon,
            label: tab.label,
          );
        }).toList(),
      ),
    );
  }
}
