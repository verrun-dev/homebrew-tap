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

Remove with `brew uninstall verrun`.

The formula installs [Verrun 0.3.1 (preview)](https://github.com/verrun-dev/verrun/releases/tag/v0.3.1) from the release source archive using Homebrew's `python@3.13`. Verrun uses the Python standard library only.

## What's new in 0.3

- Before the first model call, one check says whether a verified commit can be made: ready, blocked or unknown. A working tree that could not be read stops the run and is never taken for a clean one.
- When an automatic run stops on your own uncommitted files, fix them and answer `r` to have the check made again, or `p` to go on with a verified patch. Nothing is registered twice and no model is called.
- `refine` says why a recorded suggestion was not reused, and `verrun report` shows the stops and the reuse of each task.

If you have open tasks, review the [changelog](https://github.com/verrun-dev/verrun/blob/v0.3.1/CHANGELOG.md) and run `verrun approve ID --baseline` for each one. Guarded engine modules changed. At the stop on blocking files, the answer `y` no longer selects the patch: answer `p`.

0.3.1 corrects three faults in that stop in 0.3.0: it no longer pins the default pipeline to the task, it leaves the rest of a saved task state alone, and a repository with no commit yet is not offered a patch.

## Before the first task

You need macOS or Linux and Git. For a hosted provider, sign in to one of these CLIs. The [guide](https://github.com/verrun-dev/verrun/blob/v0.3.1/docs/guide.md) also covers local models.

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
- [Guide](https://github.com/verrun-dev/verrun/blob/main/docs/guide.md): every command, approval and setting.
- [Changelog](https://github.com/verrun-dev/verrun/blob/main/CHANGELOG.md): what changed in each release, and how to upgrade.
- [Issues](https://github.com/verrun-dev/verrun/issues): tell us where it stopped.

Verrun is a preview, used so far by its author only. License: [Apache 2.0](https://github.com/verrun-dev/verrun/blob/main/LICENSE).
