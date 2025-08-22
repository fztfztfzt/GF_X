set WORKSPACE=..\..
set LUBAN_DLL=%WORKSPACE%\Tools\luban_examples\Tools\Luban\Luban.dll
set CONF_ROOT=.

dotnet %LUBAN_DLL% ^
    -t client ^
    -c cs-bin ^
    -d bin  ^
    -d json  ^
    --conf %CONF_ROOT%\luban.conf ^
    -x outputCodeDir=%WORKSPACE%\Assets\AAAGame\Scripts\DataTable ^
    -x bin.outputDataDir=%WORKSPACE%\Assets\AAAGame\DataTable ^
    -x json.outputDataDir=%CONF_ROOT%\output

pause