<# :
@echo off

:debutpap
setlocal enabledelayedexpansion
chcp 65001 > nul
title  Pocket-AP 🔒


REM Definir le dossier de base
set dossier=AP

if not exist "%dossier%" (
    mkdir "%dossier%"
    echo Dossier cree : %dossier%
) else (
    echo Dossier existe deja : %dossier%
)

if not exist "%dossier%\action" (
    mkdir "%dossier%\action"
    echo Dossier cree : %dossier%\action
) else (
    echo Dossier existe deja : %dossier%\action
)

:: Définir les codes de couleur ANSI pour le texte
set "BLACK=[30m"
set "RED=[31m"
set "GREEN=[32m"
set "YELLOW=[33m"
set "BLUE=[34m"
set "MAGENTA=[35m"
set "CYAN=[36m"
set "WHITE=[37m"
set "RESET=[0m"

:: Définir les codes de couleur ANSI pour le fond
set "BG_BLACK=[40m"
set "BG_RED=[41m"
set "BG_GREEN=[42m"
set "BG_YELLOW=[43m"
set "BG_BLUE=[44m"
set "BG_MAGENTA=[45m"
set "BG_CYAN=[46m"
set "BG_WHITE=[47m"

cls
echo.
echo.
echo.        V1.0
echo.
echo.
echo. !YELLOW!
echo 		██████║ ██║ ██║ ██████║ ██████║ ██████║  ███████║ ██████║       ██████║ ██████║
echo 		██╔═══╝ ██║ ██║ ██╔═██║   ██╔═╝ ██╔══██║ ██╔══██║   ██╔═╝       ██╔═██║ ██╔═██║
echo 		██║     ██████║ ██████║   ██║   ███████║ ██║  ██║   ██║  █████╗ ██████║ ██████║   
echo 		██╚═══╗ ██╔═██║ ██╔═██║   ██║   ██╔══██║ ██╚══██║   ██║  ╚════╝ ██╔═██║ ██╔═══╝
echo 		██████║ ██║ ██║ ██║ ██║   ██║   ███████║ ███████║   ██║         ██║ ██║ ██║     
echo 		╚═════╝ ╚═╝ ╚═╝ ╚═╝ ╚═╝   ╚═╝   ╚══════╝ ╚══════╝   ╚═╝         ╚═╝ ╚═╝ ╚═╝ 
echo.!RESET!
echo.
echo.
echo   Par CAPOAPK
echo   Copyright 2026 © "AP-Pocket"
echo   Tous droits reserves et toute reproduction est strictement interdite.
echo.
for /f "usebackq delims=" %%I in (`powershell -noprofile "iex (Get-Content '%~f0' -Raw)"`) do (
    set "ACTION=%%I"
)

if "%ACTION%"=="" (
    echo [ERREUR] Aucune action recue de l'interface.
    pause
    exit /b
)

:: 3. Saut vers le label

goto :%ACTION%

:: ---------------------------------------------------------
:: TES LABELS BATCH
:: ---------------------------------------------------------

:Bouton1
:menuchif
cls
title  AP-Pocket 🔓
echo. ╭────────────────────────────────────────╮
echo.      Outil de Chiffrement/Déchiffrement 
echo. ╰────────────────────────────────────────╯
echo.
echo 			1. Chiffrer un fichier
echo 			2. Déchiffrer un fichier
echo 			3. Quitter
echo.
set /p choix=Choisissez une option (1/2/3) :

if "%choix%"=="1" (
    call :chiffrer
    pause
    goto menuchif
) else if "%choix%"=="2" (
    call :dechiffrer
    pause
    goto menuchif
) else if "%choix%"=="3" (
goto debutpap
) else (
    echo Option invalide. Veuillez réessayer.
    pause
    goto menuchif
)

:chiffrer
echo.
echo. ╭────────────────────────────────────────╮
echo.      Chiffrement du fichier
echo. ╰────────────────────────────────────────╯
echo.

set "inputFile=ap\action\fichier pas chiffrer.txt"
set "outputFile=ap\action\fichier chiffrer.txt"

if not exist "%inputFile%" (
    echo Le fichier source n'existe pas : %inputFile%
    exit /b
)

