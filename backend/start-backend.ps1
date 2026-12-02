
# Load environment variables from backend/.env

$envFile = Join-Path $PSScriptRoot ".env"

if (!(Test-Path $envFile)) {
    Write-Host "ERROR: backend/.env file not found!" -ForegroundColor Red
    exit 1
}

Get-Content $envFile | ForEach-Object {
    $line = $_.Trim()

    if ($line -and !$line.StartsWith("#")) {
        $parts = $line -split "=", 2

        if ($parts.Count -eq 2) {
            $name = $parts[0].Trim()
            $value = $parts[1].Trim().Trim('"').Trim("'")

            [Environment]::SetEnvironmentVariable(
                $name,
                $value,
                "Process"
            )
        }
    }
}

# Verify required SMTP variable
if ([string]::IsNullOrWhiteSpace($env:BREVO_SMTP_HOST)) {
    Write-Host "ERROR: BREVO_SMTP_HOST was not loaded!" -ForegroundColor Red
    exit 1
}

Write-Host "Environment variables loaded successfully." -ForegroundColor Green

# Start Spring Boot
Set-Location $PSScriptRoot
.\mvnw.cmd spring-boot:run
