# Contributing

## Code of Conduct

`<insert link to code of conduct here>`

## Code Style

`<insert styling guidelines here>`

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
