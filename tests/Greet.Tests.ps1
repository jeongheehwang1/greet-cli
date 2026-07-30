$ErrorActionPreference = "Stop"

. "$PSScriptRoot\..\Greet.ps1"

$failures = 0

function Assert-Equal {
    param($Expected, $Actual, $TestName)

    if ($Expected -eq $Actual) {
        Write-Host "PASS: $TestName"
    } else {
        Write-Host "FAIL: $TestName (expected '$Expected', got '$Actual')"
        $script:failures++
    }
}

Assert-Equal -Expected "Hello, World!" -Actual (Get-Greeting -Name "World") -TestName "greets a simple name"
Assert-Equal -Expected "Hello, Jane Doe!" -Actual (Get-Greeting -Name "Jane Doe") -TestName "greets a name with spaces"

if ($failures -gt 0) {
    Write-Host "$failures test(s) failed."
    exit 1
} else {
    Write-Host "All tests passed."
    exit 0
}
