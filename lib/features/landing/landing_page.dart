import 'package:flutter/material.dart';

import '../../core/localization/app_localizations.dart';
import '../../shared/widgets/language_switcher.dart';

class LandingPage extends StatelessWidget {
  const LandingPage({super.key});

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context).t;
    final isRtl = AppLocalizations.of(context).isRtl;

    return Directionality(
      textDirection: isRtl ? TextDirection.rtl : TextDirection.ltr,
      child: Scaffold(
        body: LayoutBuilder(builder: (context, constraints) {
          final wide = constraints.maxWidth > 900;

          return SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 36),
              child: Column(
                crossAxisAlignment:
                    wide ? CrossAxisAlignment.start : CrossAxisAlignment.center,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(t('app_name'),
                          style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w700)),
                      const LanguageSwitcher(),
                    ],
                  ),

                  const SizedBox(height: 36),

                  // Hero
                  Flex(
                    direction: wide ? Axis.horizontal : Axis.vertical,
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        flex: wide ? 6 : 0,
                        child: Column(
                          crossAxisAlignment:
                              wide ? CrossAxisAlignment.start : CrossAxisAlignment.center,
                          children: [
                            Text(t('hero_title'),
                                textAlign: wide ? TextAlign.start : TextAlign.center,
                                style: Theme.of(context)
                                    .textTheme
                                    .displaySmall
                                    ?.copyWith(fontWeight: FontWeight.bold)),
                            const SizedBox(height: 12),
                            Text(t('hero_subtitle'),
                                textAlign: wide ? TextAlign.start : TextAlign.center,
                                style: Theme.of(context).textTheme.titleMedium),

                            const SizedBox(height: 24),

                            Wrap(spacing: 12, runSpacing: 12, children: [
                              ElevatedButton(
                                onPressed: () => Navigator.pushNamed(context, '/auth'),
                                child: Text(t('get_started')),
                              ),
                              OutlinedButton(
                                onPressed: () {},
                                child: Text(t('learn_more')),
                              ),
                            ]),

                            const SizedBox(height: 36),

                            Card(
                              elevation: 2,
                              child: Padding(
                                padding: const EdgeInsets.all(18.0),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    const Icon(Icons.cloud_queue, size: 36, color: Colors.blue),
                                    const SizedBox(width: 12),
                                    Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text(t('platform_description_title'),
                                            style: Theme.of(context).textTheme.titleMedium),
                                        const SizedBox(height: 6),
                                        Text(t('platform_description_body')),
                                      ],
                                    )
                                  ],
                                ),
                              ),
                            )
                          ],
                        ),
                      ),

                      if (wide) const Spacer(flex: 1),

                      // Illustration / CTA side
                      Container(
                        constraints: const BoxConstraints(maxWidth: 360),
                        margin: EdgeInsets.only(top: wide ? 0 : 30),
                        child: Column(
                          children: [
                            AspectRatio(
                              aspectRatio: 1.2,
                              child: Container(
                                decoration: BoxDecoration(
                                  color: Theme.of(context).colorScheme.primary.withOpacity(0.08),
                                  borderRadius: BorderRadius.circular(16),
                                ),
                                child: Center(
                                  child: Icon(Icons.design_services_rounded,
                                      size: 80, color: Theme.of(context).colorScheme.primary),
                                ),
                              ),
                            ),
                            const SizedBox(height: 18),
                            ElevatedButton.icon(
                              icon: const Icon(Icons.login),
                              label: Text(t('login')),
                              onPressed: () => Navigator.pushNamed(context, '/auth'),
                              style: ElevatedButton.styleFrom(minimumSize: const Size.fromHeight(48)),
                            ),
                            const SizedBox(height: 12),
                            OutlinedButton.icon(
                              icon: const Icon(Icons.dashboard_customize_outlined),
                              label: Text(t('dashboard')),
                              onPressed: () => Navigator.pushNamed(context, '/dashboard'),
                              style: OutlinedButton.styleFrom(minimumSize: const Size.fromHeight(48)),
                            ),
                          ],
                        ),
                      )
                    ],
                  ),

                  const SizedBox(height: 60),

                  // Footer / features
                  Wrap(spacing: 16, runSpacing: 16, children: [
                    _featureCard(context, Icons.work_outline, t('projects')),
                    _featureCard(context, Icons.chat_bubble_outline, t('chats')),
                    _featureCard(context, Icons.note_alt_outlined, t('contracts')),
                    _featureCard(context, Icons.star_border, t('favorites')),
                  ])
                ],
              ),
            ),
          );
        }),
      ),
    );
  }

  Widget _featureCard(BuildContext context, IconData icon, String title) {
    return SizedBox(
      width: 220,
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(18.0),
          child: Row(
            children: [
              Icon(icon, size: 34, color: Theme.of(context).colorScheme.primary),
              const SizedBox(width: 12),
              Expanded(child: Text(title, style: Theme.of(context).textTheme.titleMedium)),
            ],
          ),
        ),
      ),
    );
  }
}