powershell -Command "$key = New-Object Byte[] 32; $rng = [System.Security.Cryptography.RandomNumberGenerator]::Create(); $rng.GetBytes($key); $keyBase64 = [System.Convert]::ToBase64String($key); Write-Host \"Votre clé de chiffrement (à conserver absolument) : $keyBase64\" -ForegroundColor Green; $aes = [System.Security.Cryptography.Aes]::Create(); $aes.Key = [System.Convert]::FromBase64String($keyBase64); $aes.IV = New-Object Byte[] 16; $rng.GetBytes($aes.IV); $encryptor = $aes.CreateEncryptor($aes.Key, $aes.IV); $fsInput = New-Object System.IO.FileStream('%inputFile%', [System.IO.FileMode]::Open, [System.IO.FileAccess]::Read); $fsOutput = New-Object System.IO.FileStream('%outputFile%', [System.IO.FileMode]::Create, [System.IO.FileAccess]::Write); $fsOutput.Write($aes.IV, 0, 16); $csEncrypt = New-Object System.Security.Cryptography.CryptoStream($fsOutput, $encryptor, [System.Security.Cryptography.CryptoStreamMode]::Write); $fsInput.CopyTo($csEncrypt); $csEncrypt.Close(); $fsOutput.Close(); $fsInput.Close(); Write-Host 'Fichier chiffré avec succès : %outputFile%' -ForegroundColor Green"
exit /b

:dechiffrer
echo.
echo. ╭────────────────────────────────────────╮
echo.      Déchiffrement du fichier
echo. ╰────────────────────────────────────────╯
echo.

set "inputFile=ap\action\fichier chiffrer.txt"
set "outputFile=ap\action\fichier pas chiffrer.txt"

if not exist "%inputFile%" (
    echo Le fichier chiffré n'existe pas : %inputFile%
    exit /b
)

set /p key=Entrez votre clé de déchiffrement :

powershell -Command "$aes = [System.Security.Cryptography.Aes]::Create(); $aes.Key = [System.Convert]::FromBase64String('%key%'); $fsInput = New-Object System.IO.FileStream('%inputFile%', [System.IO.FileMode]::Open, [System.IO.FileAccess]::Read); $iv = New-Object Byte[] 16; $fsInput.Read($iv, 0, 16); $aes.IV = $iv; $decryptor = $aes.CreateDecryptor($aes.Key, $aes.IV); $csDecrypt = New-Object System.Security.Cryptography.CryptoStream($fsInput, $decryptor, [System.Security.Cryptography.CryptoStreamMode]::Read); $fsOutput = New-Object System.IO.FileStream('%outputFile%', [System.IO.FileMode]::Create, [System.IO.FileAccess]::Write); $csDecrypt.CopyTo($fsOutput); $fsOutput.Close(); $csDecrypt.Close(); $fsInput.Close(); Write-Host 'Fichier déchiffré avec succès : %outputFile%' -ForegroundColor Green"
exit /b


:Bouton2
cls
title  AP-Pocket 🔓
:menucompre
cls
setlocal enabledelayedexpansion

echo. ╭────────────────────────────────────────╮
echo.      COMPRESSEUR
echo. ╰────────────────────────────────────────╯
echo.
echo 			1. Compresser le fichier
echo 			2. Decompresser le fichier
echo 			3. Quitter
echo.
set /p choice="Option : "

if "%choice%"=="1" goto compress_file
if "%choice%"=="2" goto decompress_file
if "%choice%"=="3" goto debutpap
goto menucompre

:compress_file
set /p filename="Nom du fichier texte (ex: texte) : "
set "input=ap\action\%filename%.txt"
set "output=ap\action\%filename%.gz"

set "dict=le=1;la=2;de=3;et=4;des=5;les=6;en=7;un=8;une=9;du=10;a=12;est=13;pour=15;pas=16;sur=17"

