# Homebrew tap

Homebrew packages for [FramePeek](https://github.com/oscnord/FramePeek), a macOS app for inspecting video and audio files.

```bash
# The app
brew install --cask oscnord/tap/framepeek

# The command line tool and MCP server
brew install oscnord/tap/framepeek-cli
```

Both need macOS 15.2 or later.

A daily job picks up new FramePeek releases. To do it right after a release, run the CI workflow by hand:

```bash
gh workflow run ci.yml --repo oscnord/homebrew-tap
```
