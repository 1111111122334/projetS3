@echo off
REM Chemin vers Tomcat
set TOMCAT_HOME=C:\apache-tomcat-10.1.48-windows-x64\apache-tomcat-10.1.48

REM Chemin vers le projet
set PROJECT_DIR=%~dp0

REM Copier le WAR (ou fichier du projet) vers Tomcat webapps
copy "%PROJECT_DIR%projetS3.war" "%TOMCAT_HOME%\webapps\" /Y

REM Redémarrer Tomcat
call "%TOMCAT_HOME%\bin\shutdown.bat"
call "%TOMCAT_HOME%\bin\startup.bat"
