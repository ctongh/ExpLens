# 安全性與驗證

## 這個程式做了什麼、沒做什麼

- 只讀取螢幕畫面的像素來辨識數字，**不**讀寫遊戲記憶體、**不**注入任何程式、**不**送出按鍵、也**不**修改遊戲或其網路封包。
- exe 裡不含任何帳號、金鑰或個人資料。
- 是否使用輔助工具，請自行確認所玩遊戲與伺服器的使用條款，風險與後果由使用者自負。

## 驗證下載的檔案

每個版本的 Release 都附一個 `checksums.txt`，裡面是每個檔案的 SHA-256。下載後核對一下，就能確認手上的 exe 是這裡發出去的、中途沒有被換掉。需要的人再做即可。

**Windows（PowerShell）**，在下載資料夾執行：

```powershell
# 直接看雜湊值，和 Release 頁的 checksums.txt 比對
Get-FileHash .\artale-exp-meter-windows-x64.exe -Algorithm SHA256
```

或把 `checksums.txt` 一起下載到同一個資料夾，用附的腳本自動核對：

```powershell
# verify.ps1 會比對資料夾裡的檔案和 checksums.txt
powershell -ExecutionPolicy Bypass -File .\verify.ps1
```

**macOS／Linux**，把 `checksums.txt` 和 exe 放同一個資料夾：

```sh
sha256sum -c checksums.txt     # Linux
shasum -a 256 -c checksums.txt # macOS
```

雜湊值對得上，就代表檔案和這裡發佈的完全一致。

## 回報問題

發現安全性問題，請在本 repo 開 issue，或透過 GitHub 聯絡作者 [ctongh](https://github.com/ctongh)。
