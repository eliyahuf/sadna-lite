# Sadna Lite

One chat window for **Claude** and **ChatGPT** together, on your own computer, with your own accounts.

## Download

[⬇️ Download SadnaLite.exe (Windows)](https://github.com/eliyahuf/sadna-lite/releases/latest/download/SadnaLite.exe)

Open it. Nothing to unzip. The first time, it:

1. Checks what's missing (Node.js, Git, Claude Code, ChatGPT's Codex) and **asks you** before installing it. Windows may also ask you to allow each one.
2. Opens the sign-in pages for Claude and ChatGPT, so you sign in with your own accounts.
3. Offers to add Sadna Lite to your computer, with a **Sadna Lite** shortcut on your Desktop.
4. Opens Sadna Lite in your browser.

If Windows says "Windows protected your PC", that's because the app isn't signed: click **More info**, then **Run anyway**.

To update, download the new version and open it: it replaces the copy on your computer.

### Or with one PowerShell command

Open **PowerShell** (Start menu → type "PowerShell") and paste:

```powershell
irm https://raw.githubusercontent.com/eliyahuf/sadna-lite/main/install.ps1 | iex
```

It does the same steps without the questions. You can [read the script](install.ps1) first.

### Or by hand

#### Before you start (once)

1. Install **Node.js** from [nodejs.org](https://nodejs.org) and **Git for Windows** from [git-scm.com](https://git-scm.com/download/win) (Claude Code needs it on Windows).
2. Install **Claude Code** from [claude.com/download](https://claude.com/download), or in a terminal:
   ```
   npm install -g @anthropic-ai/claude-code
   ```
   Then run `claude` once and sign in with your account.
3. Install **ChatGPT (Codex)** in a terminal:
   ```
   npm install -g @openai/codex
   ```
   Then run `codex login` and sign in with your ChatGPT account.

#### Run it

1. Open `SadnaLite.exe`.
2. A black window opens (keep it open while you use the app), and Sadna Lite opens in your browser. Opening it again just opens the page again.
3. If Windows says "Windows protected your PC", that's because the app isn't signed: click **More info**, then **Run anyway**.

If Claude or ChatGPT isn't installed or signed in yet, open **Settings → Agents**: it shows which one, with an **Install** or **Sign in** button.

## Use it

- **Chat**: send a message to Claude, to ChatGPT, or to Auto, which picks one for you.
- **Both**: Claude and ChatGPT answer the same message, side by side.
- **Attach** pictures, videos and files (the clip button, or drag them in). Agents read them from your computer.
- **Make a picture**: the picture button → Picture, then describe it. ChatGPT draws it.
- **Deep research**: the same button → Deep research, for questions that need several rounds of searching.
- **Memory**: Sadna Lite remembers what you worked on and what you like, on your computer, so new chats already know you. See and edit it under Memory.
- **Skills**: Claude Code skills you've installed are picked up and used when a message needs one.
- **Undo**: every file the agents change can be put back with one click.

## Privacy

Everything stays on your computer. Chats, memory and settings are saved in `%APPDATA%\Sadna Lite`, and files in the `SadnaLite` folder in your user folder. Every install starts fresh and empty. Sadna Lite never sees or stores a password: Claude and ChatGPT sign in through their own official apps.
