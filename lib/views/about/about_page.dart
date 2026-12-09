import 'package:flutter/material.dart';

import 'package:zlt_x28/l10n/app_localizations.dart';

class AboutPage extends StatelessWidget {
  const AboutPage({super.key});

  static const String appVersion = '1.0.0+1';
  static const String packageId = 'com.arashz4.zlt_x28';
  static const String developerName = 'Arash Zare';
  static const String defaultRouterHost = '192.168.70.1';

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    final features = <String>[
      t.featureLogin,
      t.featureStatus,
      t.featureNetwork,
      t.featureWifi,
      t.featureSms,
      t.featureRadio,
      t.featureAdvanced,
    ];

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Card(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    CircleAvatar(
                      radius: 28,
                      backgroundColor: Theme.of(context).colorScheme.primaryContainer,
                      child: Icon(
                        Icons.router,
                        color: Theme.of(context).colorScheme.onPrimaryContainer,
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            t.appTitle,
                            style: Theme.of(context).textTheme.headlineSmall,
                          ),
                          const SizedBox(height: 4),
                          Text(t.aboutSubtitle),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Text(t.aboutDescription),
              ],
            ),
          ),
        ),
        const SizedBox(height: 12),
        Card(
          child: Column(
            children: [
              ListTile(
                leading: const Icon(Icons.info_outline),
                title: Text(t.appName),
                subtitle: Text(t.appTitle),
              ),
              const Divider(height: 1),
              ListTile(
                leading: const Icon(Icons.tag),
                title: Text(t.version),
                subtitle: const Text(appVersion),
              ),
              const Divider(height: 1),
              ListTile(
                leading: const Icon(Icons.inventory_2_outlined),
                title: Text(t.packageId),
                subtitle: const Text(packageId),
              ),
              const Divider(height: 1),
              ListTile(
                leading: const Icon(Icons.person_outline),
                title: Text(t.developer),
                subtitle: const Text(developerName),
              ),
              const Divider(height: 1),
              ListTile(
                leading: const Icon(Icons.lan_outlined),
                title: Text(t.websiteHost),
                subtitle: const Text(defaultRouterHost),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  t.features,
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const SizedBox(height: 12),
                for (final feature in features)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Padding(
                          padding: EdgeInsets.only(top: 2),
                          child: Icon(Icons.check_circle_outline, size: 18),
                        ),
                        const SizedBox(width: 8),
                        Expanded(child: Text(feature)),
                      ],
                    ),
                  ),
                const SizedBox(height: 8),
                Text(
                  t.openSourceNote,
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
