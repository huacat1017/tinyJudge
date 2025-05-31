file=$(basename "$1")
foldername=$(dirname "$1")
extension="${1##*.}"
filename="${file%.*}"
chmod 777 ./bin/$filename
time ./bin/$filename < $foldername/$filename.in