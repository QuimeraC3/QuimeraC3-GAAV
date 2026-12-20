# Instituto Quimera · REINICIO DEL HISTORIAL de QuimeraC3-GAAV
# Deja en GitHub un único commit con los archivos actuales (ya sin datos privados) y borra todas las versiones anteriores.
# Antes de tocar nada hace una copia completa del repositorio, con su historial, FUERA de la carpeta del repositorio.
$ErrorActionPreference = 'Continue'   # git escribe avisos normales en stderr; los errores se revisan con su código de salida
$Base = 'C:\Users\drcer\Documentos\Quimera\GitHub Repositories'
$Repo = Join-Path $Base 'QuimeraC3-GAAV'
function Alto($t) { Write-Host ''; Write-Host $t -ForegroundColor Red; Read-Host 'Enter para cerrar'; exit 1 }
Write-Host 'Reinicio del historial de QuimeraC3-GAAV' -ForegroundColor Cyan
if (-not (Test-Path -LiteralPath (Join-Path $Repo '.git'))) { Alto "No encontré el repositorio en $Repo" }

# 1 · buscar git (instalado, o el que trae GitHub Desktop)
$git = (Get-Command git -ErrorAction SilentlyContinue).Source
if (-not $git) { $git = Get-ChildItem -Path (Join-Path $env:LOCALAPPDATA 'GitHubDesktop') -Filter git.exe -Recurse -ErrorAction SilentlyContinue | Where-Object { $_.FullName -match '\\cmd\\git\.exe$' } | Sort-Object FullName -Descending | Select-Object -First 1 -ExpandProperty FullName }
if (-not $git) { Alto 'No encontré git. Instale «Git for Windows» (git-scm.com) y vuelva a ejecutar este archivo.' }
Write-Host "git: $git"
Set-Location -LiteralPath $Repo
function G { & $git @args; if ($LASTEXITCODE -ne 0) { throw "git $($args -join ' ') falló" } }

# 2 · comprobaciones de seguridad
$rama = (& $git rev-parse --abbrev-ref HEAD).Trim()
$pend = & $git status --porcelain
if ($pend) { Alto "Hay cambios sin Commit. Primero aplique la v75 con el organizador, haga Commit y Push en GitHub Desktop, y después ejecute esto." }
& $git fetch origin
$atras = (& $git rev-list --count "HEAD..origin/$rama" 2>$null)
if ($atras -and [int]$atras -gt 0) { Alto "GitHub tiene $atras commit(s) que esta computadora no tiene. Haga Pull en GitHub Desktop y vuelva a ejecutar." }
$prohibidos = @('github-recovery-codes', 'PRIVADO_no_subir', 'paquete_privado.json')
$hall = Get-ChildItem -LiteralPath $Repo -Recurse -Force -File -ErrorAction SilentlyContinue | Where-Object { $_.FullName -notmatch '\\\.git\\' } | Where-Object { $n = $_.FullName; $prohibidos | Where-Object { $n -like "*$_*" } }
if ($hall) { Alto ("Hay archivos privados dentro del repositorio; sáquelos antes de seguir:`n  " + (($hall | ForEach-Object { $_.FullName }) -join "`n  ")) }
$frases = @('kemamialma@', 'dr.cerezo@hotmail', 'María Teresa Rivera', '23 de mayo de 2013', '9 de abril de 2016')
$txt = Get-ChildItem -LiteralPath $Repo -Recurse -File -Include *.html,*.htm,*.js,*.md,*.txt,*.json,*.webmanifest,*.lrc,*.yml,*.py -ErrorAction SilentlyContinue | Where-Object { $_.FullName -notmatch '\\\.git\\' }
$con = @(); foreach ($f in $txt) { $c = [System.IO.File]::ReadAllText($f.FullName); foreach ($p in $frases) { if ($c.Contains($p)) { $con += "$($f.FullName.Substring($Repo.Length + 1))  ←  «$p»"; break } } }
if ($con.Count) { Write-Host 'Estos archivos todavía contienen datos privados:' -ForegroundColor Yellow; $con | ForEach-Object { Write-Host "  $_" }
  Alto 'No reinicié nada. Si alguno es un archivo viejo que ya no se usa, muévalo fuera del repositorio (o dígale a Claude cuál es) y vuelva a ejecutar.' }
Write-Host 'Comprobación: los archivos actuales no contienen datos privados.' -ForegroundColor Green

# 3 · confirmación
Write-Host ''
Write-Host "Se borrará TODO el historial de la rama «$rama» en GitHub y quedará un solo commit con los archivos de hoy." -ForegroundColor Yellow
Write-Host 'Los archivos no se pierden. El historial viejo queda solo en la copia de respaldo de esta computadora.' -ForegroundColor Yellow
if ((Read-Host 'Escriba REINICIAR para continuar') -cne 'REINICIAR') { Alto 'Cancelado: no se cambió nada.' }

# 4 · respaldo completo (con el historial) fuera del repositorio
$stamp = Get-Date -Format 'yyyy-MM-dd_HHmm'
$Bk = Join-Path $Base "QuimeraC3-GAAV_respaldo_historial_$stamp"
Write-Host "Copiando el respaldo a $Bk … (puede tardar)"
Copy-Item -LiteralPath $Repo -Destination $Bk -Recurse -Force
if (-not (Test-Path -LiteralPath (Join-Path $Bk '.git'))) { Alto 'El respaldo no quedó completo; no se cambió nada.' }

# 5 · nueva historia de un solo commit
try {
  G checkout --orphan historia-nueva
  G add -A
  G commit -q -m "Instituto Quimera · v75 (historial reiniciado: sin datos privados)"
  G branch -D $rama
  G branch -m $rama
  Write-Host 'Subiendo a GitHub (puede tardar varios minutos por los audios y videos)…' -ForegroundColor Cyan
  & $git push --force origin $rama
  if ($LASTEXITCODE -ne 0) { throw 'push' }
} catch {
  Write-Host ''
  Write-Host 'La nueva historia quedó lista en esta computadora, pero no se pudo subir con git directamente.' -ForegroundColor Yellow
  Write-Host 'Lo más probable es que falten las credenciales de GitHub para la línea de comandos. Instale «Git for Windows» (git-scm.com, opciones por omisión),' -ForegroundColor Yellow
  Write-Host 'vuelva a abrir esta ventana y escriba:  git push --force origin ' + $rama + '   (dentro de la carpeta del repositorio). Se abrirá el navegador para iniciar sesión en GitHub.' -ForegroundColor Yellow
  Write-Host 'O avise a Claude con el mensaje que aparece arriba.' -ForegroundColor Yellow
  Write-Host "El historial original sigue completo en: $Bk"
  Read-Host 'Enter para cerrar'; exit 1
}
& $git reflog expire --expire=now --all 2>$null; & $git gc --prune=now -q 2>$null
Write-Host ''
Write-Host '✓ Listo: GitHub ya solo tiene un commit, sin datos privados.' -ForegroundColor Green
Write-Host "Respaldo del historial anterior (no lo suba a ningún lado): $Bk"
Write-Host 'En GitHub Desktop quizá deba elegir Repository › Pull si le aparece un aviso; no haga «Merge» con la historia vieja.'
Read-Host 'Enter para cerrar'
