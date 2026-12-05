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

`<insert folder structure and explanation here>`
