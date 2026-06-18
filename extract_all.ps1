$sourceDir = "C:\Users\chint\Downloads\Phase Wise Templets-20260618T175713Z-3-001\Phase Wise Templets"
$targetDir = "c:\Users\chint\Documents\SmartBridge\temp_extracted_templates"
if (-not (Test-Path $targetDir)) {
    New-Item -ItemType Directory -Path $targetDir -Force | Out-Null
}
Get-ChildItem -Path $sourceDir -Recurse -Filter "*.docx" | ForEach-Object {
    $name = $_.BaseName
    Write-Output "Extracting $name..."
    $content = & .\read_docx.ps1 -path $_.FullName
    $content | Out-File -FilePath "$targetDir\$name.txt" -Encoding utf8
}
