file=$(basename "$1")
foldername=$(dirname "$1")
extension="${1##*.}"
filename="${file%.*}"
chmod u+x ./bin/$filename

NOCOLOR='\033[0m'
RED='\033[0;31m'
GREEN='\033[0;32m'

if [ -e $foldername/$filename.out ]
then
    time ./bin/$filename < $foldername/$filename.in > $foldername/"$filename"_run.out
    echo "-----------"
    diff --color -B -u $foldername/$filename.out $foldername/"$filename"_run.out
    if [ $? -eq 0 ]; then
        echo -e "${GREEN}Accepted${NOCOLOR}"
    else
        echo "-----------"
        echo -e "${RED}Wrong Answer${NOCOLOR}"
    fi
else
    time ./bin/$filename < $foldername/$filename.in
fi
