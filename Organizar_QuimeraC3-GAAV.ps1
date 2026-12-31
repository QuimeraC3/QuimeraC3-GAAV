# =====================================================================
#  Instituto Quimera · Organizar el repositorio QuimeraC3-GAAV (v58)
#  Mueve cada archivo a su subcarpeta (audio, img, modelos, documentación),
#  coloca el index.html nuevo y comprueba que no falte nada.
#  · No borra nada: los 3 audios que ya no se usan van a una carpeta de
#    respaldo FUERA del repositorio (QuimeraC3-GAAV_respaldo_obsoletos).
#  · Si algo ya está en su lugar, lo deja como está (se puede ejecutar 2 veces).
# =====================================================================
$ErrorActionPreference = 'Stop'
$Pkg  = Split-Path -Parent $MyInvocation.MyCommand.Path
$Repo = 'C:\Users\drcer\Documentos\Quimera\GitHub Repositories\QuimeraC3-GAAV'
if (-not (Test-Path -LiteralPath (Join-Path $Repo 'index.html'))) {
  Add-Type -AssemblyName System.Windows.Forms
  $d = New-Object System.Windows.Forms.FolderBrowserDialog; $d.Description = 'Elige la carpeta del repositorio QuimeraC3-GAAV'
  if ($d.ShowDialog() -ne 'OK') { Write-Host 'Cancelado.'; exit 1 }; $Repo = $d.SelectedPath
}
if (-not (Test-Path -LiteralPath (Join-Path $Repo '.git'))) { Write-Host "No encuentro la carpeta .git en $Repo. ¿Es el repositorio correcto?" -ForegroundColor Red; Read-Host 'Enter para salir'; exit 1 }
$Backup = Join-Path (Split-Path -Parent $Repo) 'QuimeraC3-GAAV_respaldo_obsoletos'
$Log = New-Object System.Collections.Generic.List[string]
Write-Host "Repositorio: $Repo" -ForegroundColor Cyan

