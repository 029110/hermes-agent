set -x
for MODE in log focus unmount paste; do
 rm -f ready; MODE=$MODE ./node_modules/.bin/electron . --no-sandbox > el-$MODE.txt 2>&1 &
 for i in $(seq 40); do [ -f ready ] && break; sleep .5; done; sleep 2
 ./drive $MODE > out-drive-$MODE.txt 2>&1; screencapture -x out-screen-$MODE.png; cat out-drive-$MODE.txt
 wait; echo "=== RESULT $MODE"; cat out-$MODE.log
done
