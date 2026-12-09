file=$(basename "$1")
foldername=$(dirname "$1")
extension="${1##*.}"
filename="${file%.*}"
set -x
mkdir -p bin
g++ -g -O2 -std=gnu++11 -static -lm -o ./bin/$filename "$foldername/$filename".cpp
chmod u+x ./bin/$filename