$MAP = @'
audio\01._El_Último_Vuelo_De_Chippewa_'Ol_Y_Xibalbá.mp3	audio\albumes\patlanaxolomeh-ajolotes-en-vuelo\01._El_Último_Vuelo_De_Chippewa_'Ol_Y_Xibalbá.mp3
audio\02._Vals_Del_Bosque.mp3	audio\albumes\patlanaxolomeh-ajolotes-en-vuelo\02._Vals_Del_Bosque.mp3
audio\03._Patlānāxōlōmeh_-_Ajolotes_En_Vuelo.mp3	audio\albumes\patlanaxolomeh-ajolotes-en-vuelo\03._Patlānāxōlōmeh_-_Ajolotes_En_Vuelo.mp3
01._Tango_Futuro_(Lado_A).mp3	audio\albumes\quimera-electrotango\01._Tango_Futuro_(Lado_A).mp3
02._Tango_Futuro_(Lado_B).mp3	audio\albumes\quimera-electrotango\02._Tango_Futuro_(Lado_B).mp3
03._Nivea_Tierra_2090ngo_(Lado_A).mp3	audio\albumes\quimera-electrotango\03._Nivea_Tierra_2090ngo_(Lado_A).mp3
04._Nivea_Tierra_2090ngo_(Lado_B).mp3	audio\albumes\quimera-electrotango\04._Nivea_Tierra_2090ngo_(Lado_B).mp3
05._Tangénesis_(Lado_A).mp3	audio\albumes\quimera-electrotango\05._Tangénesis_(Lado_A).mp3
06._Tangénesis_(Lado_B).mp3	audio\albumes\quimera-electrotango\06._Tangénesis_(Lado_B).mp3
07._Un_Último_Tango_(Lado_A).mp3	audio\albumes\quimera-electrotango\07._Un_Último_Tango_(Lado_A).mp3
08._Un_Último_Tango_(Lado_B).mp3	audio\albumes\quimera-electrotango\08._Un_Último_Tango_(Lado_B).mp3
09._Quimera_Milonga_(Lado_A).mp3	audio\albumes\quimera-electrotango\09._Quimera_Milonga_(Lado_A).mp3
10._Quimera_Milonga_(Lado_B).mp3	audio\albumes\quimera-electrotango\10._Quimera_Milonga_(Lado_B).mp3
11._Tangépico_(Lado_A).mp3	audio\albumes\quimera-electrotango\11._Tangépico_(Lado_A).mp3
12._Tangépico_(Lado_B).mp3	audio\albumes\quimera-electrotango\12._Tangépico_(Lado_B).mp3
13._La_Mirada_De_La_Noche_(Lado_A).mp3	audio\albumes\quimera-electrotango\13._La_Mirada_De_La_Noche_(Lado_A).mp3
14._La_Mirada_De_La_Noche_(Lado_B).mp3	audio\albumes\quimera-electrotango\14._La_Mirada_De_La_Noche_(Lado_B).mp3
15._Jueves_De_Lluvia.lrc	audio\albumes\quimera-electrotango\15._Jueves_De_Lluvia.lrc
15._Jueves_De_Lluvia.mp3	audio\albumes\quimera-electrotango\15._Jueves_De_Lluvia.mp3
16._Libertad_Real.lrc	audio\albumes\quimera-electrotango\16._Libertad_Real.lrc
16._Libertad_Real.mp3	audio\albumes\quimera-electrotango\16._Libertad_Real.mp3
17._Utopía_Del_Despertar.lrc	audio\albumes\quimera-electrotango\17._Utopía_Del_Despertar.lrc
17._Utopía_Del_Despertar.mp3	audio\albumes\quimera-electrotango\17._Utopía_Del_Despertar.mp3
18._La_Idea_En_El_País_De_Las_Pesadillas.lrc	audio\albumes\quimera-electrotango\18._La_Idea_En_El_País_De_Las_Pesadillas.lrc
18._La_Idea_En_El_País_De_Las_Pesadillas.mp3	audio\albumes\quimera-electrotango\18._La_Idea_En_El_País_De_Las_Pesadillas.mp3
19._La_Idea_A_Través_Del_Espejo_(¡Recuerda,_Recuerda!).lrc	audio\albumes\quimera-electrotango\19._La_Idea_A_Través_Del_Espejo_(¡Recuerda,_Recuerda!).lrc
19._La_Idea_A_Través_Del_Espejo_(¡Recuerda,_Recuerda!).mp3	audio\albumes\quimera-electrotango\19._La_Idea_A_Través_Del_Espejo_(¡Recuerda,_Recuerda!).mp3
20._Tango_De_Obscuridad.mp3	audio\albumes\quimera-electrotango\20._Tango_De_Obscuridad.mp3
21._Tango_Crepuscular.mp3	audio\albumes\quimera-electrotango\21._Tango_Crepuscular.mp3
22._Tango_de_Luz_2.0.mp3	audio\albumes\quimera-electrotango\22._Tango_de_Luz_2.0.mp3
23._Tango_De_Luz.mp3	audio\albumes\quimera-electrotango\23._Tango_De_Luz.mp3
24._Futuro_De_Arrabal_(Lado_A).mp3	audio\albumes\quimera-electrotango\24._Futuro_De_Arrabal_(Lado_A).mp3
25._Futuro_De_Arrabal_(Lado_B).mp3	audio\albumes\quimera-electrotango\25._Futuro_De_Arrabal_(Lado_B).mp3
26._Tango_Eterno.mp3	audio\albumes\quimera-electrotango\26._Tango_Eterno.mp3
audio\INV_01_SERVICIOS_COMUNES.mp3	audio\narraciones\INV_01_SERVICIOS_COMUNES.mp3
audio\PORTAL_01_MISION.mp3	audio\narraciones\PORTAL_01_MISION.mp3
audio\QUIMERA_ENIGMA.mp3	audio\narraciones\QUIMERA_ENIGMA.mp3
audio\SOSTENIENDO_EL_VIENTO.lrc	audio\patlanaxolomeh\SOSTENIENDO_EL_VIENTO.lrc
audio\SOSTENIENDO_EL_VIENTO.mp3	audio\patlanaxolomeh\SOSTENIENDO_EL_VIENTO.mp3
ACTIVAR_AUTENTICADOR.md	documentacion\ACTIVAR_AUTENTICADOR.md
ACTIVAR_CLIMA_SMN.md	documentacion\ACTIVAR_CLIMA_SMN.md
Area_Formativa_Archivos.csv	documentacion\Area_Formativa_Archivos.csv
Area_Formativa_Archivos.md	documentacion\Area_Formativa_Archivos.md
Contenidos_Area_Academica.md	documentacion\Contenidos_Area_Academica.md
Firebase_reglas_Firestore.txt	documentacion\Firebase_reglas_Firestore.txt
Guion_Voz_Ahuehuete.md	documentacion\Guion_Voz_Ahuehuete.md
Guion_mp3_Instituto_Quimera.csv	documentacion\Guion_mp3_Instituto_Quimera.csv
Guion_mp3_Instituto_Quimera.md	documentacion\Guion_mp3_Instituto_Quimera.md
Inventario_Area_Investigacion.md	documentacion\Inventario_Area_Investigacion.md
LEEME_v23_Supervision_y_Sotano.md	documentacion\LEEME_v23_Supervision_y_Sotano.md
LEEME_v24.md	documentacion\LEEME_v24.md
Mision_Seis_Cristales.md	documentacion\Mision_Seis_Cristales.md
Belerofonte.webp	img\galeria\01-ecosistema\Belerofonte.webp
Belerofonte_Negro.webp	img\galeria\01-ecosistema\Belerofonte_Negro.webp
Pegaso.webp	img\galeria\01-ecosistema\Pegaso.webp
Pegaso_Negro.webp	img\galeria\01-ecosistema\Pegaso_Negro.webp
Quimera.webp	img\galeria\01-ecosistema\Quimera.webp
Quimera_Ecosistema01.webp	img\galeria\01-ecosistema\Quimera_Ecosistema01.webp
Quimera_Negro.webp	img\galeria\01-ecosistema\Quimera_Negro.webp
Quimeratrix.webp	img\galeria\01-ecosistema\Quimeratrix.webp
BMI.webp	img\galeria\02-que-es-quimera\BMI.webp
BMI01.webp	img\galeria\02-que-es-quimera\BMI01.webp
EDP.webp	img\galeria\02-que-es-quimera\EDP.webp
EDP01.webp	img\galeria\02-que-es-quimera\EDP01.webp
IATAC.webp	img\galeria\02-que-es-quimera\IATAC.webp
IATAC01.webp	img\galeria\02-que-es-quimera\IATAC01.webp
IM.webp	img\galeria\02-que-es-quimera\IM.webp
IM01.webp	img\galeria\02-que-es-quimera\IM01.webp
MA.webp	img\galeria\02-que-es-quimera\MA.webp
MA01.webp	img\galeria\02-que-es-quimera\MA01.webp
MBE.webp	img\galeria\02-que-es-quimera\MBE.webp
MBE01.webp	img\galeria\02-que-es-quimera\MBE01.webp
MCS.webp	img\galeria\02-que-es-quimera\MCS.webp
MCS01.webp	img\galeria\02-que-es-quimera\MCS01.webp
MGB.webp	img\galeria\02-que-es-quimera\MGB.webp
MGB01.webp	img\galeria\02-que-es-quimera\MGB01.webp
MWCC.webp	img\galeria\02-que-es-quimera\MWCC.webp
MWCC01.webp	img\galeria\02-que-es-quimera\MWCC01.webp
QE_glitch_A.webp	img\galeria\02-que-es-quimera\QE_glitch_A.webp
QE_glitch_E.webp	img\galeria\02-que-es-quimera\QE_glitch_E.webp
QE_glitch_I.webp	img\galeria\02-que-es-quimera\QE_glitch_I.webp
QE_glitch_M.webp	img\galeria\02-que-es-quimera\QE_glitch_M.webp
QE_glitch_Q.webp	img\galeria\02-que-es-quimera\QE_glitch_Q.webp
QE_glitch_R.webp	img\galeria\02-que-es-quimera\QE_glitch_R.webp
QE_glitch_U.webp	img\galeria\02-que-es-quimera\QE_glitch_U.webp
Quimera_QE.webp	img\galeria\02-que-es-quimera\Quimera_QE.webp
Quimera_QE_Mod.webp	img\galeria\02-que-es-quimera\Quimera_QE_Mod.webp
TMC.webp	img\galeria\02-que-es-quimera\TMC.webp
TMC01.webp	img\galeria\02-que-es-quimera\TMC01.webp
ECQ.webp	img\galeria\03-mision\ECQ.webp
M_glitch_A.webp	img\galeria\03-mision\M_glitch_A.webp
M_glitch_E.webp	img\galeria\03-mision\M_glitch_E.webp
M_glitch_I.webp	img\galeria\03-mision\M_glitch_I.webp
M_glitch_M.webp	img\galeria\03-mision\M_glitch_M.webp
M_glitch_Q.webp	img\galeria\03-mision\M_glitch_Q.webp
M_glitch_R.webp	img\galeria\03-mision\M_glitch_R.webp
M_glitch_U.webp	img\galeria\03-mision\M_glitch_U.webp
QM01_Investigacion.webp	img\galeria\03-mision\QM01_Investigacion.webp
QM02_Formacion.webp	img\galeria\03-mision\QM02_Formacion.webp
QM03_Desarrollo.webp	img\galeria\03-mision\QM03_Desarrollo.webp
QM04_Aplicacion.webp	img\galeria\03-mision\QM04_Aplicacion.webp
QM05_Transferencia.webp	img\galeria\03-mision\QM05_Transferencia.webp
Quimera_M_Mod.webp	img\galeria\03-mision\Quimera_M_Mod.webp
Quimera_Mision.webp	img\galeria\03-mision\Quimera_Mision.webp
Quimera_V_Mod.webp	img\galeria\04-vision\Quimera_V_Mod.webp
Quimera_Vision.webp	img\galeria\04-vision\Quimera_Vision.webp
V_glitch_01.webp	img\galeria\04-vision\V_glitch_01.webp
V_glitch_02.webp	img\galeria\04-vision\V_glitch_02.webp
V_glitch_03.webp	img\galeria\04-vision\V_glitch_03.webp
V_glitch_04.webp	img\galeria\04-vision\V_glitch_04.webp
V_glitch_05.webp	img\galeria\04-vision\V_glitch_05.webp
V_glitch_06.webp	img\galeria\04-vision\V_glitch_06.webp
V_glitch_07.webp	img\galeria\04-vision\V_glitch_07.webp
V_glitch_08.webp	img\galeria\04-vision\V_glitch_08.webp
V_glitch_09.webp	img\galeria\04-vision\V_glitch_09.webp
V_glitch_10.webp	img\galeria\04-vision\V_glitch_10.webp
V_glitch_11.webp	img\galeria\04-vision\V_glitch_11.webp
P_glitch_01.webp	img\galeria\05-principios\P_glitch_01.webp
P_glitch_02.webp	img\galeria\05-principios\P_glitch_02.webp
P_glitch_03.webp	img\galeria\05-principios\P_glitch_03.webp
P_glitch_04.webp	img\galeria\05-principios\P_glitch_04.webp
P_glitch_05.webp	img\galeria\05-principios\P_glitch_05.webp
P_glitch_06.webp	img\galeria\05-principios\P_glitch_06.webp
P_glitch_07.webp	img\galeria\05-principios\P_glitch_07.webp
P_glitch_08.webp	img\galeria\05-principios\P_glitch_08.webp
P_glitch_09.webp	img\galeria\05-principios\P_glitch_09.webp
P_glitch_10.webp	img\galeria\05-principios\P_glitch_10.webp
P_glitch_11.webp	img\galeria\05-principios\P_glitch_11.webp
Quimera_P_Mod.webp	img\galeria\05-principios\Quimera_P_Mod.webp
Quimera_Principios.webp	img\galeria\05-principios\Quimera_Principios.webp
D_glitch_A.webp	img\galeria\06-desarrollo\D_glitch_A.webp
D_glitch_E.webp	img\galeria\06-desarrollo\D_glitch_E.webp
D_glitch_I.webp	img\galeria\06-desarrollo\D_glitch_I.webp
D_glitch_M.webp	img\galeria\06-desarrollo\D_glitch_M.webp
D_glitch_Q.webp	img\galeria\06-desarrollo\D_glitch_Q.webp
D_glitch_R.webp	img\galeria\06-desarrollo\D_glitch_R.webp
D_glitch_U.webp	img\galeria\06-desarrollo\D_glitch_U.webp
Quimera_D_Mod.webp	img\galeria\06-desarrollo\Quimera_D_Mod.webp
Quimera_Desarrollo.webp	img\galeria\06-desarrollo\Quimera_Desarrollo.webp
01-borrador_T-P.webp	img\galeria\07-mitologia\01-borrador_T-P.webp
02-Teoria-Preg.webp	img\galeria\07-mitologia\02-Teoria-Preg.webp
03-HECE.webp	img\galeria\07-mitologia\03-HECE.webp
04-MHDC.webp	img\galeria\07-mitologia\04-MHDC.webp
MDQ_glitch_01.webp	img\galeria\07-mitologia\MDQ_glitch_01.webp
MDQ_glitch_02.webp	img\galeria\07-mitologia\MDQ_glitch_02.webp
MDQ_glitch_03.webp	img\galeria\07-mitologia\MDQ_glitch_03.webp
MDQ_glitch_04.webp	img\galeria\07-mitologia\MDQ_glitch_04.webp
MDQ_glitch_05.webp	img\galeria\07-mitologia\MDQ_glitch_05.webp
MDQ_glitch_06.webp	img\galeria\07-mitologia\MDQ_glitch_06.webp
MDQ_glitch_07.webp	img\galeria\07-mitologia\MDQ_glitch_07.webp
MDQ_glitch_08.webp	img\galeria\07-mitologia\MDQ_glitch_08.webp
MDQ_glitch_09.webp	img\galeria\07-mitologia\MDQ_glitch_09.webp
MDQ_glitch_10.webp	img\galeria\07-mitologia\MDQ_glitch_10.webp
MDQ_glitch_11.webp	img\galeria\07-mitologia\MDQ_glitch_11.webp
MDQ_glitch_12.webp	img\galeria\07-mitologia\MDQ_glitch_12.webp
MDQ_glitch_13.webp	img\galeria\07-mitologia\MDQ_glitch_13.webp
MDQ_glitch_14.webp	img\galeria\07-mitologia\MDQ_glitch_14.webp
Mod_00.webp	img\galeria\07-mitologia\Mod_00.webp
Mod_01.webp	img\galeria\07-mitologia\Mod_01.webp
Mod_02.webp	img\galeria\07-mitologia\Mod_02.webp
Mod_03.webp	img\galeria\07-mitologia\Mod_03.webp
Mod_04.webp	img\galeria\07-mitologia\Mod_04.webp
Mod_05.webp	img\galeria\07-mitologia\Mod_05.webp
Mod_06.webp	img\galeria\07-mitologia\Mod_06.webp
Mod_07.webp	img\galeria\07-mitologia\Mod_07.webp
Mod_08.webp	img\galeria\07-mitologia\Mod_08.webp
Mod_09.webp	img\galeria\07-mitologia\Mod_09.webp
Mod_10.webp	img\galeria\07-mitologia\Mod_10.webp
Mod_11.webp	img\galeria\07-mitologia\Mod_11.webp
Mod_12.webp	img\galeria\07-mitologia\Mod_12.webp
Mod_13.webp	img\galeria\07-mitologia\Mod_13.webp
Mod_14.webp	img\galeria\07-mitologia\Mod_14.webp
Quimera_MDQ.webp	img\galeria\07-mitologia\Quimera_MDQ.webp
Patlānāxōlōmeh - Ajolotes En Vuelo 1600x900.webp	img\galeria\08-banda-sonora\Patlānāxōlōmeh - Ajolotes En Vuelo 1600x900.webp
Patlānāxōlōmeh - Ajolotes En Vuelo.webp	img\galeria\08-banda-sonora\Patlānāxōlōmeh - Ajolotes En Vuelo.webp
Quimera_Electrotango.webp	img\galeria\08-banda-sonora\Quimera_Electrotango.webp
Quimera_Electrotango_1600x900.webp	img\galeria\08-banda-sonora\Quimera_Electrotango_1600x900.webp
Emblema_QuimeraC3.webp	img\identidad\Emblema_QuimeraC3.webp
Quimera_icon.png	img\identidad\Quimera_icon.png
Quimera_icon.webp	img\identidad\Quimera_icon.webp
drgizmogwai.png	img\identidad\drgizmogwai.png
drgizmogwai.webp	img\identidad\drgizmogwai.webp
Patlanaxolomeh_Titulo.png	img\patlanaxolomeh\Patlanaxolomeh_Titulo.png
Patlanaxolomeh_Titulo.webp	img\patlanaxolomeh\Patlanaxolomeh_Titulo.webp
Belerofonte_Pegaso.glb	modelos\Belerofonte_Pegaso.glb
Quimera.glb	modelos\Quimera.glb
audio\EL_ULTIMO_VUELO.mp3	*RESPALDO*
audio\Patlanaxolomeh_El_Vuelo_Del_Ajolote.mp3	*RESPALDO*
audio\VALS_DEL_BOSQUE.mp3	*RESPALDO*
'@
$moved = 0; $skipped = 0; $absent = 0
foreach ($line in ($MAP -split "`r?`n")) {
  if (-not $line.Trim()) { continue }
  $p = $line -split "`t"; $src = Join-Path $Repo $p[0]
  if ($p[1] -eq '*RESPALDO*') { $dst = Join-Path $Backup $p[0] } else { $dst = Join-Path $Repo $p[1] }
  if (-not (Test-Path -LiteralPath $src)) { if (Test-Path -LiteralPath $dst) { $skipped++ } else { $absent++; $Log.Add("NO ENCONTRADO: $($p[0])") }; continue }
  if (Test-Path -LiteralPath $dst) { $Log.Add("YA EXISTE (no se movió): $($p[1])"); $skipped++; continue }
  New-Item -ItemType Directory -Force -Path (Split-Path -Parent $dst) | Out-Null
  Move-Item -LiteralPath $src -Destination $dst; $moved++; $Log.Add("$($p[0])  ->  $($p[1])")
}
# archivos nuevos del paquete: index.html y guías
Copy-Item -LiteralPath (Join-Path $Pkg 'index.html') -Destination (Join-Path $Repo 'index.html') -Force
foreach ($rel in @('audio\LEEME.txt', 'documentacion\LEEME_ESTRUCTURA.md', 'documentacion\LEEME_v24.md', 'documentacion\Guion_Voz_Ahuehuete.md', 'img\patlanaxolomeh\Patlanaxolomeh_creditos.webp', 'img\patlanaxolomeh\FIN.webp', 'audio\patlanaxolomeh\musica\LEEME.txt', 'documentacion\Canciones_Suno.md', 'publico\index.html', 'publico\manifest.webmanifest', 'publico\sw.js', 'publico\icono-192.png', 'publico\icono-512.png', 'publico\icono-maskable-512.png', 'herramientas\paquete_privado.html')) {
  $from = Join-Path $Pkg $rel; if (Test-Path -LiteralPath $from) { $to = Join-Path $Repo $rel; New-Item -ItemType Directory -Force -Path (Split-Path -Parent $to) | Out-Null; Copy-Item -LiteralPath $from -Destination $to -Force }
}
foreach ($dir in @('audio\voces\ahuehuete', 'audio\efectos', 'audio\narraciones', 'audio\patlanaxolomeh', 'audio\patlanaxolomeh\musica', 'publico')) { New-Item -ItemType Directory -Force -Path (Join-Path $Repo $dir) | Out-Null }

