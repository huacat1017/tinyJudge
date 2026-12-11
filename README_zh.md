# tinyJudge

**中文** | [English](README.md)

tinyJudge 是一個適合競程的 C++ 編譯與測試輕量環境，適用於 Linux 和 WSL，也提供 VSCode 和 Zed IDE 的設定檔案，方便執行目前開啟的 C++ 檔案。

> 因為 Dev-C++ 和 Code::Blocks 有時實在不太好用 ~~爛透了~~，所以我寫了這套配置，因為自己~~覺得太好用了~~決定公開，它簡化單一 C++ 檔案的編譯與執行。可以「自動比較你的輸出與題目預期輸出」，協助自己 Debug

> 這個 Repo 是非常個人化的配置，**會使用一點 terminal/cmd 就可以上手**，如果覺得不適合也不要勉強自己（或者你可以爆改一頓），網路上有更適合你的 setup，~~你可以乖乖的用 Code:Blocks~~

## 檔案結構

```text
tinyJudge/
├── br.sh       # 編譯並執行指定的原始碼檔案
├── b.sh        # 僅進行編譯
├── r.sh        # 執行已編譯的執行檔
├── ir.sh       # 使用輸入檔執行，並可選擇比較輸出
├── clean.sh    # 移除 bin/ 目錄
├── ex.cpp      # C++ 起始範本
└── bin/        # 編譯完成的執行檔
```

## 安裝

下載這個 repo 的 [zip](https://github.com/huacat1017/tinyJudge/archive/refs/heads/main.zip)，解壓縮到你喜歡的地方，用你最愛的 IDE/程式編輯器/終端機 開啟此資料夾，即可在資料夾任意處寫你的 `cpp` code。

如果使用 Linux，請先在終端機執行：

```sh
chmod u+x *.sh
```

這會讓所有腳本都能被執行。

## 使用 `./br.sh`

請在這個資料夾的根目錄執行 `br.sh`，並傳入不含 `.cpp` 副檔名的原始碼路徑：

```sh
./br.sh main          # 編譯並執行 main.cpp
./br.sh src/main      # 編譯並執行 src/main.cpp
./br.sh src/solution  # 編譯並執行 src/solution.cpp
```

若你的 code 位於 `src/main.cpp`，執行檔會寫入：

```text
bin/main
```

`br.sh` 會先呼叫 `b.sh`：

1. 預設使用 `g++`、C++20 標準編譯原始碼。你可以自行修改 `b.sh` 中的編譯器參數（~或直接複製貼上 Online Judge 的參數~）。
2. 執行檔會放在 `bin/` 中。
3. 如果執行檔比原始碼新，則會跳過編譯。
4. 如果編譯失敗，腳本會停止，不會執行舊的執行檔。

## 提供輸入與預期輸出

請將測試檔案放在原始碼旁邊（確定它們位於同個資料夾），並使用相同的檔名：

```text
src/
├── main.cpp
├── main.in
└── main.out
```

然後執行：

```sh
./br.sh src/main
```

| 現有檔案 | 行為 |
| --- | --- |
| 僅有 `main.cpp` | 在終端機互動式執行 `bin/main`。 |
| `main.cpp` 與 `main.in` | 將 `main.in` 重導向到標準輸入。 |
| `main.cpp`、`main.in` 與 `main.out` | 重導向輸入、將結果寫入 `main_run.out`，並與 `main.out` 比較。 |

若輸出相符，會顯示 `Accepted`，代表你（有機會）AC；若不相符，會顯示 `Wrong Answer`。遇到不相符時，會使用 Unix `diff` 顯示差異。

若原始碼名稱不同，請使用對應的檔名：

```text
src/solution.cpp
src/solution.in
src/solution.out
src/solution_run.out
```

## 其他腳本

```sh
./b.sh src/main       # 僅編譯
./r.sh src/main       # 僅執行 bin/main
./ir.sh src/main      # 有 src/main.in 時使用該檔案執行
./clean.sh            # 移除工作區中的 bin/ 目錄
```

`clean.sh` 會移除所有名稱為 `bin/` 的目錄，包括包含已編譯執行檔的目錄。

## VSCode

- `F5`：用 Debugger 除錯目前開啟的檔案。不支援自動輸入。
- `Ctrl + Shift + B`：運行 `./br.sh` 編譯和執行。

`./vscode/task.json` 會將目前開啟的檔案傳給 `br.sh`。若需要，可以依照自己的需求調整 VSCode 的 `.vscode/task.json` 和 `.vscode/launch.json`。

## Zed

- `F5`：除錯目前開啟的檔案。不支援自動輸入。
- `Alt + Shift + R`：執行 `./br.sh`。

也可以在 keymap 中設定 Zed task 的快捷鍵

```json
"f5": ["task::Spawn", { "task_name": "run cpp" }]
```
