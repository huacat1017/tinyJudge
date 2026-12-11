# tinyJudge

## Supported Platform

only Linux / WSL for now\
(I haven't tested Mac cuz I don't have Mac)

IDE config support: VSCode, Zed


## Usage

```sh
./br.sh main # main.cpp
./br.sh src/lol # src/lol.cpp
```

Use `./br.sh` for everyday driving:
- if \<src_name\>.in exists, the script will feed the input file to cin
- if both \<src_name\>.in and \<src_name\>.out exists, it will "eat" the input file and write a file of output, then comparing desired output and actual output using `diff` command.

The other utilities are listed below:

- `./br.sh`: build and run
- `./b.sh`: only build
- `./ir.sh`: runs 
- `./r.sh`: simply runs the file
- `./clean.sh`: clear all the binary file in bin/ folder
- `./ab.sh`: build with designated args of APCS 

## Keyboard Shortcut

> For now only supports VSCode, Zed

### VSCode

- `F5`: Debug the active file (not supporting auto inputing)
- `Ctrl + Shift + B`: Runs `./br.sh` task

### Zed

- `F5`: Debug the active file (not supporting auto inputing)
- `Alt + Shfit + R`: Runs `./br.sh` task

or you can set up keymap to run task in `task.json` quickly:

```json
"f5": ["task::Spawn", { "task_name": "run cpp" }]
```