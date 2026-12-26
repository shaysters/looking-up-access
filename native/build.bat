@echo off
call "C:\Program Files (x86)\Microsoft Visual Studio\2022\BuildTools\VC\Auxiliary\Build\vcvars64.bat" >nul 2>nul
cd /d "%~dp0"
if not exist out mkdir out
cl /nologo /LD /O2 /MT /W3 /Brepro /D_CRT_SECURE_NO_WARNINGS /I..\third_party\godot-headers lookingup_speech.c /Fo:out\ /Fe:out\lookingup_speech.dll /link /Brepro
