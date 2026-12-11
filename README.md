# tinyJudge

**English** | [中文](README_zh.md)

tinyJudge is a lightweight C++ build-and-test environment for competitive programming, available for Linux and WSL. It also provides configuration files for VSCode and Zed IDE to make it easy to run the currently open C++ file.

> Since Dev-C++ and Code::Blocks sucks, I created this setup to simplify compiling and running a single C++ file. It can also help you debug by automatically comparing your output with the expected output.

> This repository contains a highly personal setup, but **you only need a basic understanding of the terminal or command prompt to get started.** If it does not suit you, feel free to modify it heavily or look for another setup that fits your workflow better.


## File Structure

```text
tinyJudge/
├── br.sh       # Build and run the requested source file
├── b.sh        # Build only
├── r.sh        # Run the already-built executable
├── ir.sh       # Run with an input file and optionally compare output
├── clean.sh    # Remove bin/ directories
├── ex.cpp      # Starter C++ template
└── bin/        # Compiled executables
```

## Installation

[Download this repository as a ZIP](https://github.com/huacat1017/tinyJudge/archive/refs/heads/main.zip) and extract it wherever you prefer. Open the extracted folder in your favorite IDE, code editor, or terminal, then write your C++ code anywhere inside the folder.

If you are using Linux, run the following command in the terminal before using tinyJudge for the first time:

```sh
chmod u+x *.sh
```

This makes all scripts executable.


## Using `./br.sh`

Run `br.sh` from the root of this repository and pass the source path **without** the `.cpp` suffix:

```sh
./br.sh main          # Builds and runs main.cpp
./br.sh src/main       # Builds and runs src/main.cpp
./br.sh src/solution   # Builds and runs src/solution.cpp
```

If your code is at `src/main.cpp`, the executable is written to:

```text
bin/main
```

`br.sh` first calls `b.sh`:

1. By default, the source is compiled with `g++` using C++20. You can edit the compiler arguments in `b.sh`, or replace them with the flags required by your online judge.
2. An executable is placed in `bin/`.
3. If the executable is newer than the source, the build is skipped.
4. If compilation fails, the script stops and does not run the old executable.

## Supplying Input and Expected Output

Place test files next to the source (make sure they are in the same directory) and use the same base name:

```text
src/
├── main.cpp
├── main.in
└── main.out
```

Then run:

```sh
./br.sh src/main
```

| Files present | Behavior |
| --- | --- |
| Only `main.cpp` | Runs `bin/main` interactively. |
| `main.cpp` and `main.in` | Redirects `main.in` into standard input. |
| `main.cpp`, `main.in`, and `main.out` | Redirects input, writes `main_run.out`, and compares it with `main.out`. |

If the output matches, the result is shown as `Accepted` and you may get an AC after u submit the code. If it differs, the result is shown as `Wrong Answer`. A Unix `diff` is displayed for mismatches.

For a different source file, use the matching file names:

```text
src/solution.cpp
src/solution.in
src/solution.out
src/solution_run.out
```

## Other Scripts

```sh
./b.sh src/main       # Build only
./r.sh src/main       # Run bin/main only
./ir.sh src/main      # Run with src/main.in when present
./clean.sh            # Remove bin/ directories from the workspace
```

`clean.sh` removes all directories named `bin/`, including the compiled executable directory.

## VSCode

- `F5`: Debug the active file. It does not support automatic input.
- `Ctrl + Shift + B`: Build and run `./br.sh`.

`.vscode/tasks.json` passes the active file to `br.sh`. You can adjust `.vscode/tasks.json` and `.vscode/launch.json` if needed.

## Zed

- `F5`: Debug the active file. It does not support automatic input.
- `Alt + Shift + R`: Run `./br.sh`.

You can also set a keyboard shortcut for a Zed task in `keymap.json`:

```json
"f5": ["task::Spawn", { "task_name": "run cpp" }]
```