@ECHO OFF
SETLOCAL ENABLEDELAYEDEXPANSION
CALL :ConfigRun

:ConfigRun
cls
CALL :GetPathForConfig
if exist %pathForConfig% (

For /F "tokens=1* delims==" %%i IN (%pathForConfig%) DO (
        if [%%i]==[test] (
           set cmd%%iOption=-D%%i=%%j
        ) ELSE if [%%i]==[suite] (
           set cmd%%iOption=-D%%i=%%j
        ) ELSE if [%%i]==[launchReportInDefaultBrowser] (
           set launchReportInDefaultBrowser=%%j
        )ELSE (
           set cmd%%iOption=-Dcukes.%%i=%%j
        )
)
) else (
    echo "file doesn't exist"
)
CALL :FinalStep
EXIT /B 0

:FinalStep
set finalRunCmd=mvn clean install %cmdtestOption% %cmdenvironmentOption% %cmdtechstackOption% %cmdsuiteOption% -Dorg.apache.logging.log4j.level=DEBUG -Dcukes.selenium.defaultFindRetries=2

:RunAllure
set RunAllureCmd=mvn allure:serve

cls
echo %finalRunCmd%
CALL %finalRunCmd%
echo %LaunchReport%
if %launchReportInDefaultBrowser%=="true" CALL :GenerateReport
EXIT

:GetPathForConfig
set fileSeparator=\
set workingDir=%CD%
set pathForConfig=%workingDir%%fileSeparator%TestRunner.properties
EXIT /B 0

:ReadProp
cls
CALL:GetRuntimePropPath
For /F "tokens=1* delims==" %%A IN (%RuntimePropPath%) DO (
    IF "%%A"=="report" set file=%%B
)
EXIT /B 0

:GenerateReport
CALL :ReadProp
IF %file%==EXTENT CALL :LaunchExtentReport
IF %file%==ALLURE CALL :GenerateAllureReport
EXIT /B 0


:LaunchExtentReport
echo "lunching extent report in default browser"
start "" "%CD%\target\extent-reports\Index.html"
EXIT /B 0

:GenerateAllureReport
echo "generating allure report" %RunAllureCmd%
CALL %RunAllureCmd%
EXIT /B 0

:GetRuntimePropPath
set workingDir=%CD%
set RuntimePropPath=%workingDir%\src\test\resources\config\properties\runtime.properties
EXIT /B 0

endLocal