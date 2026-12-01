<#
 Starts the Firebase emulators for the LIVE DEMO, reachable from other devices on the network (binds 0.0.0.0).
 Uses firebase.demo.json (the normal firebase.json used by the tests is untouched). Leave this window open during the demo.
 The emulators have NO security of their own: use a private network (the PC's own hotspot), not the college Wi-Fi.
#>
param([string]$HostIp = '192.168.137.1')
$root = Split-Path -Parent $PSScriptRoot
$devEnv = Join-Path $root '..\StepUp_Genuine_Step_Detection_v2\scripts\dev-env.ps1'
if (Test-Path $devEnv) { . $devEnv | Out-Null } else {
  # dev-env.ps1 lives outside this project; the essential part is the Unix-socket workaround for Gradle/Firebase on Windows.
  New-Item -ItemType Directory -Force C:\jt | Out-Null
  $env:JAVA_TOOL_OPTIONS = '-Djdk.net.unixdomain.tmpdir=C:/jt'
}
Set-Location (Join-Path $root 'functions')
npm run build
if ($LASTEXITCODE -ne 0) { throw 'Backend build failed' }
Set-Location $root
$savedData = Join-Path $root '.demo-data'
$demoConfig = 'firebase.demo.json'
# A different local project may occupy localhost:8080. Bind Firestore only to
# the hotspot address in that case, leaving the unrelated application running.
$loopbackListener = @(Get-NetTCPConnection -State Listen -LocalPort 8080 -ErrorAction SilentlyContinue |
  Where-Object { $_.LocalAddress -in '127.0.0.1', '::1' })
if ($loopbackListener.Count -gt 0) {
  $hotspot = Get-NetIPAddress -AddressFamily IPv4 -ErrorAction SilentlyContinue |
    Where-Object { $_.IPAddress -eq $HostIp }
  if (-not $hotspot) { throw "localhost:8080 is occupied. Turn on the laptop hotspot ($HostIp), then retry." }
  $config = Get-Content (Join-Path $root 'firebase.demo.json') -Raw | ConvertFrom-Json
  $config.emulators.firestore.host = $HostIp
  $demoConfig = '.demo-hotspot.local.json'
  $config | ConvertTo-Json -Depth 12 | Set-Content (Join-Path $root $demoConfig)
  Write-Host "localhost:8080 is occupied; StepUp Firestore will use ${HostIp}:8080."
}
$emulatorArgs = @('emulators:start', '--project', 'demo-stepup', '--config', $demoConfig, "--export-on-exit=$savedData")
if (Test-Path (Join-Path $savedData 'firebase-export-metadata.json')) {
  $emulatorArgs += "--import=$savedData"
}
Write-Host 'Demo data is saved on clean shutdown (Ctrl+C). Do not reset it before every presentation.'
& "$root\functions\node_modules\.bin\firebase.cmd" @emulatorArgs
