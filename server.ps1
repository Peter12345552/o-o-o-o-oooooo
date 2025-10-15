$Hso = New-Object Net.HttpListener
$Hso.Prefixes.Add("http://localhost:8000/")
$Hso.Start()
Write-Host "Server started at http://localhost:8000/"

while ($Hso.IsListening) {
    $HC = $Hso.GetContext()
    $HRes = $HC.Response
    $path = Join-Path $PSScriptRoot "index.html"
    
    if (Test-Path $path) {
        $Content = Get-Content $path -Raw
        $Buffer = [System.Text.Encoding]::UTF8.GetBytes($Content)
        $HRes.ContentLength64 = $Buffer.Length
        $HRes.ContentType = "text/html"
        $HRes.OutputStream.Write($Buffer, 0, $Buffer.Length)
    }
    
    $HRes.Close()
}