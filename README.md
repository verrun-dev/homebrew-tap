# verrun-dev/homebrew-tap

Homebrew formula for [Verrun](https://github.com/verrun-dev/verrun).

**Turn a feature request into a Git branch you can inspect.**

Verrun (Verified Run) works in a copy of your repository. It asks coding agents for changes, runs your build and checks the test reports before delivering a local branch. You decide when to merge or push.

## Install on macOS or Linux

```sh
brew install verrun-dev/tap/verrun
verrun --version
```

The formula installs [Verrun 0.8.0 beta 8](https://github.com/verrun-dev/verrun/releases/tag/v0.8.0b8)
with Homebrew's `python@3.13`. If you have multiple installations, check the Homebrew copy with
`"$(brew --prefix)/bin/verrun" --version`. Expect `verrun 0.8.0b8`.

If Homebrew asks for trust, review [the formula](Formula/verrun.rb) first. If you trust it,
you can authorize just this formula with `brew trust --formula verrun-dev/tap/verrun`
and repeat the install.

## Upgrade

Finish active runs on the previous version and back up `.verrun/local/` privately.
Beta 8 can require fresh approval. For open tasks, [check the upgrade steps](https://github.com/verrun-dev/verrun/blob/v0.8.0b8/README.md#upgrading-with-open-tasks) first.

```sh
brew update
brew upgrade verrun-dev/tap/verrun
```

If a Maven dependency stops RED with `No tests were executed!`, run `verrun init --review-checks` after finishing open tasks. Review any proposed filter before saving it.

To uninstall, run `brew uninstall verrun`.

## Before the first task

Use a trusted Git repository with its build tools installed. Project checks can run generated code with your account's permissions. For a hosted provider, sign in to one of these CLIs. The [guide](https://github.com/verrun-dev/verrun/blob/v0.8.0b8/docs/guide.md) also covers local models.

| Subscription | CLI | Sign in |
| --- | --- | --- |
| ChatGPT | `codex` | `codex login`, and choose ChatGPT |
| Claude | `claude` | `claude auth login --claudeai` |
| Google | `agy` | open `agy` and sign in with Google |

## Try a change

From the repository root in an interactive terminal, describe one change.

```sh
verrun feature "Reject negative prices and allow zero"
```

Verrun offers setup if needed. Review the build settings and commit the shared files it lists.
Review the proposed checks and model budget before continuing. For step-by-step approval,
use `verrun new feature` with the same description.

For a written brief, run `verrun feature SPEC.md` or `verrun refactor SPEC.md`.
Use `verrun status` in the original checkout to see progress. For a multi-part plan,
open the printed report after delivery to inspect the requirements, commits and reviews.
See [both Startlån examples](https://github.com/verrun-dev/verrun/blob/v0.8.0b8/docs/startlaan.md).

## More

- [README and walkthrough](https://github.com/verrun-dev/verrun/blob/v0.8.0b8/README.md)
- [Guide for 0.8.0b8](https://github.com/verrun-dev/verrun/blob/v0.8.0b8/docs/guide.md)
- [Changelog](https://github.com/verrun-dev/verrun/blob/v0.8.0b8/CHANGELOG.md)
- [Report an issue](https://github.com/verrun-dev/verrun/issues) without including credentials or private data.

Verrun is in beta. [Apache 2.0 license](https://github.com/verrun-dev/verrun/blob/v0.8.0b8/LICENSE).
