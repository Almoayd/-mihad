import 'package:flutter/material.dart';

import '../../core/localization/app_localizations.dart';

class AIFloatingButton extends StatelessWidget {
  const AIFloatingButton({super.key});

  @override
  Widget build(BuildContext context) {
    return FloatingActionButton(
      onPressed: () => showModalBottomSheet(
        context: context,
        builder: (_) => _sheet(context),
      ),
      child: const Icon(Icons.smart_toy_outlined),
      tooltip: AppLocalizations.of(context).t('ai_assistant'),
    );
  }

  Widget _sheet(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(18.0),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(AppLocalizations.of(context).t('ai_assistant'), style: Theme.of(context).textTheme.titleMedium),
              IconButton(onPressed: () => Navigator.pop(context), icon: const Icon(Icons.close))
            ],
          ),
          const SizedBox(height: 8),
          const Text('This is a UI-only assistant placeholder. Connect your AI backend or SDK here.'),
          const SizedBox(height: 12),
          TextField(decoration: const InputDecoration(hintText: 'Ask something about your projects...')),
          const SizedBox(height: 12),
          Align(alignment: Alignment.centerRight, child: ElevatedButton(onPressed: () => Navigator.pop(context), child: const Text('Close')))
        ],
      ),
    );
  }
}
