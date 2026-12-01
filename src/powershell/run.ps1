# fast-anything's PowerShell launcher: runs the app (FAST_ANYTHING_APP, with the app's own arguments)
# while fast-anything profiles or records it. Not meant to be used by hand.
. (Join-Path $PSScriptRoot 'types.ps1')
[FastAnything.Session]::Start()
try {
    # dot-sourced, so the app's functions are still there when the recorder asks them for edge cases
    . $env:FAST_ANYTHING_APP @args
} finally {
    [FastAnything.Session]::Finish()
}
exit $LASTEXITCODE
