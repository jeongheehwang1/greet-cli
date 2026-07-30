function Get-Greeting {
    param(
        [Parameter(Mandatory = $true)]
        [string]$Name
    )

    return "Hello, $Name!"
}
