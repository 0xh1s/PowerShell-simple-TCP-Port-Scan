param (
    [Parameter(Mandatory = $true)]
    [string]$ip,

    [Parameter(Mandatory = $true)]
    [string]$ports
)

if ($ip -eq "localhost") {
    $ip = "127.0.0.1"
}

function Expand-Ports {
    param ([string]$inputString)
    $result = @()

    foreach ($item in $inputString -split ",") {
        $item = $item.Trim()
        if (-not $item) { continue }

        if ($item -match "^(\d+)-(\d+)$") {
            $start = [int]$Matches[1]
            $end = [int]$Matches[2]
            $result += $start..$end
        } elseif ($item -match "^\d+$") {
            $result += [int]$item
        } else {
            Write-Host "Invalid format: $item"
        }
    }

    return $result
}

$processedPorts = Expand-Ports $ports.Trim()

foreach ($port in $processedPorts) {
    $connectionResult = Test-NetConnection $ip -Port $port -WarningAction SilentlyContinue
    if ($connectionResult.TcpTestSucceeded) {
        Write-Host "Port $port is open"
    } else {
        Write-Host "Port $port is closed"
    }
}