# comprobación: todo lo que el index necesita debe existir
$NEED = @'
audio\albumes\patlanaxolomeh-ajolotes-en-vuelo\02._Vals_Del_Bosque.mp3
audio\albumes\patlanaxolomeh-ajolotes-en-vuelo\03._Patlānāxōlōmeh_-_Ajolotes_En_Vuelo.mp3
audio\albumes\quimera-electrotango\15._Jueves_De_Lluvia.mp3
audio\albumes\quimera-electrotango\16._Libertad_Real.mp3
audio\albumes\quimera-electrotango\17._Utopía_Del_Despertar.mp3
audio\albumes\quimera-electrotango\18._La_Idea_En_El_País_De_Las_Pesadillas.mp3
audio\albumes\quimera-electrotango\20._Tango_De_Obscuridad.mp3
audio\albumes\quimera-electrotango\21._Tango_Crepuscular.mp3
audio\albumes\quimera-electrotango\22._Tango_de_Luz_2.0.mp3
audio\albumes\quimera-electrotango\23._Tango_De_Luz.mp3
audio\albumes\quimera-electrotango\26._Tango_Eterno.mp3
audio\narraciones\QUIMERA_ENIGMA.mp3
img\galeria\01-ecosistema\Belerofonte.webp
img\galeria\01-ecosistema\Belerofonte_Negro.webp
img\galeria\01-ecosistema\Pegaso.webp
img\galeria\01-ecosistema\Pegaso_Negro.webp
img\galeria\01-ecosistema\Quimera.webp
img\galeria\01-ecosistema\Quimera_Ecosistema01.webp
img\galeria\01-ecosistema\Quimera_Negro.webp
img\galeria\01-ecosistema\Quimeratrix.webp
img\galeria\02-que-es-quimera\BMI.webp
img\galeria\02-que-es-quimera\BMI01.webp
img\galeria\02-que-es-quimera\EDP.webp
img\galeria\02-que-es-quimera\EDP01.webp
img\galeria\02-que-es-quimera\IATAC.webp
img\galeria\02-que-es-quimera\IATAC01.webp
img\galeria\02-que-es-quimera\IM.webp
img\galeria\02-que-es-quimera\IM01.webp
img\galeria\02-que-es-quimera\MA.webp
img\galeria\02-que-es-quimera\MA01.webp
img\galeria\02-que-es-quimera\MBE.webp
img\galeria\02-que-es-quimera\MBE01.webp
img\galeria\02-que-es-quimera\MCS.webp
img\galeria\02-que-es-quimera\MCS01.webp
img\galeria\02-que-es-quimera\MGB.webp
img\galeria\02-que-es-quimera\MGB01.webp
img\galeria\02-que-es-quimera\MWCC.webp
img\galeria\02-que-es-quimera\MWCC01.webp
img\galeria\02-que-es-quimera\QE_glitch_A.webp
img\galeria\02-que-es-quimera\QE_glitch_E.webp
img\galeria\02-que-es-quimera\QE_glitch_I.webp
img\galeria\02-que-es-quimera\QE_glitch_M.webp
img\galeria\02-que-es-quimera\QE_glitch_Q.webp
img\galeria\02-que-es-quimera\QE_glitch_R.webp
img\galeria\02-que-es-quimera\QE_glitch_U.webp
img\galeria\02-que-es-quimera\Quimera_QE.webp
img\galeria\02-que-es-quimera\Quimera_QE_Mod.webp
img\galeria\02-que-es-quimera\TMC.webp
img\galeria\02-que-es-quimera\TMC01.webp
img\galeria\03-mision\ECQ.webp
img\galeria\03-mision\M_glitch_A.webp
img\galeria\03-mision\M_glitch_E.webp
img\galeria\03-mision\M_glitch_I.webp
img\galeria\03-mision\M_glitch_M.webp
img\galeria\03-mision\M_glitch_Q.webp
img\galeria\03-mision\M_glitch_R.webp
img\galeria\03-mision\M_glitch_U.webp
img\galeria\03-mision\QM01_Investigacion.webp
img\galeria\03-mision\QM02_Formacion.webp
img\galeria\03-mision\QM03_Desarrollo.webp
img\galeria\03-mision\QM04_Aplicacion.webp
img\galeria\03-mision\QM05_Transferencia.webp
img\galeria\03-mision\Quimera_M_Mod.webp
img\galeria\03-mision\Quimera_Mision.webp
img\galeria\04-vision\Quimera_V_Mod.webp
img\galeria\04-vision\Quimera_Vision.webp
img\galeria\04-vision\V_glitch_01.webp
img\galeria\04-vision\V_glitch_02.webp
img\galeria\04-vision\V_glitch_03.webp
img\galeria\04-vision\V_glitch_04.webp
img\galeria\04-vision\V_glitch_05.webp
img\galeria\04-vision\V_glitch_06.webp
img\galeria\04-vision\V_glitch_07.webp
img\galeria\04-vision\V_glitch_08.webp
img\galeria\04-vision\V_glitch_09.webp
img\galeria\04-vision\V_glitch_10.webp
img\galeria\04-vision\V_glitch_11.webp
img\galeria\05-principios\P_glitch_01.webp
img\galeria\05-principios\P_glitch_02.webp
img\galeria\05-principios\P_glitch_03.webp
img\galeria\05-principios\P_glitch_04.webp
img\galeria\05-principios\P_glitch_05.webp
img\galeria\05-principios\P_glitch_06.webp
img\galeria\05-principios\P_glitch_07.webp
img\galeria\05-principios\P_glitch_08.webp
img\galeria\05-principios\P_glitch_09.webp
img\galeria\05-principios\P_glitch_10.webp
img\galeria\05-principios\P_glitch_11.webp
img\galeria\05-principios\Quimera_P_Mod.webp
img\galeria\05-principios\Quimera_Principios.webp
img\galeria\06-desarrollo\D_glitch_A.webp
img\galeria\06-desarrollo\D_glitch_E.webp
img\galeria\06-desarrollo\D_glitch_I.webp
img\galeria\06-desarrollo\D_glitch_M.webp
img\galeria\06-desarrollo\D_glitch_Q.webp
img\galeria\06-desarrollo\D_glitch_R.webp
img\galeria\06-desarrollo\D_glitch_U.webp
img\galeria\06-desarrollo\Quimera_D_Mod.webp
img\galeria\06-desarrollo\Quimera_Desarrollo.webp
img\galeria\07-mitologia\01-borrador_T-P.webp
img\galeria\07-mitologia\02-Teoria-Preg.webp
img\galeria\07-mitologia\03-HECE.webp
img\galeria\07-mitologia\04-MHDC.webp
img\galeria\07-mitologia\MDQ_glitch_01.webp
img\galeria\07-mitologia\MDQ_glitch_02.webp
img\galeria\07-mitologia\MDQ_glitch_03.webp
img\galeria\07-mitologia\MDQ_glitch_04.webp
img\galeria\07-mitologia\MDQ_glitch_05.webp
img\galeria\07-mitologia\MDQ_glitch_06.webp
img\galeria\07-mitologia\MDQ_glitch_07.webp
img\galeria\07-mitologia\MDQ_glitch_08.webp
img\galeria\07-mitologia\MDQ_glitch_09.webp
img\galeria\07-mitologia\MDQ_glitch_10.webp
img\galeria\07-mitologia\MDQ_glitch_11.webp
img\galeria\07-mitologia\MDQ_glitch_12.webp
img\galeria\07-mitologia\MDQ_glitch_13.webp
img\galeria\07-mitologia\MDQ_glitch_14.webp
img\galeria\07-mitologia\Mod_00.webp
img\galeria\07-mitologia\Mod_01.webp
img\galeria\07-mitologia\Mod_02.webp
img\galeria\07-mitologia\Mod_03.webp
img\galeria\07-mitologia\Mod_04.webp
img\galeria\07-mitologia\Mod_05.webp
img\galeria\07-mitologia\Mod_06.webp
img\galeria\07-mitologia\Mod_07.webp
img\galeria\07-mitologia\Mod_08.webp
img\galeria\07-mitologia\Mod_09.webp
img\galeria\07-mitologia\Mod_10.webp
img\galeria\07-mitologia\Mod_11.webp
img\galeria\07-mitologia\Mod_12.webp
img\galeria\07-mitologia\Mod_13.webp
img\galeria\07-mitologia\Mod_14.webp
img\galeria\07-mitologia\Quimera_MDQ.webp
img\galeria\08-banda-sonora\Quimera_Electrotango.webp
img\galeria\08-banda-sonora\Quimera_Electrotango_1600x900.webp
img\identidad\Emblema_QuimeraC3.webp
img\identidad\Quimera_icon.png
img\identidad\Quimera_icon.webp
img\identidad\drgizmogwai.png
img\identidad\drgizmogwai.webp
img\patlanaxolomeh\Patlanaxolomeh_Titulo.png
img\patlanaxolomeh\Patlanaxolomeh_Titulo.webp
modelos\Belerofonte_Pegaso.glb
modelos\Quimera.glb
'@
$missing = @(); foreach ($r in ($NEED -split "`r?`n")) { if ($r.Trim() -and -not (Test-Path -LiteralPath (Join-Path $Repo $r))) { $missing += $r } }
# lo que quede suelto en la raíz
$loose = Get-ChildItem -LiteralPath $Repo -File | Where-Object { $_.Name -notin @('index.html', 'clima.json', '.gitattributes', 'desktop.ini') } | ForEach-Object { $_.Name }

