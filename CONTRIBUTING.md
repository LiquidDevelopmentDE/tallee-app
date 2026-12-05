# Contributing

## Code of Conduct

`<insert link to code of conduct here>`

## Code Style

We follow [Effective Dart](https://dart.dev/effective-dart) and the
[Flutter style guide](https://github.com/flutter/flutter/blob/main/docs/contributing/Style-guide-for-Flutter-repo.md).

Lint rules are defined in `analysis_options.yaml`. Format code with `dart format`
and make sure `flutter analyze` reports no issues.

### Project-specific rules

- Use package imports (`package:tallee/...`) instead of relative imports.
- Group constants in a class by topic, e.g. `AppIcons.group` or `InputLimits.playerName`.
- Access the database only through DAOs.
- Use the project's extensions, (lib/core/extensions)
- Report unexpected errors to Sentry with `Sentry.captureException`.

## Repository structure

```
lib/
├── core/            # App-wide basics: constants, enums, extensions, theme
├── data/
│   ├── db/          # Drift database and table definitions
│   ├── dao/         # Database access (queries per entity)
│   ├── models/      # Domain models
│   ├── dto/         # Data transfer objects
│   └── statistics/  # Statistic calculations
├── l10n/            # Translations (.arb files) and generated localizations
├── presentation/
│   ├── views/       # Screens, grouped by feature & navigation flow
│   ├── widgets/     # Reusable UI components
│   └── utils/       # UI helpers
├── services/        # Encapsulated logic for specific tasks (e.g. sharing, local preferences) 
├── state/           # State Management
└── main.dart
test/                # Tests, mirroring the lib/ structure
drift_schemas/       # Exported database schema versions for migrations
artefacts/           # Images / texts used in READMEs oder documentation
```

Generated code (e.g. `*.g.dart`, `lib/l10n/generated/`) is created with `build_runner`/`flutter gen-l10n` and must not
be edited by hand.
