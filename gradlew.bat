@echo off
:: ------------------------------------------------------------------
:: Gradle startup script for Windows
:: ------------------------------------------------------------------

if "%DEBUG%" == "" set DEBUG=false
set DIRNAME=%~dp0
if "%DIRNAME%" == "" set DIRNAME=.
set APP_BASE_NAME=gradlew
set APP_HOME=%DIRNAME%

set DEFAULT_JVM_OPTS=-Xmx64m

rem Add default JVM options here. You can also use JAVA_OPTS and GRADLE_OPTS to pass JVM options to this script.
set JVM_OPTS=%DEFAULT_JVM_OPTS%

set GRADLE_HOME=
set CLASSPATH=%APP_HOME%\gradle\wrapper\gradle-wrapper.jar

rem Determine Java command to use to start the JVM.
if not defined JAVA_HOME goto findJavaFromPath
set JAVA_EXE=%JAVA_HOME%\bin\java.exe
if exist "%JAVA_EXE%" goto init
echo JAVA_HOME is set to an invalid directory: %JAVA_HOME%
goto fail

:findJavaFromPath
set JAVA_EXE=java
%JAVA_EXE% -version >NUL 2>&1
if "%ERRORLEVEL%"=="0" goto init
echo JAVA_HOME is not set and no 'java' command could be found in your PATH.
goto fail

:init
rem Execute Gradle
"%JAVA_EXE%" %JVM_OPTS% -classpath "%CLASSPATH%" org.gradle.wrapper.GradleWrapperMain %*
goto end

:fail
echo.
echo Please set the JAVA_HOME variable to a valid Java installation directory.
echo.
exit /b 1

:end