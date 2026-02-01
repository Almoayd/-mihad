import 'package:flutter/material.dart';

import '../../core/localization/app_localizations.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  String _role = 'contractor';
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context).t;
    final isRtl = AppLocalizations.of(context).isRtl;

    return Directionality(
      textDirection: isRtl ? TextDirection.rtl : TextDirection.ltr,
      child: Scaffold(
        appBar: AppBar(
          title: Text(t('dashboard')),
          actions: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12.0),
              child: DropdownButton<String>(
                value: _role,
                underline: const SizedBox.shrink(),
                items: [
                  DropdownMenuItem(value: 'contractor', child: Text(t('contractor'))),
                  DropdownMenuItem(value: 'client', child: Text(t('client'))),
                ],
                onChanged: (v) => setState(() => _role = v ?? 'contractor'),
              ),
            )
          ],
        ),
        body: Padding(
          padding: const EdgeInsets.all(18.0),
          child: LayoutBuilder(builder: (context, constraints) {
            final twoCol = constraints.maxWidth > 900;
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('${t('dashboard')} — ${_role == 'contractor' ? t('contractor') : t('client')}', style: Theme.of(context).textTheme.headlineSmall),
                const SizedBox(height: 18),
                Expanded(
                  child: GridView.count(
                    crossAxisCount: twoCol ? 2 : 1,
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                    children: _buildCards(context, t),
                  ),
                )
              ],
            );
          }),
        ),
        bottomNavigationBar: MediaQuery.of(context).size.width < 700
            ? BottomNavigationBar(
                currentIndex: _selectedIndex,
                onTap: (i) => setState(() => _selectedIndex = i),
                items: [
                  BottomNavigationBarItem(icon: const Icon(Icons.work), label: t('projects')),
                  BottomNavigationBarItem(icon: const Icon(Icons.chat), label: t('chats')),
                  BottomNavigationBarItem(icon: const Icon(Icons.folder), label: t('contracts')),
                ],
              )
            : null,
      ),
    );
  }

  List<Widget> _buildCards(BuildContext context, String Function(String) t) {
    if (_role == 'contractor') {
      return [
        _dashCard(context, Icons.work_outline, t('projects'), 'Manage bids, timelines and teams.'),
        _dashCard(context, Icons.chat_bubble_outline, t('chats'), 'Client and team conversations.'),
        _dashCard(context, Icons.description_outlined, t('contracts'), 'Contracts and invoices.'),
        _dashCard(context, Icons.insights, 'Business insights', 'KPIs and finance overview.'),
      ];
    }

    // client
    return [
      _dashCard(context, Icons.list_alt_outlined, t('my_projects'), 'Track progress and milestones.'),
      _dashCard(context, Icons.star_border, t('favorites'), 'Saved contractors and projects.'),
      _dashCard(context, Icons.chat_bubble_outline, t('chats'), 'Messages with contractors.'),
      _dashCard(context, Icons.receipt_long, t('contracts'), 'View contracts and payments.'),
    ];
  }

  Widget _dashCard(BuildContext context, IconData icon, String title, String subtitle) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(18.0),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.primary.withOpacity(0.08),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, size: 30, color: Theme.of(context).colorScheme.primary),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: Theme.of(context).textTheme.titleMedium),
                  const SizedBox(height: 6),
                  Text(subtitle, style: Theme.of(context).textTheme.bodySmall),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
