# homebrew-tap

Homebrew tap for [tm-gatus](https://github.com/chmac/tm-gatus), a macOS CLI that checks Time Machine status and reports it to Gatus.

## Install

```sh
brew install chmac/tap/tm-gatus
```

Then follow the instructions `brew` prints (`tm-gatus init`, then `tm-gatus install`). Run `tm-gatus disable` before `brew uninstall tm-gatus` so the hourly launch agent is removed.

## Upgrade

```sh
brew update && brew upgrade tm-gatus
```

## How updates work

The tap pulls; the tm-gatus repo knows nothing about it. A scheduled GitHub Actions workflow (`.github/workflows/update.yml`) runs daily, looks up the latest tm-gatus release, and regenerates `Formula/tm-gatus.rb` from the release's `SHA256SUMS`. If anything changed it commits `tm-gatus <tag>` to the default branch. It uses only the workflow's built-in token: no secrets or PATs.

**GitHub disables scheduled workflows after 60 days without repo activity.** So after publishing a tm-gatus release, open the Actions tab of this repo, choose "update" and click **Run workflow**. That picks up the release immediately, and it is also how to re-enable the schedule if it has been disabled.
