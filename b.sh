set -x
mkdir -p bin
g++ -g -O2 -std=gnu++20 -lm -o ./bin/$1 $1.cpp
chmod 777 ./bin/$1 
