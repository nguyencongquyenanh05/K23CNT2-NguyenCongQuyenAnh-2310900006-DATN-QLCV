param([string]$ConnectionString = 'Server=.\SQLEXPRESS;Database=NtuDocumentManagement_FDemo_fd4ecfcf;Trusted_Connection=True;TrustServerCertificate=True', [int]$Port=5092)
$ErrorActionPreference='Stop'
[Console]::OutputEncoding=[System.Text.UTF8Encoding]::new()
$projectRoot=Split-Path -Parent $PSScriptRoot
Set-Location -LiteralPath $projectRoot
$localDirectory=Join-Path $projectRoot '.local'
New-Item -ItemType Directory -Force -Path $localDirectory | Out-Null
$credentialPath=Join-Path $localDirectory 'demo-credentials.txt'
$demoPassword=$null
if(Test-Path -LiteralPath $credentialPath) {
    $passwordLine=Get-Content -LiteralPath $credentialPath | Where-Object { $_.StartsWith('Password=') -and $_.Length -gt 9 } | Select-Object -First 1
    if($passwordLine){ $demoPassword=$passwordLine.Substring(9) }
}
if(-not $demoPassword) {
    $demoBytes=New-Object byte[] 32
    $demoRandom=[System.Security.Cryptography.RandomNumberGenerator]::Create()
    try{$demoRandom.GetBytes($demoBytes)}finally{$demoRandom.Dispose()}
    $demoPassword='Ntu!'+[BitConverter]::ToString($demoBytes).Replace('-','')+'a1'
    @('NTU — Demo only. Không dùng thông tin này trong production.', ('Password='+$demoPassword), 'Users=admin, vanthu, lanhdao, truongcntt, canbocntt, tracuu, truongdaotao, canbodaotao, truongctsv, canboctsv, truongtaichinh, canbotaichinh') | Set-Content -LiteralPath $credentialPath -Encoding utf8
}
$env:ASPNETCORE_ENVIRONMENT='Development'
$env:ConnectionStrings__DefaultConnection=$ConnectionString
$env:Demo__Password=$demoPassword
$env:Demo__Enabled='true'
$env:Database__MigrateOnStartup='true'
$env:Recovery__PublicBaseUrl="http://localhost:$Port"
$env:Email__Mode='Pickup'
$env:Email__PickupDirectory=Join-Path $localDirectory 'recovery-mail'
Write-Host "Thông tin tài khoản demo được lưu tại: $credentialPath"
Write-Host "Địa chỉ dự kiến: http://localhost:$Port"
dotnet run --project src/NtuDocumentManagement.Web --no-launch-profile --urls "http://localhost:$Port"
exit $LASTEXITCODE

