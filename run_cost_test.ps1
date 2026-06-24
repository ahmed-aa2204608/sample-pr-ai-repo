# CICD-BOT cost test — runs a real review on PR #26132 via Claude Code
# Usage: cd to this directory, then: .\run_cost_test.ps1
# After it finishes, Claude Code prints token usage to stderr/stdout.

$sys  = Get-Content ".ci-agent\system_prompt.md" -Raw
$task = Get-Content ".ci-agent\prompt.md"         -Raw

$claudeCommand = Get-Command claude -ErrorAction SilentlyContinue
if ($claudeCommand) {
  $claudePath = $claudeCommand.Source
} else {
  $wingetClaude = Join-Path $env:LOCALAPPDATA "Microsoft\WinGet\Links\claude.exe"
  if (Test-Path $wingetClaude) {
    $claudePath = $wingetClaude
  } else {
    throw "Claude Code is not installed or could not be found on PATH."
  }
}

Write-Host "Running CICD-BOT review on astral-sh/ruff PR #26132 ..." -ForegroundColor Cyan
Write-Host "  Files changed : 7" -ForegroundColor Gray
Write-Host "  Diff lines    : 559" -ForegroundColor Gray
Write-Host "  Allowed tools : Read, Grep, Glob only" -ForegroundColor Gray
Write-Host ""

$start = Get-Date

& $claudePath `
  --allowedTools   "Read,Grep,Glob" `
  --disallowedTools "Edit,Write,Bash,NotebookEdit,WebFetch,WebSearch" `
  --output-format  text `
  --system-prompt  $sys `
  -p               $task

$elapsed = (Get-Date) - $start
Write-Host ""
Write-Host "Wall-clock time: $($elapsed.ToString('mm\:ss'))" -ForegroundColor Green
