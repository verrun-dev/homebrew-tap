# verrun-dev/homebrew-tap

Homebrew formula for [Verrun](https://github.com/verrun-dev/verrun).

**Describe a change in one sentence. Get back a tested, reviewed commit on its own branch.**

Verrun (Verified Run) is a command-line tool that puts the AI coding CLI you already subscribe to through a fixed process: agree on the scope, write the tests, make the change, run your own build, review the result. The models propose. Verrun decides what they may change, runs the checks itself, and stops when it needs you. It never merges or pushes.

## Install

```sh
brew install verrun-dev/tap/verrun
verrun --version
```

For an existing installation, update the tap and check the installed version.

```sh
brew update
brew upgrade verrun-dev/tap/verrun
verrun --version
```

If you have several copies installed, run `"$(brew --prefix)/bin/verrun" --version` to check the Homebrew copy. Expect `verrun 0.5.0b1`.

Remove with `brew uninstall verrun`.

The formula installs [Verrun 0.5.0 beta 1](https://github.com/verrun-dev/verrun/releases/tag/v0.5.0b1) from the release source archive using Homebrew's `python@3.13`. Verrun uses the Python standard library only.

## What's new in 0.5.0 beta 1

- Let `--auto` handle technical plan revisions and independent reviews within the approved scope and call limit.
- Verify an approved change to an existing test assertion against its original passing result.
- Check Java and Kotlin test methods in the correct module, including integration tests.
- Inspect progress with `verrun status F001 --json` or preview pending work with `verrun run-all --dry-run --json`.

The approval rules changed. Check [the release notes](https://github.com/verrun-dev/verrun/blob/v0.5.0b1/CHANGELOG.md#050b1-beta-1-2026-12-29) and run `verrun status ID` for each open task before renewing approvals. An interrupted model call counts against the limit. Only the owner can confirm the next call with `verrun resume ID` in an interactive terminal.

## Before the first task

You need macOS or Linux and Git. For a hosted provider, sign in to one of these CLIs. The [guide](https://github.com/verrun-dev/verrun/blob/v0.5.0b1/docs/guide.md) also covers local models.

| Subscription | CLI | Sign in |
| --- | --- | --- |
| ChatGPT | `codex` | `codex login`, and choose ChatGPT |
| Claude | `claude` | `claude auth login --claudeai` |
| Google | `agy` | open `agy` and sign in with Google |

## Quick start

```sh
cd ~/git/my-project      # a Git repository built with Maven, the Gradle wrapper or Python unittest
verrun init              # finds your build and test commands, then sets up your provider
verrun check             # runs your build the way a task would; no model is called
verrun new bug "Describe a small bug and how to reproduce it"
```

Review the proposed scope and approve the final result. Verrun can deliver a verified patch or a local branch for you to merge. `verrun doctor` shows what is installed and what is missing.

To delegate routine approvals, add `--auto` to `verrun new`. The first prompt shows the build permissions and call budget. Verrun stops for owner decisions, including changes to existing test lines or an expanded scope.

## More

- [README](https://github.com/verrun-dev/verrun#readme): how it works, with diagrams of the flow and the parts.
- [Guide for 0.5.0b1](https://github.com/verrun-dev/verrun/blob/v0.5.0b1/docs/guide.md) covers commands, approvals and settings in the installed release.
- [Changelog](https://github.com/verrun-dev/verrun/blob/main/CHANGELOG.md): what changed in each release, and how to upgrade.
- [Issues](https://github.com/verrun-dev/verrun/issues): tell us where it stopped.

Verrun is in beta. License: [Apache 2.0](https://github.com/verrun-dev/verrun/blob/main/LICENSE).
