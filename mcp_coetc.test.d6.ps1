[Console]::OutputEncoding = [System.Text.Encoding]::UTF8

$MCP_NAME = "coetc-test"

$TENANT_ID = "coetc-test-d6"
$TENANT_DOMAIN = "https://coetc.test.d6.solopcloud.com"

$BEARER_TOKEN = "eyJhbGciOiJIUzI1NiJ9.eyJqdGkiOiIyYzViMDFlYi0xYWQ4LTQ2ZjktYjcyOS1lN2IwYzZkN2QxZTAiLCJBRF9DbGllbnRfSUQiOjEwMDAwMDEsIkFEX09yZ19JRCI6MTAwMDAwMSwiQURfUm9sZV9JRCI6MTAwMDAwMiwiQURfVXNlcl9JRCI6MjAwMDEzMCwiTV9XYXJlaG91c2VfSUQiOjEwMDAwMDAsIkFEX0xhbmd1YWdlIjoiZXNfTVgiLCJ0b2tlbl91c2UiOiJncmFudCIsInNjb3BlIjoibWNwOmF1ZGl0OnJlYWQgbWNwOmRpY3Rpb25hcnk6cmVhZCBtY3A6ZGljdGlvbmFyeTp3cml0ZSBtY3A6ZG9jdW1lbnQ6YWN0aW9uIG1jcDpkb2N1bWVudDpyZWFkIG1jcDpkb2N1bWVudDp3cml0ZSBtY3A6Z2VuZXJhdG9yOmV4ZWN1dGUgbWNwOmltcG9ydDpyZWFkIG1jcDppbXBvcnQ6d3JpdGUgbWNwOnByb2Nlc3M6ZXhlY3V0ZSBtY3A6cmVwb3J0OmV4ZWN1dGUgbWNwOnRvb2xzOmNhbGwgbWNwOnRvb2xzOmxpc3QgbWNwOndvcmtmbG93OnJlYWQgbWNwOndvcmtmbG93OndyaXRlIGJ1c2luZXNzOm5vdGlmaWNhdGlvbjpjcmVhdGUgYnVzaW5lc3M6bm90aWZpY2F0aW9uOmRlbGV0ZSBidXNpbmVzczpub3RpZmljYXRpb246cmVhZCBzdG9yZTpub3RpZmljYXRpb246Y3JlYXRlIHN0b3JlOm5vdGlmaWNhdGlvbjpkZWxldGUgc3RvcmU6bm90aWZpY2F0aW9uOnJlYWQiLCJpYXQiOjE3OTYyMzY5OTF9.4GtNHsQZ8eu_SCQBaS9fDWwjW_kkVz4dH61ZMDOpac0"


claude mcp remove $MCP_NAME --scope user 2>$null


$json = [ordered]@{
  type    = "http"
  url     = "$TENANT_DOMAIN/api/sabana/v1/mcp"
  headers = [ordered]@{
    "Authorization" = "Bearer $BEARER_TOKEN"
    "X-Tenant"      = $TENANT_ID
  }
} | ConvertTo-Json -Compress

# Windows PowerShell 5.1 / pwsh < 7.3 strip embedded quotes when calling native executables
if ($PSVersionTable.PSVersion -lt [version]"7.3") {
  $json = $json -replace '"', '\"'
}

claude mcp add-json $MCP_NAME $json --scope user

if ($LASTEXITCODE -ne 0) {
  Write-Host "`n[ERROR] No se pudo agregar el MCP '$MCP_NAME'." -ForegroundColor Red
} else {
  Write-Host "`nValidando conexion con $TENANT_DOMAIN ..."
  $check = claude mcp get $MCP_NAME 2>&1 | Out-String
  Write-Host $check
  if ($check -cmatch 'Status:.*Connected') {
    Write-Host "[OK] El MCP '$MCP_NAME' esta conectado." -ForegroundColor Green
  } else {
    Write-Host "[ERROR] El MCP '$MCP_NAME' se agrego pero NO conecta. Revisa Status/Issue arriba." -ForegroundColor Red
  }
}

Read-Host "`nPresiona Enter para salir" | Out-Null
