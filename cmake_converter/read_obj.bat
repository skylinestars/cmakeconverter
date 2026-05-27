
::参数 "输入文件夹（obj目录）、输出文件（全路径）、项目名、lib输出目录"
@echo off
setlocal enabledelayedexpansion
 
:: 创建filelist.txt文件
set file=%2
echo /NOLOGO > %file%
echo /errorReport:prompt >> %file%
echo /MACHINE:x64 >> %file%
echo /SUBSYSTEM:WINDOWS >> %file%
echo /DEF >> %file%
echo /NAME:"%3.dll" >> %file%
echo /IGNORE:4221 >> %file%
echo /NODEFAULTLIB >> %file%

:: 遍历目录下所有.obj文件
for /R %1 %%f in (*.obj) do (
    echo %%f >> %file%
)
echo /OUT:%4/%3.lib >> %file%
 
 
echo Done.
endlocal