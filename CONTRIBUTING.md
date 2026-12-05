# Contributing

## Code of Conduct

`<insert link to code of conduct here>`

## Code Style

`<insert styling guidelines here>`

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

- `check-commit-msg`: Checks the commit format.
- `prepare-commit-msg`: Adds `Refs: #<issue>` to the commit footer.

To enable the hooks, clone them to your local `.git/hooks` directory:

```
git config core.hooksPath .githooks
```

## Repository structure

`<insert folder structure and explanation here>`
