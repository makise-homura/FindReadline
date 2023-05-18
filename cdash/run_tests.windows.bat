@echo off
set http_proxy=http://192.168.0.2:8080
set https_proxy=http://192.168.0.2:8080
ctest -j32 -S local.cmake -V
rmdir /q /s "%USERPROFILE%\FindReadline Tests"
