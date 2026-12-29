import 'package:abigotado_dev/src/l10n/gen/app_localizations.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

// ---------------------------------------------------------------------------
// Content guards over the localized strings, loaded without widgets.
//
// The site presents its author as an AI engineer / full-stack developer:
// `sub` and `pubspec_description` open with that role, and no line that states
// a role claims a team-lead job title. `rm_collab_staff` is not covered: it
// lists the work the author is open to, not a title held. `rm_domains` must
// not open with fintech, which is one domain among several.
// ---------------------------------------------------------------------------

/// The opening role each locale uses.
const _openingRole = {
  'en': 'AI engineer',
  'ru': 'AI-инженер',
  'es': 'Ingeniero de IA',
};

/// A team-lead job title in any of the three languages.
final _leadTitle = RegExp(
  r'team[\s-]?lead|tech(nical)?[\s-]?lead|тим-?лид|тех-?лид|líder',
  caseSensitive: false,
  unicode: true,
);

void main() {
  for (final MapEntry(key: code, value: role) in _openingRole.entries) {
    group('locale $code', () {
      testWidgets(
        'sub and pubspec_description open with the AI-engineer role',
        (
          tester,
        ) async {
          final l10n = await AppLocalizations.delegate.load(Locale(code));

          expect(l10n.sub, startsWith(role));
          expect(l10n.pubspec_description, startsWith(role));
        },
      );

      testWidgets('no role line claims a team-lead job title', (tester) async {
        final l10n = await AppLocalizations.delegate.load(Locale(code));
        final roleLines = {
          'sub': l10n.sub,
          'pubspec_description': l10n.pubspec_description,
          'rm_role': l10n.rm_role,
          'rm_exp1_role': l10n.rm_exp1_role,
          'rm_exp2_role': l10n.rm_exp2_role,
          'rm_exp3_role': l10n.rm_exp3_role,
          'rm_exp4_role': l10n.rm_exp4_role,
          'rm_exp5_role': l10n.rm_exp5_role,
          'rm_exp6_role': l10n.rm_exp6_role,
        };

        for (final MapEntry(:key, :value) in roleLines.entries) {
          expect(
            value,
            isNot(contains(_leadTitle)),
            reason: '$key ($code) must not claim a team-lead title',
          );
        }
      });

      testWidgets('rm_domains does not open with fintech', (tester) async {
        final l10n = await AppLocalizations.delegate.load(Locale(code));

        expect(
          l10n.rm_domains.trim().toLowerCase(),
          isNot(anyOf(startsWith('fintech'), startsWith('финтех'))),
          reason: 'fintech is one domain among several',
        );
      });
    });
  }
}
