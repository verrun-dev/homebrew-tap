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

If you have several copies installed, run `"$(brew --prefix)/bin/verrun" --version` to check the Homebrew copy. Expect `verrun 0.4.0`.

Remove with `brew uninstall verrun`.

The formula installs [Verrun 0.4.0 (preview)](https://github.com/verrun-dev/verrun/releases/tag/v0.4.0) from the release source archive using Homebrew's `python@3.13`. Verrun uses the Python standard library only.

## What's new in 0.4.0

- Start a Java or Kotlin Spring Boot service with Maven, an optional HTTP lookup and an optional PostgreSQL integration test.
- Define a task interactively with `verrun new --describe`. See why a correction was needed with `verrun report --stats`.
- Check which Python tests actually ran per file and match integration tests to JVM reports, including when a build resumes.
- Use `verrun serve --stdio --read-only` for local task summaries without granting approval rights.

The approval basis changed. Review the [verification changes](https://github.com/verrun-dev/verrun/blob/v0.4.0/CHANGELOG.md#040-preview-2026-12-26) and renew baseline approvals on open tasks before continuing. After an interrupted model call, only the owner can confirm the next call in an interactive terminal with `verrun resume ID`.

## Before the first task

You need macOS or Linux and Git. For a hosted provider, sign in to one of these CLIs. The [guide](https://github.com/verrun-dev/verrun/blob/v0.4.0/docs/guide.md) also covers local models.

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
- [Guide for 0.4.0](https://github.com/verrun-dev/verrun/blob/v0.4.0/docs/guide.md) covers commands, approvals and settings in the installed release.
- [Changelog](https://github.com/verrun-dev/verrun/blob/main/CHANGELOG.md): what changed in each release, and how to upgrade.
- [Issues](https://github.com/verrun-dev/verrun/issues): tell us where it stopped.

Verrun is a preview, used so far by its author only. License: [Apache 2.0](https://github.com/verrun-dev/verrun/blob/main/LICENSE).
