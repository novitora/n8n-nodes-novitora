# Contributing

Bug reports and pull requests are welcome. For anything larger than a fix, open an issue first so we can agree on the approach.

Run `npm run lint`, `npm test` and `npm run build` before a pull request; the checks run the same. Tests run without a key and without the internet.

n8n verifies this package, so its rules hold here: no runtime dependencies, no environment variables or files of the machine, everything in English. `test/package.test.mjs` checks the ones about `package.json`.

## Commits and releases

Titles of pull requests follow [Conventional Commits](https://www.conventionalcommits.org/); the title becomes the commit on `main`.

A release is a tag `v<version>` on a commit of `main`, the same version as in `package.json`. The tag cannot be moved or deleted afterwards. GitHub Actions checks and packs the commit again and publishes it on npm with provenance (`.github/workflows/publish.yml`).
