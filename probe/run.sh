set -x
sw_vers
defaults write com.apple.HIToolbox AppleEnabledInputSources -array-add '<dict><key>Bundle ID</key><string>com.apple.inputmethod.Korean</string><key>InputSourceKind</key><string>Keyboard Input Method</string></dict>' '<dict><key>Bundle ID</key><string>com.apple.inputmethod.Korean</string><key>Input Mode</key><string>com.apple.inputmethod.Korean.2SetKorean</string><key>InputSourceKind</key><string>Input Mode</string></dict>'
defaults write com.apple.HIToolbox AppleGlobalTextInputProperties -dict TextInputGlobalPropertyPerContextInput 0
killall TextInputMenuAgent cfprefsd; sleep 1
./drive prep; ps aux | grep -i korean | grep -v grep
for MODE in log focus unmount paste; do
 rm -f ready; MODE=$MODE ./node_modules/.bin/electron . --no-sandbox > el-$MODE.txt 2>&1 &
 for i in $(seq 40); do [ -f ready ] && break; sleep .5; done; sleep 2
 ./drive $MODE toggle > out-drive-$MODE.txt 2>&1; screencapture -x out-screen-$MODE.png; cat out-drive-$MODE.txt
 wait; echo "=== RESULT $MODE"; cat out-$MODE.log
done
