# Deploy Father's Day page to tiiny.host
$html = Get-Content "D:\FatherDay\index.html" -Raw -Encoding UTF8

$headers = @{
    "Content-Type" = "application/octet-stream"
}

try {
    $response = Invoke-RestMethod -Uri "https://tiiny.host/upload" -Method Post -Headers $headers -Body ([System.Text.Encoding]::UTF8.GetBytes($html))
    Write-Output "Success! URL: $response"
} catch {
    Write-Output "Error: $_"
}
