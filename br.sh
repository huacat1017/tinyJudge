file=$(basename "$1")
foldername=$(dirname "$1")
extension="${1##*.}"
filename="${file%.*}"
./b.sh $1
if [ -e $foldername/$filename.in ]
then
    ./ir.sh $1
else
    ./r.sh $1
fi