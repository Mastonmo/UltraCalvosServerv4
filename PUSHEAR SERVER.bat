@echo off

echo Bienvenido al pusheador de server, utilizar solo si has hosteado y quieres subir el server a GitHub
pause

git add .
echo Archivos anadidos

:loop1
set /p respuesta="Si ha habido un error, manda pantallazo a @mastonmo, ha ido bien? (S/N) "

if "%respuesta%" == "N" ( exit )

if NOT "%respuesta%" == "S" ( goto :loop1 )
echo:

git commit -m "Actualizacion server"
echo:
:loop2
set /P respuesta="Si ha habido un error, manda pantallazo a @mastonmo, ha ido bien? (S/N) "
if "%respuesta%" == "N" (exit)

if NOT "%respuesta%" == "S" ( goto :loop2 )
echo:
git push origin main
echo:
pause