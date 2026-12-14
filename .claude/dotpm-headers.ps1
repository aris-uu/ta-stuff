# Emits the Authorization header for the dotpm MCP server, read from .env (DOTPM_TOKEN).
$envFile = Join-Path $PSScriptRoot '..\.env'
$line = Get-Content $envFile | Where-Object { $_ -match '^\s*DOTPM_TOKEN\s*=' } | Select-Object -First 1
$token = ($line -split '=', 2)[1].Trim().Trim('"').Trim("'")
@{ Authorization = "Bearer $token" } | ConvertTo-Json -Compress