powershell -Command "$dict=@{}; '%dict%'.Split(';') | %%{ $p=$_.Split('='); $dict[$p[0]]=$p[1] }; $txt = [System.IO.File]::ReadAllText('%input%', [System.Text.Encoding]::UTF8); $dict.Keys | %%{ $txt = $txt -replace '\b' + $_ + '\b', $dict[$_] }; $bytes = [System.Text.Encoding]::UTF8.GetBytes($txt); $ms = New-Object System.IO.MemoryStream; $gzip = New-Object System.IO.Compression.GZipStream($ms, [System.IO.Compression.CompressionMode]::Compress); $gzip.Write($bytes, 0, $bytes.Length); $gzip.Close(); [System.IO.File]::WriteAllBytes('%output%', $ms.ToArray())"

echo Termine ! Le fichier GZ est pret.
pause
goto menucompre

:decompress_file
set /p filename="Nom du fichier (sans extension) : "
set "input=ap\action\%filename%.gz"
set "output=ap\action\%filename%_restored.txt"

set "dict=le=1;la=2;de=3;et=4;des=5;les=6;en=7;un=8;une=9;du=10;a=12;est=13;pour=15;pas=16;sur=17"

powershell -Command "$dict=@{}; '%dict%'.Split(';') | %%{ $p=$_.Split('='); $dict[$p[1]]=$p[0] }; $bytes = [System.IO.File]::ReadAllBytes('%input%'); $ms = New-Object System.IO.MemoryStream(@(,$bytes)); $gzip = New-Object System.IO.Compression.GZipStream($ms, [System.IO.Compression.CompressionMode]::Decompress); $reader = New-Object System.IO.MemoryStream; $gzip.CopyTo($reader); $raw = [System.Text.Encoding]::UTF8.GetString($reader.ToArray()); $dict.Keys | %%{ $raw = $raw -replace '\b' + $_ + '\b', $dict[$_] }; [System.IO.File]::WriteAllText('%output%', $raw, [System.Text.Encoding]::UTF8)"

echo Fichier restaure avec accents corrects !
pause
goto menucompre


:Bouton3
cls
:coffrecode
cls
cd /d "%~dp0"

set "dataDir=ap\utilisateur"
set "keyFile=%dataDir%\key.secret"
set "dbFile=%dataDir%\memoire.aes"

if not exist "%dataDir%" mkdir "%dataDir%"

echo [INIT] Verification des fichiers systeme...

if not exist "%keyFile%" (
    echo [INIT] Creation de la cle de chiffrement...
    powershell -NoProfile -Command "$r=[System.Security.Cryptography.RandomNumberGenerator]::Create(); $k=New-Object Byte[] 32; $r.GetBytes($k); [System.IO.File]::WriteAllText('%keyFile%', [System.Convert]::ToBase64String($k))"
)

if not exist "%dbFile%" (
    echo [INIT] Creation de la memoire chiffree...
    :: On crée une première entrée pour initialiser le fichier
    call :EcrireMemoire "bonjour" "Salut humain, je suis operationnel."
)

cls
echo.

:boucle_chat
title  AP-Pocket 🔓
echo.
set "question="
set /p "question=[ !GREEN!Vous!RESET! ] "

if "%question%"=="" goto boucle_chat
if /i "%question%"=="exit" exit

set "reponse_trouvee="
:: On envoie la question à une variable d'environnement pour PowerShell
set "SEARCH_Q=%question%"

for /f "usebackq delims=" %%R in (`powershell -NoProfile -Command "$k=[System.Convert]::FromBase64String([System.IO.File]::ReadAllText('%keyFile%')); try { $b=[System.IO.File]::ReadAllBytes('%dbFile%'); $iv=$b[0..15]; $c=$b[16..($b.Length-1)]; $aes=[System.Security.Cryptography.Aes]::Create(); $aes.Key=$k; $aes.IV=$iv; $d=$aes.CreateDecryptor(); $ms=New-Object System.IO.MemoryStream; $ms.Write($c,0,$c.Length); $ms.Position=0; $cs=New-Object System.Security.Cryptography.CryptoStream($ms,$d,[System.Security.Cryptography.CryptoStreamMode]::Read); $sr=New-Object System.IO.StreamReader($cs); while($l=$sr.ReadLine()){ $p=$l -split ':::'; if($p[0] -eq $env:SEARCH_Q){ Write-Output $p[1]; exit } } } catch {}"`) do (
    set "reponse_trouvee=%%R"
)

