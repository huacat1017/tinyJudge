file=$(basename "$1")
foldername=$(dirname "$1")
extension="${1##*.}"
filename="${file%.*}"
chmod u+x ./bin/$filename
./bin/$filename
echo
