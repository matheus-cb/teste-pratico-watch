@echo off
set PATH=C:\flutter\bin;%PATH%
cd /d C:\projetos\teste-pratico-watch
flutter run -d web-server --web-port 8080 --web-hostname localhost
