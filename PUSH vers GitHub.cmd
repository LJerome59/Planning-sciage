@echo off
chcp 65001 >nul
cd /d "%~dp0"

echo ==========================================
echo  PUSH vers GitHub - Planning de sciage
echo ==========================================
echo.

git rev-parse --is-inside-work-tree >nul 2>&1
if errorlevel 1 (
  echo ERREUR : ce dossier n'est pas encore un depot Git.
  echo Faites d'abord : git init / git remote add origin ... / premier push.
  echo.
  pause
  exit /b 1
)

git branch -M main >nul 2>&1

echo Ajout des fichiers HTML...
git add "Planning de sciage_V2.html" "Besoins billes_V1.html" "Plan de sciage_V6.html"
if errorlevel 1 (
  echo ERREUR : impossible d'ajouter les fichiers.
  pause
  exit /b 1
)

git diff --cached --quiet
if errorlevel 1 (
  echo Creation du commit...
  git commit -m "Mise a jour planning - %date% %time%"
  if errorlevel 1 (
    echo ERREUR : commit impossible. Verifiez la configuration git user.name / user.email.
    pause
    exit /b 1
  )
) else (
  echo Aucune modification a committer.
)

echo.
echo Envoi vers GitHub...
git push -u origin main
if errorlevel 1 (
  echo ERREUR : push impossible. Verifiez la connexion Internet et vos droits sur le depot.
) else (
  echo OK : les fichiers sont sur GitHub. GitHub Pages se met a jour en quelques secondes.
)
echo.
pause
