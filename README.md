# verrun-dev/homebrew-tap

Homebrew formula for [Verrun](https://github.com/verrun-dev/verrun).

**Turn a feature request into a Git branch you can inspect.**

Verrun (Verified Run) works in a copy of your repository. It asks coding agents for changes, runs your build and checks the test reports before delivering a local branch. You decide when to merge or push.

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

If you have several copies installed, run `"$(brew --prefix)/bin/verrun" --version` to check the Homebrew copy. Expect `verrun 0.8.0b2`.

Remove with `brew uninstall verrun`.

The formula installs [Verrun 0.8.0 beta 2](https://github.com/verrun-dev/verrun/releases/tag/v0.8.0b2) from the release source archive using Homebrew's `python@3.13`. Verrun uses the Python standard library only.

## What's new in 0.8.0 beta 2

- Use `verrun refactor SPEC.md` to describe what to move and what must stay the same. Use `verrun feature SPEC.md` to build something new.
- Keep numbered milestones in order and check dependencies between parts before implementation.
- Save a committed acceptance check once per checkout with `verrun config acceptance acceptance/check.py`. The setting applies to managed plans.
- Continue the only unfinished plan with `verrun feature --resume`. Specify its key if several plans match.

The [terminal walkthrough](https://github.com/verrun-dev/verrun/blob/v0.8.0b2/README.md#see-it-in-action) shows how to resume an interrupted feature and inspect a refactoring across six Maven modules.

**Before upgrading**, finish active runs and back up `.verrun/local/` privately. The [approval rules changed](https://github.com/verrun-dev/verrun/blob/v0.8.0b2/CHANGELOG.md#080b2-beta-2-2026-12-30). Check `verrun status ID` before renewing an open task's approval.

## Before the first task

You need macOS or Linux and Git. For a hosted provider, sign in to one of these CLIs. The [guide](https://github.com/verrun-dev/verrun/blob/v0.8.0b2/docs/guide.md) also covers local models.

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
verrun feature "Reject negative prices and allow zero" --auto
```

For a written brief, use `verrun feature SPEC.md` instead. Run `verrun doctor` to check your setup.

The first prompt shows build permissions and the call budget. With `--auto`, Verrun handles routine approvals within your project rules. Omit it for step-by-step approval.

## More

- [README](https://github.com/verrun-dev/verrun#readme): how it works, with diagrams of the flow and the parts.
- [Guide for 0.8.0b2](https://github.com/verrun-dev/verrun/blob/v0.8.0b2/docs/guide.md) covers commands, approvals and settings in the installed release.
- [Changelog](https://github.com/verrun-dev/verrun/blob/main/CHANGELOG.md): what changed in each release, and how to upgrade.
- [Issues](https://github.com/verrun-dev/verrun/issues): tell us where it stopped.

Verrun is in beta. License: [Apache 2.0](https://github.com/verrun-dev/verrun/blob/main/LICENSE).
