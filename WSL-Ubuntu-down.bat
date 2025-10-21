@echo off
wsl -d Ubuntu -- bash -ic "cd ~/apache && ./down.sh"
pause