@echo off
cd /d "%~dp0"
echo [1/5] How To Use: ./calc /ver version  ./calc 10+10  Calculator: 20
echo [2/5] Please Wait. Downloading Python
set "PY=%LOCALAPPDATA%\Programs\Python\Python313\python.exe"
if not exist "%PY%" (
    echo [3/5] Please Wait. Preparing Python Setup
    powershell -Command "[Net.ServicePointManager]::SecurityProtocol='Tls12'; iwr https://www.python.org/ftp/python/3.13.1/python-3.13.1-amd64.exe -OutFile $env:TEMP\py.exe; Start-Process $env:TEMP\py.exe -ArgumentList '/quiet PrependPath=1 Include_test=0' -Wait"
) else (
    echo [3/5] Python already installed
)
echo [4/5] Python Downloaded. Installing PIP's
set "PYTHONPATH=%USERPROFILE%\Calculator\pips"
"%PY%" -m pip install --target "%USERPROFILE%\Calculator\pips" altgraph annotated-doc annotated-types anyio apkpy auto-py-to-exe bottle bottle-websocket certifi cffi charset-normalizer click comtypes Eel fastapi future gevent gevent-websocket greenlet h11 httptools idle idna imageio-ffmpeg importlib_resources linkify-it-py markdown-it-py mdit-py-plugins mdurl numpy opencv-contrib-python opentelemetry-api packaging pefile pillow platformdirs psutil py2apk pycparser pydantic pydantic_core pygame-ce Pygments pygrabber pyinstaller pyinstaller-hooks-contrib pyparsing pysdl2-dll python-dotenv pywin32-ctypes PyYAML requests rich scapy setuptools sounddevice starlette textual typing_extensions typing-inspection urllib3 uvicorn watchfiles websockets window zope.event zope.interface zxing-cpp
echo [5/5]