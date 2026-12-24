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

If you have several copies installed, run `"$(brew --prefix)/bin/verrun" --version` to check the Homebrew copy. Expect `verrun 0.3.2`.

Remove with `brew uninstall verrun`.

The formula installs [Verrun 0.3.2 (preview)](https://github.com/verrun-dev/verrun/releases/tag/v0.3.2) from the release source archive using Homebrew's `python@3.13`. Verrun uses the Python standard library only.

## What's new in 0.3.2

- See the current step, remaining work, started model calls, active time and reported tokens as an interactive task progresses.
- Resume an automatic run without losing your choice of a patch. Verrun checks the saved approval, review and test evidence before recommending the patch.
- Detect conflicting test report paths before a build. A new Liquibase changeSet also needs approval if it runs destructive SQL from an existing script.

If you have open tasks with a saved baseline, review the [changes to verification](https://github.com/verrun-dev/verrun/blob/v0.3.2/CHANGELOG.md#032-preview-2026-12-23) and renew each approval with `verrun approve ID --baseline`.

## Changes on main after 0.3.2

The formula above still installs the 0.3.2 release. The [development changelog](https://github.com/verrun-dev/verrun/blob/main/CHANGELOG.md#unreleased) covers later work in the source repository.

- [PostgreSQL checks](https://github.com/verrun-dev/verrun/blob/main/docs/guide.md#checking-the-postgresql-version) can require an exact server version reported by the integration runner.
- [Source dependencies](https://github.com/verrun-dev/verrun/blob/main/docs/controller.md#offline-batch-checks) can tolerate additional release notes in an automatically included changelog. Approved source and existing notes remain protected.
- [Cross-module RED](https://github.com/verrun-dev/verrun/blob/main/docs/guide.md#red-across-modules) can check one failing unit class and require new integration methods from other modules in the same reviewed task.

Review and renew open baseline approvals when moving to an engine with these changes.

## Before the first task

You need macOS or Linux and Git. For a hosted provider, sign in to one of these CLIs. The [guide](https://github.com/verrun-dev/verrun/blob/v0.3.2/docs/guide.md) also covers local models.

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

Know the change already? `verrun new` takes one sentence. Want a first task found for you? `verrun suggest` proposes up to three small ones with one model call. To let one command answer the approvals, add `--auto`; it asks once before the first check or model call, and it stops before any model call when your uncommitted files would prevent a verified commit.

## More

- [README](https://github.com/verrun-dev/verrun#readme): how it works, with diagrams of the flow and the parts.
- [Guide for 0.3.2](https://github.com/verrun-dev/verrun/blob/v0.3.2/docs/guide.md) covers commands, approvals and settings in the installed release.
- [Changelog](https://github.com/verrun-dev/verrun/blob/main/CHANGELOG.md): what changed in each release, and how to upgrade.
- [Issues](https://github.com/verrun-dev/verrun/issues): tell us where it stopped.

Verrun is a preview, used so far by its author only. License: [Apache 2.0](https://github.com/verrun-dev/verrun/blob/main/LICENSE).
