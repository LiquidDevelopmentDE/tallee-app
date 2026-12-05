# Contributing

## Code of Conduct

`<insert link to code of conduct here>`

## Code Style

`<insert styling guidelines here>`

## Branch Guidelines

Branch names follow the pattern `<type>/<issue>-<short-description>`:

```
feature/123-new-ruleset
```

- **type**: matches the issue's `Type/…` label:
  - `bug`: defects in existing functionality
  - `dependencies`: dependency updates
  - `documentation`: READMEs, code comments, guides
  - `enhancement`: improvements to existing features
  - `feature`: new functionality
  - `hotfix`: urgent fixes for production
  - `refactoring`: refactoring without new functionality
  - `setup`: project configuration, tooling, infrastructure
  - `testing`: tests
- **issue** (optional): the issue number; the branch is then linked to the issue automatically
- **short-description**: lowercase ASCII letters (a-z), digits and hyphens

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

## Git hooks

The `.githooks` directory contains hooks that check and apply these guidelines locally:

- `commit-msg`: checks the commit message format
- `prepare-commit-msg`: adds `Refs: #<issue>` to the commit footer, based on the branch name
- `pre-push`: checks the branch name when pushing a new branch

To enable the hooks, point git to this directory once per clone:

```
git config core.hooksPath .githooks
```

## Repository structure

`<insert folder structure and explanation here>`
