param (
    [string]$path
)
$tempDir = Join-Path $env:TEMP "docx_temp"
if (Test-Path $tempDir) { Remove-Item $tempDir -Recurse -Force }
New-Item -ItemType Directory -Path $tempDir -Force | Out-Null
$tempZip = Join-Path $env:TEMP "temp_docx.zip"
if (Test-Path $tempZip) { Remove-Item $tempZip -Force }
Copy-Item $path $tempZip
Expand-Archive -Path $tempZip -DestinationPath $tempDir -Force
[xml]$xml = Get-Content (Join-Path $tempDir "word\document.xml") -Raw
$ns = New-Object System.Xml.XmlNamespaceManager($xml.NameTable)
$ns.AddNamespace("w", "http://schemas.openxmlformats.org/wordprocessingml/2006/main")
$texts = $xml.SelectNodes("//w:t", $ns)
foreach ($t in $texts) {
    Write-Output $t.InnerText
}
Remove-Item $tempDir -Recurse -Force
Remove-Item $tempZip -Force
