# homebrew-tap

The [Homebrew](https://brew.sh) tap for my apps and tools. Each has one file
here, which tells Homebrew where to download it from. Its source, documents and
downloads are in its own repository.

| Name | What it does | Install |
|---|---|---|
| [tfii](https://github.com/TheScottBot/tfii), "The fuck is it?" | Finds the windows and browser tabs you already have open | Not yet: it comes with tfii's next release. Until then, [build it from its source](https://github.com/TheScottBot/tfii#installing-on-macos) |

Report a problem in the repository of the app it is about. For tfii, that is
[its issues](https://github.com/TheScottBot/tfii/issues), or
[its private form](https://github.com/TheScottBot/tfii/security/advisories/new)
for a security problem.

## Adding one

- `Formula/NAME.rb` for a command line tool, or for anything with a setup step
- `Casks/NAME.rb` for an ordinary Mac app

It then installs with `brew install thescottbot/tap/NAME`.

The files here are under the [MIT licence](LICENSE).
