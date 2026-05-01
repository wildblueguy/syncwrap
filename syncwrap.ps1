# - Supports running Syncthing as a service, while keeping its executable and presumably its output at paths that aren't mounted immediately
# - Must replace PROGRAM_FILES_PATH and APP_DATA_PATH below
do {
  echo 'Waiting 5s and testing Syncthing path...'
  Start-Sleep -Seconds 5
} while (-not $(Test-Path PROGRAM_FILES_PATH\syncthing\syncthing.exe))
echo 'Found Syncthing'
if (-not $(Test-Path APP_DATA_PATH)) {
  mkdir APP_DATA_PATH
}
PROGRAM_FILES_PATH\syncthing\syncthing.exe --home APP_DATA_PATH\syncthing > APP_DATA_PATH\syncwrap-out.txt