$html = Get-Content "D:\FatherDay\index.html" -Raw -Encoding UTF8
$bytes = [System.Text.Encoding]::UTF8.GetBytes($html)
$memStream = [System.IO.MemoryStream]::new($bytes)

$resp = Invoke-RestMethod -Uri "https://tiiny.site/upload" -Method Post -InFile $memStream -ContentType "multipart/form-data" -ErrorAction Continue
Write-Output $resp
