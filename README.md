# ⚡️ Flash Chat iOS 26

使用 **Firebase** 打造的即時聊天示範 App。本專案展示了如何整合 Firebase Authentication 進行使用者管理，以及利用 Firestore 實作即時訊息同步功能。

## 📱 預覽

| 登入與註冊 | 聊天介面 | 即時同步 |
| :---: | :---: | :---: |
| ![Preview 1](https://github.com/appfromapexxx/Flash-Chat-IOS26/blob/main/1.png) | ![Preview 2](https://github.com/appfromapexxx/Flash-Chat-IOS26/blob/main/2.png) | ![Preview 3](https://github.com/appfromapexxx/Flash-Chat-IOS26/blob/main/3.png) |

## ✨ 功能特色

- 🔐 **身分驗證**: 透過 Firebase Auth 實現安全的電子郵件註冊與登入。
- 💬 **即時通訊**: 利用 Firestore 的偵聽功能實現無需重新整理的流暢對話。
- 🎨 **現代 UI**: 使用客製化 XIB 儲存格與動畫（CLTypingLabel）提升使用者體驗。
- 🛠 **專案架構**: 採用 MVC 設計模式，程式碼結構清晰易懂。

## 💻 系統需求

- **macOS** + **Xcode 14+**
- **Swift 5**
- **CocoaPods**
- **Firebase 帳號**（需建立專案並啟用 Auth 與 Firestore）

## 🚀 快速開始

### 1. 複製並準備專案

```bash
git clone <repo-url>
cd Flash-Chat-IOS26
pod install
```

### 2. Firebase 設定

1. 前往 [Firebase Console](https://console.firebase.google.com/) 建立新專案。
2. 新增 iOS App，使用 Bundle ID: `com.example.Flash-Chat-IOS26` (或您在編譯設定中定義的 ID)。
3. 下載 `GoogleService-Info.plist` 並將其放入 `Flash Chat IOS26/` 目錄下。
4. 在 Xcode 中，將該檔案拖入專案內，並確保選中 "Copy items if needed" 與正確的 Target。

### 3. 開啟專案

請務必使用 `.xcworkspace` 檔案開啟：

```bash
open "Flash Chat IOS26.xcworkspace"
```

## 📂 專案結構

- `Flash Chat IOS26/Controller/`: 包含 `Welcome`, `Login`, `Register`, `Chat` 的邏輯處理。
- `Flash Chat IOS26/Model/`: 資料結構定義與客製化元件（如 `MessageCell`）。
- `Flash Chat IOS26/View/`: Storyboard 與 XIB 介面佈局。
- `Flash Chat IOS26/Constants.swift`: 存放字串常數、Segue ID 與 Firebase 集合名稱。

## ⚠️ 常見問題解決

- **Firebase 重複定義錯誤**: 確保專案中只有一個 `GoogleService-Info.plist`。
- **Pod 遺失**: 如果編譯報錯，請嘗試執行 `pod deintegrate` 後再重新 `pod install`。

---
*本專案僅供學習與技術展示使用。*
