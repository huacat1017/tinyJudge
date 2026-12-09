./b.sh $1
if [ $? -ne 0 ]; then
    exit 1
fi

echo "-----------"

file=$(basename "$1")
foldername=$(dirname "$1")
extension="${1##*.}"
filename="${file%.*}"

if [ -e $foldername/$filename.in ]
then
    ./ir.sh $1
else
    ./r.sh $1
fi
