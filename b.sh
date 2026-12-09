file=$(basename "$1")
foldername=$(dirname "$1")
extension="${1##*.}"
filename="${file%.*}"
bin=./bin/$filename
src="$foldername/$filename".cpp

mkdir -p bin

if [[ ! -f "$bin" || "$src" -nt "$bin" ]]; then
    echo "g++ -g -O2 -std=gnu++20 -lm -o $bin -w -fmax-errors=3 $src"
    g++ -g -O2 -std=gnu++20 -lm -o $bin -w -fmax-errors=3 $src \
    && chmod u+x ./bin/$filename
    if [ $? -ne 0 ]; then
        exit 1
    else
        echo "build: $src was compiled successfully"
    fi
else
    echo "build: $src is up to date."
fi
