param(
    [string]$ExePath = ".\esBASIC64.exe",
    [string]$TestDir = ".\test",
    [int]$TimeoutSec = 5
)

if (-not (Test-Path $ExePath)) {
    Write-Host "[ERROR] No se encuentra el ejecutable: $ExePath" -ForegroundColor Red
    exit 1
}

$tests = Get-ChildItem -Path $TestDir -Filter "*.ebs" | Sort-Object Name
Write-Host "====================================================" -ForegroundColor Cyan
Write-Host "  Ejecutando bateria de $($tests.Count) pruebas (.ebs)       " -ForegroundColor Cyan
Write-Host "====================================================" -ForegroundColor Cyan
Write-Host ""

$pasados = 0
$fallados = 0

foreach ($t in $tests) {
    $psi = New-Object System.Diagnostics.ProcessStartInfo
    $psi.FileName = (Resolve-Path $ExePath).Path
    $psi.Arguments = "--batch `"$($t.FullName)`""
    $psi.WorkingDirectory = (Get-Location).Path
    $psi.RedirectStandardOutput = $true
    $psi.RedirectStandardError = $true
    $psi.RedirectStandardInput = $true
    $psi.UseShellExecute = $false
    $psi.CreateNoWindow = $true

    $proc = New-Object System.Diagnostics.Process
    $proc.StartInfo = $psi

    $sw = [System.Diagnostics.Stopwatch]::StartNew()
    [void]$proc.Start()

    # Leer stdout y stderr de forma asincrona para evitar bloqueos de buffer en tests largos
    $outTask = $proc.StandardOutput.ReadToEndAsync()
    $errTask = $proc.StandardError.ReadToEndAsync()

    # Enviar varias pulsaciones de Enter/datos por si el test tiene PAUSE, WAIT o INPUT
    try {
        for ($i = 0; $i -lt 10; $i++) {
            $proc.StandardInput.WriteLine("1")
        }
        $proc.StandardInput.Flush()
        $proc.StandardInput.Close()
    } catch {}

    $termino = $proc.WaitForExit($TimeoutSec * 1000)
    $sw.Stop()

    if (-not $termino) {
        try { $proc.Kill() } catch {}
        Write-Host ("[TIMEOUT] {0,-28} (> {1}s)" -f $t.Name, $TimeoutSec) -ForegroundColor Yellow
        $fallados++
        continue
    }

    $salida = "$($outTask.Result)`n$($errTask.Result)"
    $tieneError = ($proc.ExitCode -ne 0) -or
                  ($salida -match "Execution aborted") -or
                  ($salida -match "syntax error") -or
                  ($salida -match "Runtime error")

    if (-not $tieneError) {
        Write-Host ("[OK]      {0,-28} ({1} ms)" -f $t.Name, $sw.ElapsedMilliseconds) -ForegroundColor Green
        $pasados++
    } else {
        Write-Host ("[FAIL]    {0,-28} (ExitCode: {1})" -f $t.Name, $proc.ExitCode) -ForegroundColor Red
        $lineasError = ($salida -split "`r?`n" | Where-Object { $_ -match "error|aborted|Expected|Line" }) | Select-Object -First 3
        foreach ($l in $lineasError) {
            Write-Host "          -> $($l.Trim())" -ForegroundColor DarkGray
        }
        $fallados++
    }
}

Write-Host ""
Write-Host "====================================================" -ForegroundColor Cyan
Write-Host ("  Resumen: {0} OK | {1} FAIL | Total: {2}" -f $pasados, $fallados, $tests.Count) -ForegroundColor Cyan
Write-Host "====================================================" -ForegroundColor Cyan

if ($fallados -gt 0) { exit 1 } else { exit 0 }
