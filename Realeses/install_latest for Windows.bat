cd ..
cd ..
cd %USERPROFILE%
echo STATUS: Installnig git
winget install git.git
echo STATUS: Installnig python
winget install Python.Python.3.11 --architecture x64
echo STATUS: Installing Pyqt5
python -m pip install --upgrade pip
pip install pyqt5
echo STATUS: Installing 7zip
winget install 7zip
echo STATUS: Downloading Python OS
git clone https://github.com/lukymiklos613-boop/Python-OS/
echo STATUS: Installing Python OS
cd Python-OS/Realeses/Python OS v2.0/2.0 (Latest)/
py setup.py
echo STATUS: Instalation complete
timeout 30
