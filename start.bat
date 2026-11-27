@echo off
setlocal
cd /d "%~dp0" || exit /b 1

where java >nul 2>&1 || (echo Eroare: java nu este disponibil. Instalati un JDK. & exit /b 1)
where javac >nul 2>&1 || (echo Eroare: javac nu este disponibil. Instalati un JDK. & exit /b 1)
if not defined SQLITE_JDBC_JAR set "SQLITE_JDBC_JAR=%CD%\lib\sqlite-jdbc-3.8.11.2.jar"
if not exist "%SQLITE_JDBC_JAR%" (
    echo Eroare: driverul SQLite JDBC nu a fost gasit: "%SQLITE_JDBC_JAR%"
    echo Consultati README.md pentru instalare.
    exit /b 1
)

if not exist ".build\classes" mkdir ".build\classes" || exit /b 1
javac -encoding UTF-8 -sourcepath src -d ".build\classes" "src\Main.java"
if errorlevel 1 exit /b 1
java "-D2dJavaGame.project=%CD%" -cp ".build\classes;res;%SQLITE_JDBC_JAR%" Main
exit /b %errorlevel%