if defined reponse_trouvee (
    echo [ !GREEN!AP!RESET! ] !reponse_trouvee!
) else (
    echo [ !GREEN!AP!RESET! ] Je ne connais pas la reponse.
    set /p "nouvelle_reponse=Que dois-je repondre ? : "
    
    :: Apprentissage
    if not "!nouvelle_reponse!"=="" (
        call :EcrireMemoire "!question!" "!nouvelle_reponse!"
        echo [SYSTEM] Appris et chiffre.
    )
)

goto boucle_chat


:EcrireMemoire
set "Q_ADD=%~1"
set "A_ADD=%~2"

powershell -NoProfile -Command ^
 "$k=[System.Convert]::FromBase64String([System.IO.File]::ReadAllText('%keyFile%'));" ^
 "$plain=''; " ^
 "if (Test-Path '%dbFile%') { " ^
 "  try { " ^
 "    $b=[System.IO.File]::ReadAllBytes('%dbFile%'); " ^
 "    if($b.Length -gt 16){ " ^
 "      $iv=$b[0..15]; $c=$b[16..($b.Length-1)]; " ^
 "      $aes=[System.Security.Cryptography.Aes]::Create(); $aes.Key=$k; $aes.IV=$iv; " ^
 "      $d=$aes.CreateDecryptor(); " ^
 "      $ms=New-Object System.IO.MemoryStream; $ms.Write($c,0,$c.Length); $ms.Position=0; " ^
 "      $cs=New-Object System.Security.Cryptography.CryptoStream($ms,$d,[System.Security.Cryptography.CryptoStreamMode]::Read); " ^
 "      $sr=New-Object System.IO.StreamReader($cs); $plain=$sr.ReadToEnd(); $sr.Close(); " ^
 "    } " ^
 "  } catch {} " ^
 "} " ^
 "$newEntry=$env:Q_ADD + ':::' + $env:A_ADD + [Environment]::NewLine; " ^
 "$final=$plain + $newEntry; " ^
 "$aesEnc=[System.Security.Cryptography.Aes]::Create(); $aesEnc.Key=$k; $aesEnc.GenerateIV(); " ^
 "$enc=$aesEnc.CreateEncryptor(); " ^
 "$msEnc=New-Object System.IO.MemoryStream; " ^
 "$csEnc=New-Object System.Security.Cryptography.CryptoStream($msEnc,$enc,[System.Security.Cryptography.CryptoStreamMode]::Write); " ^
 "$sw=New-Object System.IO.StreamWriter($csEnc); $sw.Write($final); $sw.Close(); " ^
 "$res=$aesEnc.IV + $msEnc.ToArray(); " ^
 "[System.IO.File]::WriteAllBytes('%dbFile%', $res);"
 
exit /b


#>
Add-Type -AssemblyName System.Windows.Forms

$form = New-Object System.Windows.Forms.Form
$form.Text = "Pocket-AP"
$form.Size = "300,250"
$form.StartPosition = "CenterScreen"
$form.Topmost = $true

$btn1 = New-Object System.Windows.Forms.Button
$btn1.Text = "Chiffrement/Dechiffrement"
$btn1.Location = "50,30"
$btn1.Size = "200,40"
$btn1.Add_Click({ 
    Write-Host "Bouton1" # Envoie la chaine au Batch
    $form.Close() 
})

$btn2 = New-Object System.Windows.Forms.Button
$btn2.Text = "Compresseur"
$btn2.Location = "50,90"
$btn2.Size = "200,40"
$btn2.Add_Click({ 
    Write-Host "Bouton2" # Envoie la chaine au Batch
    $form.Close() 
})

$btn3 = New-Object System.Windows.Forms.Button
$btn3.Text = "Coffre numerique"
$btn3.Location = "50,150"
$btn3.Size = "200,40"
$btn3.Add_Click({ 
    Write-Host "Bouton3" # Envoie la chaine au Batch
    $form.Close() 
})

$form.Controls.Add($btn1)
$form.Controls.Add($btn2)
$form.Controls.Add($btn3)


$null = $form.ShowDialog()


