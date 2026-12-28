import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../config/app_config.dart';
import '../../l10n/app_localizations.dart';
import '../theme/app_themes.dart';
import '../theme/palette.dart';
import '../widgets/page_body.dart';
import '../widgets/scale_safe.dart';

/// Opens a mail to the developer, with the version and language already in the
/// subject so a report never needs a second question.
Future<void> writeToUs(String language) => launchUrl(
  Uri(
    scheme: 'mailto',
    path: AppConfig.contactEmail,
    // Built by hand: queryParameters would write the spaces as plus signs.
    query:
        'subject=${Uri.encodeComponent('${AppConfig.appName} ${AppConfig.appVersion} ($language)')}',
  ),
);

/// Where the quotes, the music and the typefaces come from, and who owns what.
/// Lives in the app, not on the site, because the game is played offline.
class CreditsScreen extends StatelessWidget {
  const CreditsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final palette = Theme.of(context).extension<GamePalette>()!;

    Widget part(String title, List<Widget> children) => Padding(
      padding: const EdgeInsets.only(bottom: 26),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Semantics(
            header: true,
            child: Text(
              title,
              style: const TextStyle(
                fontFamily: AppThemes.quoteFont,
                fontSize: 21,
                fontVariations: [FontVariation('wght', 600)],
              ),
            ),
          ),
          const SizedBox(height: 8),
          ...children,
        ],
      ),
    );

    Widget text(String s) => Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Text(
        s,
        style: TextStyle(
          fontSize: 15,
          height: 1.5,
          color: palette.textSecondary,
        ),
      ),
    );

    return Scaffold(
      appBar: AppBar(title: Text(l10n.creditsTitle)),
      body: PageBody(
        child: ScaleSafe(
          child: ListView(
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 32),
            children: [
              part(l10n.creditsQuotesTitle, [
                text(l10n.creditsQuotesBody),
                text(l10n.creditsMistakeBody),
                OutlinedButton.icon(
                  onPressed: () => writeToUs(l10n.localeName),
                  icon: const Icon(Icons.mail_outline_rounded),
                  label: Text(l10n.writeToUs),
                ),
              ]),
              part(l10n.creditsMusicTitle, [text(l10n.creditsMusicBody)]),
              part(l10n.creditsFontsTitle, [text(l10n.creditsFontsBody)]),
              part(l10n.creditsCopyrightTitle, [
                text(l10n.creditsCopyrightBody),
                TextButton.icon(
                  onPressed: () => showLicensePage(
                    context: context,
                    applicationName: AppConfig.appName,
                    applicationVersion: AppConfig.appVersion,
                    applicationLegalese: '\u{00A9} 2026 Luminosus Studios',
                  ),
                  icon: const Icon(Icons.description_outlined),
                  label: Text(l10n.openSourceLicenses),
                ),
              ]),
            ],
          ),
        ),
      ),
    );
  }
}
