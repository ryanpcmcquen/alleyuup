# Changelog

## 1.7.1

- Fix `--check` dispatch so its git fetch helper is available before the check runs.
- Stabilize the offline version-check fixture by setting the bare test remote's default branch.

## 1.7.0

- `alleyuup --check` reports the latest semantic release and local/remote commit counts.
- Homebrew formula caveats explain setup and the optional weekly schedule; tests verify Homebrew management.
- CI installer smoke test clones the checked-out revision instead of the public default branch.
- Homebrew tap CI runs strict audit, style, and formula installation/tests.

## 1.6.5

- `dots schedule` now uses the resolved `alleyuup` path, so Homebrew-only installs get a working launchd job.
- `dots link` seeds `alleyuup.conf` via the resolved binary instead of assuming `~/bin/alleyuup`.
- `dots doctor` recognizes Homebrew installs (scripts and completions) instead of reporting them as unlinked.
- `alleyuup --check` reports Homebrew outdated status.

## 1.6.4

- `dots` reports `(Homebrew)` and refuses to treat the Homebrew prefix as a tools clone.

## 1.6.3

- Fix Homebrew installs treating `/opt/homebrew` (itself a git repo) as the tools repo.
- Report `(Homebrew)` as the version source instead of a git revision.

## 1.6.2

- Add a Homebrew formula (`brew install ryanpcmcquen/tap/alleyuup`) and skip self-update when managed by Homebrew.
- Respect `NO_COLOR` and disable colors when stdout is not a TTY, so logs stay plain.
- Add `--json` for a machine-readable run summary (human output moves to stderr).
- Make `dots schedule` accept `--day` and `--hour` (`dots schedule install --day WED --hour 3`).
- `alleyuup --check` reports `git describe` and the latest tag.
- CI: add an `install.sh` smoke test and `actionlint`.

## 1.6.1

- Relicense under ISC (matching Scribe and Flint).

## 1.6.0

- First release as a GitHub repository: `bin/`, `completions/`, `tests/`, LICENSE, and CI.
- Public history scrubbed of machine identifiers and personal email addresses.

## 1.5.0

- Whole-run watchdog, per-operation network timeouts, and stale-lock reclamation.
- `dots doctor`, `dots restore`, `dots schedule`, and a sandboxed test suite.
