# Maintaining the tap

## Package types

- A **formula** builds or installs command-line software and libraries. Formula
  definitions live in `Formula/<name>.rb`.
- A **cask** installs prebuilt macOS applications and other binary artifacts.
  Cask definitions live in `Casks/<name>.rb`.

## Information needed for a project

Provide the following when adding a package:

1. The project repository or homepage.
2. The package name and a short description.
3. The current stable version and release URL.
4. Whether releases contain source code or prebuilt artifacts.
5. Supported operating systems and CPU architectures.
6. The build and install commands, if building from source.
7. Runtime and build dependencies.
8. The executable, application, or files that should be installed.
9. A non-interactive command that verifies the installed package works.
10. The project's SPDX license identifier.

Tagged, immutable releases are strongly preferred. Every downloaded artifact
must have a SHA-256 checksum.

## Validate a formula

Replace `<formula>` with the formula name:

```sh
brew style Aspenini/tap/<formula>
brew audit --strict Aspenini/tap/<formula>
brew install --build-from-source Aspenini/tap/<formula>
brew test Aspenini/tap/<formula>
brew uninstall <formula>
```

For casks, use `brew audit --cask --strict Aspenini/tap/<cask>` and test the
installation with `brew install --cask Aspenini/tap/<cask>`.

## Updating a release

Update the release URL and SHA-256 checksum in the package definition, then run
the validation commands above. Do not reuse a checksum from a previous release.

Users receive tap updates through `brew update` and install newer package
versions through `brew upgrade`.

The `Bump packages` workflow checks supported packages for new versions daily
and opens update pull requests through Homebrew's official `bump-packages`
action. It requires a repository Actions secret named `HOMEBREW_TAP_TOKEN`
containing a GitHub token with permission to write repository contents and pull
requests.

## Pull requests and bottles

The `brew test-bot` workflow validates pull requests on macOS and Linux and
builds bottle artifacts for formulae where possible. Once a pull request is
green and reviewed, run the `brew pr-pull` workflow with its pull request number
and reviewed head commit SHA. That workflow publishes the bottles and merges the
resulting bottle metadata into the default branch.
