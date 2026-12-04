# Sadna Lite installer for Windows.
# Installs what Sadna Lite needs (Node.js, Git, Claude Code, ChatGPT's Codex), then Sadna Lite itself,
# puts a shortcut on the Desktop, helps you sign in, and opens it. Safe to run again: it skips what's there
# and updates Sadna Lite.
#
#   irm https://raw.githubusercontent.com/eliyahuf/sadna-lite/main/install.ps1 | iex

function Install-SadnaLite {
  # Continue, not Stop: in Windows PowerShell 5.1 a tool that only prints a warning would stop everything.
  # The steps that must work say -ErrorAction Stop themselves.
  $ErrorActionPreference = "Continue"
  $ProgressPreference = "SilentlyContinue"   # makes downloads much faster in Windows PowerShell
  [Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12

  function Step($t) { Write-Host "`n==> $t" -ForegroundColor Cyan }
  function Ok($t) { Write-Host "    $t" -ForegroundColor Green }
  function Has($c) { [bool](Get-Command $c -ErrorAction SilentlyContinue) }
  # the .exe or .cmd of a tool, never its .ps1 (blocked on computers that don't allow scripts)
  function Exe($n) { foreach ($x in "$n.exe", "$n.cmd") { $c = Get-Command $x -ErrorAction SilentlyContinue; if ($c) { return $c.Source } }; return $n }
  function Refresh-Path {
    $env:Path = [Environment]::GetEnvironmentVariable("Path", "Machine") + ";" + [Environment]::GetEnvironmentVariable("Path", "User") +
      ";$env:APPDATA\npm;$HOME\.local\bin"
  }
  function Winget($id) {
    winget install -e --id $id --accept-source-agreements --accept-package-agreements --silent
    Refresh-Path
  }

  Write-Host "Sadna Lite: Claude and ChatGPT together in one chat." -ForegroundColor White
  Refresh-Path

  if (-not (Has winget)) {
    Write-Host "`nwinget is missing. Install 'App Installer' from the Microsoft Store, then run this again." -ForegroundColor Red
    return
  }

  Step "Node.js"
  if (Has node) { Ok "Already installed" } else { Winget "OpenJS.NodeJS.LTS" }

  Step "Git for Windows (Claude Code needs it)"
  if (Has git) { Ok "Already installed" } else { Winget "Git.Git" }

  Step "Claude Code"
  if (Has claude) { Ok "Already installed" } else {
    # in its own PowerShell, so its own "exit" can't close this window
    powershell.exe -NoProfile -ExecutionPolicy Bypass -Command "irm https://claude.ai/install.ps1 | iex"
    Refresh-Path
    if (-not (Has claude)) { throw "Claude Code didn't install. Run this again, or install it from claude.com/download." }
  }

  Step "ChatGPT (Codex)"
  # npm.cmd, not npm: the npm.ps1 script is blocked on computers that don't allow scripts
  if (Has codex) { Ok "Already installed" } else {
    if (-not (Has npm.cmd)) { throw "npm wasn't found. Close this window, open a new PowerShell and run the command again." }
    npm.cmd install -g @openai/codex
    Refresh-Path
    if (-not (Has codex)) { throw "Codex didn't install. Close this window, open a new PowerShell and run the command again." }
  }

  Step "Sadna Lite"
  $dir = Join-Path $env:LOCALAPPDATA "SadnaLite"
  $zip = Join-Path $env:TEMP "SadnaLite.zip"
  New-Item -ItemType Directory -Force -Path $dir | Out-Null
  Get-Process SadnaLite -ErrorAction SilentlyContinue | Stop-Process -Force   # an older copy that's running
  Start-Sleep -Milliseconds 500
  Invoke-WebRequest "https://github.com/eliyahuf/sadna-lite/releases/latest/download/SadnaLite.zip" -OutFile $zip -UseBasicParsing -ErrorAction Stop
  Expand-Archive -Path $zip -DestinationPath $dir -Force -ErrorAction Stop
  Remove-Item $zip -Force
  $exe = Join-Path $dir "SadnaLite.exe"
  Unblock-File $exe   # no "Windows protected your PC" warning
  $ws = New-Object -ComObject WScript.Shell
  $lnk = $ws.CreateShortcut((Join-Path ([Environment]::GetFolderPath("Desktop")) "Sadna Lite.lnk"))
  $lnk.TargetPath = $exe
  $lnk.WorkingDirectory = $dir
  $lnk.Save()
  Ok "Installed in $dir, with a 'Sadna Lite' shortcut on your Desktop"

  Step "Sign in to Claude"
  $claudeIn = $false
  $claude = Exe "claude"
  try { $claudeIn = (& $claude auth status 2>$null | Out-String) -match '"loggedIn"\s*:\s*true' } catch {}
  if ($claudeIn) { Ok "Already signed in" } else {
    Write-Host "    A browser page opens: sign in with your Claude account." -ForegroundColor Yellow
    & $claude auth login
  }

  Step "Sign in to ChatGPT"
  $codex = Exe "codex"
  & $codex login status *> $null
  if ($LASTEXITCODE -eq 0) { Ok "Already signed in" } else {
    Write-Host "    A browser page opens: sign in with your ChatGPT account." -ForegroundColor Yellow
    & $codex login
  }

  Step "Opening Sadna Lite"
  Start-Process $exe -WorkingDirectory $dir
  Write-Host "`nDone. Next time, open 'Sadna Lite' from your Desktop.`n" -ForegroundColor Green
}

try { Install-SadnaLite }
catch { Write-Host "`nSomething went wrong: $($_.Exception.Message)" -ForegroundColor Red; Write-Host "Take a screenshot of this window and send it to whoever gave you Sadna Lite." }
