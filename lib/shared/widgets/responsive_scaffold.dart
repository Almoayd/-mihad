import 'package:flutter/material.dart';

import '../../core/localization/app_localizations.dart';
import 'ai_fab.dart';

class ResponsiveScaffold extends StatelessWidget {
  final Widget child;
  const ResponsiveScaffold({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    final isRtl = AppLocalizations.of(context).isRtl;

    return Directionality(
      textDirection: isRtl ? TextDirection.rtl : TextDirection.ltr,
      child: Scaffold(
        appBar: AppBar(
          title: Text(AppLocalizations.of(context).t('app_name')),
          actions: [
            // on wide screens this area can contain quick actions
          ],
        ),
        drawer: MediaQuery.of(context).size.width < 900 ? _MobileDrawer() : null,
        body: Row(children: [
          if (MediaQuery.of(context).size.width >= 900) ...[
            NavigationRail(
              selectedIndex: 0,
              labelType: NavigationRailLabelType.all,
              destinations: [
                NavigationRailDestination(icon: Icon(Icons.home), label: Text(AppLocalizations.of(context).t('dashboard'))),
                NavigationRailDestination(icon: Icon(Icons.work), label: Text(AppLocalizations.of(context).t('projects'))),
                NavigationRailDestination(icon: Icon(Icons.chat), label: Text(AppLocalizations.of(context).t('chats'))),
              ],
            ),
            const VerticalDivider(width: 1),
          ],

          Expanded(child: child),
        ]),
        floatingActionButton: const AIFloatingButton(),
      ),
    );
  }
}

class _MobileDrawer extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            DrawerHeader(child: Text(AppLocalizations.of(context).t('app_name'), style: Theme.of(context).textTheme.headlineSmall)),
            ListTile(leading: const Icon(Icons.home), title: Text(AppLocalizations.of(context).t('dashboard')), onTap: () => Navigator.pushNamed(context, '/dashboard')),
            ListTile(leading: const Icon(Icons.work), title: Text(AppLocalizations.of(context).t('projects'))),
            ListTile(leading: const Icon(Icons.chat), title: Text(AppLocalizations.of(context).t('chats'))),
            const Spacer(),
            Padding(
              padding: const EdgeInsets.all(12.0),
              child: Text('© ${DateTime.now().year} ${AppLocalizations.of(context).t('app_name')}', textAlign: TextAlign.center),
            )
          ],
        ),
      ),
    );
  }
}