$Log.Add(''); $Log.Add("Movidos: $moved · Ya en su lugar: $skipped · No encontrados: $absent")
if ($missing.Count) { $Log.Add('FALTAN (el index los usa):'); $missing | ForEach-Object { $Log.Add("  $_") } } else { $Log.Add('Comprobación: el index encuentra todos sus archivos.') }
if ($loose) { $Log.Add('Quedan en la raíz (revisar):'); $loose | ForEach-Object { $Log.Add("  $_") } }
$logFile = Join-Path (Split-Path -Parent $Repo) 'QuimeraC3-GAAV_organizacion_log.txt'
[System.IO.File]::WriteAllLines($logFile, $Log, (New-Object System.Text.UTF8Encoding($true)))
Write-Host ''; Write-Host "Movidos: $moved   Ya en su lugar: $skipped   No encontrados: $absent" -ForegroundColor Green
if ($missing.Count) { Write-Host "ATENCIÓN: faltan $($missing.Count) archivos que el index usa (ver el registro)." -ForegroundColor Yellow } else { Write-Host 'Comprobación: el index encuentra todos sus archivos.' -ForegroundColor Green }
Write-Host "Registro: $logFile"
Write-Host 'Ahora abre GitHub Desktop: verás los archivos «renombrados» (movidos). Escribe un resumen como «v78 · Rostros de una sola pieza, color real de Chipehua Óol y lomas que se suben», Commit y Push.' -ForegroundColor Cyan
Read-Host 'Enter para cerrar'
