@echo off
rem verifica que los datos fueron escritos correctamente en el disco
@verify on

rem Debes copiar la siguiente ruta que es
rem "C:\Program Files\Windows Media Player" y agregar
rem al PATH. 
rem Para acceder al reproductor de musica
rem atravez de la terminal tienes que teclear
rem el comando wmplayer.exe

rem limpia la terminal
cls

rem inicializa la variable que contiene la extencion mp3, mp4 etc.
set extencion=
rem asigna extencion de los archivos de audio
set /P extencion="Define la extencion por ejemplo mp3, mp4, wav, wmv: "

rem modifica el nombre de la terminal por defecto
title Lista de reproduccion por terminal

rem funcion pricipal
:inicio
set nombre=


rem asigna el nombre del usuario
set /P nombre="Define Tu Nombre: "
cls

rem compara si la variable nombre esta vacia
if  [%nombre%] == [] (
	echo Debes ingresar un Nombre. Vuelve a intentarlo...

	rem llama a la funcion :inicio
	goto inicio
	cls

) else (
	if exist *.%extencion% (
		echo Hola %nombre% iniciamos...
		pause

		cls

		rem llama a la funcion :musicList
		goto menu
	) else (
		echo %nombre% No existen los archivos de audio con ese formato que definiste 
		echo agrega los archivos y vuelva a intentarlo. FIN DEL SCRIPT...   

		rem realiza una pausa
		pause

		cls

		rem termina el script
		exit 
	)
)


rem funcion menu
:menu
cls

rem set opcion=
echo ---Menu---
echo 1- Reporducir lista de audio completa
echo 2- Ingresar nueva extencion como mp3, mp4
echo 3- Mostrar lista de audios
echo 4- Salir
set /P opcion="seleccione opcion " 
if %opcion%==1 (
 	goto musicList
 	)
if  %opcion%==2 (
	set /p extencion="Define la extencion por ejemplo mp3, mp4, wav, wmv: "
	pause
	goto menu
 	)
if  %opcion%==3 (
 	goto mostrarLista
 	pause
 	goto menu
 	)
if  %opcion%==4 (
 	echo Fin. Saludos %nombre% y Exitos Totales !!!...
 	pause
 	exit
 	)


rem  funcion que visualiza los archivos que existen
:mostrarLista
cls
echo Lista de temas:
echo ---------------
FOR %%n IN (*.%extencion%) DO ( 
	echo %%n
	
 )
pause
goto menu


rem funcion que reproduce la lista de musica
:musicList
cls 
FOR %%n IN (*.%extencion%) DO ( 
	echo Nombre del tema : %%n
	"%%n"

	echo Al finalizar el tema Presione una tecla en la Terminal...
	pause > nul
	
)
cls
echo %nombre% la lista de reproduccion llego a su Fin.

rem termina una o mas tareas
taskkill /im wmplayer.exe > nul
goto menu

