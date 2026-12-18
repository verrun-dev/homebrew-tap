# verrun-dev/homebrew-tap

Homebrew formula for [Verrun](https://github.com/verrun-dev/verrun).

**Describe a change in one sentence. Get back a tested, reviewed commit on its own branch.**

Verrun (Verified Run) is a command-line tool that puts the AI coding CLI you already subscribe to through a fixed process: agree on the scope, write the tests, make the change, run your own build, review the result. The models propose. Verrun decides what they may change, runs the checks itself, and stops when it needs you. It never merges or pushes.

## Install

```sh
brew install verrun-dev/tap/verrun
verrun --version
```

Upgrade with `brew upgrade verrun`, remove with `brew uninstall verrun`.

The formula installs [Verrun 0.1.7 (preview)](https://github.com/verrun-dev/verrun/releases/tag/v0.1.7) from its GitHub source archive using Homebrew's `python@3.13`. This release can regenerate declared files from project commands and shows those files in the reviewed diff. Verrun uses the Python standard library only, so nothing else is installed.

## Before the first task

You need macOS or Linux, Git, and one AI subscription with its CLI signed in:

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

Verrun asks before every model call and shows you the scope and the result to approve. When it is done, the change is one commit on the branch `verrun/F001`, and merging it is yours. `verrun doctor` shows what is installed and what is missing.

## More

- [README](https://github.com/verrun-dev/verrun#readme): how it works, with diagrams of the flow and the parts.
- [Guide](https://github.com/verrun-dev/verrun/blob/main/docs/guide.md): every command, approval and setting.
- [Changelog](https://github.com/verrun-dev/verrun/blob/main/CHANGELOG.md): what changed in each release, and how to upgrade.
- [Issues](https://github.com/verrun-dev/verrun/issues): tell us where it stopped.

Verrun is a preview, used so far by its author only. License: [Apache 2.0](https://github.com/verrun-dev/verrun/blob/main/LICENSE).
