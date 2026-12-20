<h1 align="center">QA Browser</h1>

<p align="center"><b>A testing browser your AI can drive, safely.</b><br>
Free, for Mac and Windows. Works with Claude Code, Cursor, VS Code, Kiro and Codex through MCP.</p>

<p align="center">
  <a href="https://github.com/BekaEn/qa-browser-releases/releases/latest"><img alt="Latest version" src="https://img.shields.io/github/v/release/BekaEn/qa-browser-releases?label=version&color=fa673f"></a>
  <a href="https://github.com/BekaEn/qa-browser-releases/releases"><img alt="Downloads" src="https://img.shields.io/github/downloads/BekaEn/qa-browser-releases/total?color=fa673f"></a>
  <a href="https://github.com/BekaEn/qa-browser-releases/stargazers"><img alt="Stars" src="https://img.shields.io/github/stars/BekaEn/qa-browser-releases?color=fa673f"></a>
  <img alt="Mac and Windows" src="https://img.shields.io/badge/Mac%20%7C%20Windows-free-25271f">
</p>

<p align="center">
  <a href="https://browserqa.io/qa-browser/video"><img src="assets/demo.gif" alt="QA Browser: record a test, then see the page on a phone, a tablet and a desktop together" width="800"></a>
</p>

<p align="center">
  <a href="https://browserqa.io/qa-browser">Website</a> ·
  <a href="https://browserqa.io/qa-browser/video">85-second video</a> ·
  <a href="https://browserqa.io/qa-browser/ai-tools">Connect your AI tool</a> ·
  <a href="https://browserqa.io/qa-browser/security">Security</a> ·
  <a href="https://github.com/BekaEn/qa-browser-releases/releases">All versions</a>
</p>

## Install

**Mac**, from the terminal:

```bash
curl -fsSL https://raw.githubusercontent.com/BekaEn/qa-browser-releases/main/install.sh | sh
```

It picks the right build for your chip, checks Apple's signature and puts the app in Applications.
You can [read the script](install.sh) first: it is short.

**Mac**, with Homebrew:

```bash
brew tap bekaen/qa-browser https://github.com/BekaEn/qa-browser-releases
brew trust bekaen/qa-browser
brew install --cask qa-browser
```

On an older Homebrew the second line says "Unknown command". That is fine: go on to the third.

**Windows**, from PowerShell:

```powershell
curl.exe -L -o "$env:TEMP\QA-Browser-Setup.exe" https://github.com/BekaEn/qa-browser-releases/releases/latest/download/QA-Browser-Setup.exe; & "$env:TEMP\QA-Browser-Setup.exe"
```

**Or download the file:**

| Computer | File |
| --- | --- |
| Mac with Apple chip | [QA-Browser-mac-arm64.dmg](https://github.com/BekaEn/qa-browser-releases/releases/latest/download/QA-Browser-mac-arm64.dmg) |
| Mac with Intel chip | [QA-Browser-mac-x64.dmg](https://github.com/BekaEn/qa-browser-releases/releases/latest/download/QA-Browser-mac-x64.dmg) |
| Windows 10 and 11 | [QA-Browser-Setup.exe](https://github.com/BekaEn/qa-browser-releases/releases/latest/download/QA-Browser-Setup.exe) |

The Mac apps are signed and notarized by Apple. The Windows app is not signed yet: on Windows select
**More info**, then **Run anyway**.

## Let your AI test in it

1. Open QA Browser, go to **Settings**, then **AI tools**.
2. Switch on **Let AI tools connect**. It is off by default.
3. Pick your tool and press **Copy**. Paste it into your tool. For Claude Code it looks like this:

```bash
claude mcp add --transport http qa-browser http://127.0.0.1:PORT/mcp --header "Authorization: Bearer TOKEN"
```

4. Ask your AI: *"List my tabs in QA Browser."* If it answers, you are connected.

Then give it real work:

> Open our staging checkout, add two items, pay with the test card, and tell me every error you see.

> Run the sign-up flow 10 times and tell me if it is flaky.

> Compare this page with the Figma design and list what is different.

Setup for every tool: [browserqa.io/qa-browser/ai-tools](https://browserqa.io/qa-browser/ai-tools)

## What makes it different

**The AI works where you can see it.** It drives the same window you look at, so you watch every
click. It reads short page summaries, not screenshots, so it is fast and cheap.

**You stay in control.**
- The AI asks before it touches each site.
- Sites that look live stay read-only unless you allow more.
- Passwords and secrets are hidden from the AI. It can sign in with a saved login without seeing it.
- The connection only works on your own computer.

**It finds the cause, not just the failure.** Console errors, failed requests and slow requests
are counted on every page, with what happened just before each one.

## What is inside

| For you | For your AI |
| --- | --- |
| Record clicks and typing, get a Playwright test | Click, type and check results by text, role or test id |
| Phone, tablet and desktop side by side, scrolling together | Run a flow many times to catch flaky behaviour |
| Slow network, offline, failing API calls, fresh visit | Mock API answers and break things on purpose |
| Saved environments: live, staging, local | Save a baseline, then see what changed |
| Report a bug to Jira with steps and a screenshot | Compare a page with its Figma design |
| Chrome DevTools under every page | Export what it did as a Playwright test |

Not sure when to use this and when to use Playwright? Use both:
[an honest comparison](https://browserqa.io/qa-browser/vs-playwright).

## Found a bug? Have an idea?

[Open an issue](https://github.com/BekaEn/qa-browser-releases/issues/new/choose). Tell us the
version and your computer. Please remove passwords and tokens from logs first.

If QA Browser saves you time, a ⭐ helps other testers find it. Press **Watch**, then **Custom**,
then **Releases** to hear about new versions.

## About this repository

QA Browser is free. Its source code is not public. This repository holds the installers, the
install script, the Homebrew cask and the issues. What changed in each version is on the
[releases page](https://github.com/BekaEn/qa-browser-releases/releases).
