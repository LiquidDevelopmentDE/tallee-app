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

## Commit Guidelines

We follow [Conventional Commits](https://www.conventionalcommits.org/en/v1.0.0/):

```
<type>[optional scope][!]: <description>

[optional body]

[optional footer(s)]
```

- **type** (required):
  - `feat`: new feature
  - `fix`: bug fix
  - `docs`: documentation only
  - `style`: formatting, no code change
  - `refactor`: code change that neither fixes a bug nor adds a feature
  - `perf`: performance improvement
  - `test`: adding or updating tests
  - `build`: build system or dependencies
  - `ci`: CI configuration
  - `chore`: other maintenance
  - `revert`: reverts a previous commit
- **scope** (optional): the affected area in parentheses, e.g. `feat(match result): …`
- **`!`** (optional): marks a breaking change, e.g. `feat(api)!: …`
- **description**: short summary in the imperative mood, no period at the end
- **body** (optional): more context, separated by a blank line
- **footer** (optional): `token: value` lines, e.g. `Refs: #693`, or `BREAKING CHANGE: <description>`

Examples:

- `feat(match result): add option to edit a saved result`
- `fix(statistics): correct win rate calculation for teams`
- `refactor(statistics)!: change structure of player stats`

### Git hooks

To automatically check and apply the commit rules, you can use the git hooks in the .githooks directory.

- `commit-msg`: Checks the commit format.
- `prepare-commit-msg`: Adds `Refs: #<issue>` to the commit footer.

To enable the hooks, clone them to your local `.git/hooks` directory:

```
git config core.hooksPath .githooks
```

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
