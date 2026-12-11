import 'package:natively/natively.dart';

import '../pages.dart';

class WorkspaceShell extends StatelessWidget {
  const WorkspaceShell(this.shell, {super.key});

  final NavigationShell shell;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: shell,

      bottomNavigationBar: NavigationBar(
        onDestinationSelected: shell.goBranch,
        selectedIndex: shell.currentIndex,
        labelBehavior: .alwaysShow,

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
