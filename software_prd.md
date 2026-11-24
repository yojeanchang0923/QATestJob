# Software PRD - Automation Practice Page

## 1. Product Overview

建立一個自包含、無後端的 Web UI automation 練習頁面，提供 QA / SDET 使用者練習定位元素、操作互動元件、驗證狀態變化與多語言測試。

## 2. Product Goals

- 提供穩定且可重複的 UI automation 測試場景。
- 涵蓋常見 Web 元件與互動行為。
- 提供 English、繁體中文、日本語三種語言。
- 讓測試結果可透過可見文字、ARIA 狀態與 `data-testid` 驗證。
- 不使用後端，不保存帳號、密碼或表單資料。

## 3. Target Users

- QA / Manual Tester
- Automation Tester / SDET
- 測試框架與瀏覽器自動化學習者

## 4. Functional Requirements

### FR-01 Language Switching

- 提供 English、繁體中文、日本語切換。
- 支援網址參數：`lang=en`、`lang=zh`、`lang=ja`。
- 未知或缺少語言參數時，預設使用 English。
- 切換後應更新頁面文字與 HTML language attribute。

### FR-02 Section Navigation

提供以下可切換區塊：

- Buttons
- Forms
- Login
- Social links
- Drag and drop

目前選取的導覽項目需以 `aria-current="page"` 表示，未選取區塊隱藏。

### FR-03 Button Interaction

提供三個按鈕：

- Show message：顯示成功訊息。
- Change color：變更頁面強調色並顯示結果。
- Reset：恢復頁面色彩並清除表單、登入及拖放狀態。

### FR-04 Contact Form

表單需包含：

- Name
- Email address
- Topic
- Message
- Subscribe to updates

Name、Email、Message 為必填欄位。送出前需進行瀏覽器原生驗證，成功後顯示確認訊息，資料不得傳送到後端。

### FR-05 Demo Login

登入區塊需包含：

- Username
- Password
- Show password
- Login
- Forgot password?

登入為前端示範功能，不得傳送或保存認證資料。需支援顯示/隱藏密碼、登入結果提示及忘記密碼提示。

### FR-06 Extra Test Fields

使用者勾選後顯示額外測試欄位：

- Favorite color
- Beginner / Experienced radio buttons

### FR-07 Social Links

提供 Blog、Community、Documentation 三個可依 accessible name 定位的連結。

### FR-08 Drag and Drop

- 提供 First item、Second item。
- 使用者可將項目拖曳到 Drop area。
- Drop 後顯示被選項目與狀態訊息。

## 5. Non-Functional Requirements

- 使用響應式版面，支援桌面與行動裝置。
- 提供鍵盤 focus-visible 樣式。
- 使用語意化元素、ARIA 屬性與 live status。
- 所有互動須在瀏覽器端完成，不依賴後端服務。
- 重要互動元素應提供穩定的 ID 或 `data-testid`。
- 頁面應可直接以靜態檔案或簡易 static server 執行。

## 6. Acceptance Criteria

- 頁面可成功載入並顯示 Automation Practice Page。
- 三種語言可正確切換，且網址參數可控制初始語言。
- 五個主要區塊可正確切換與隱藏。
- 按鈕、表單、登入、密碼顯示切換及拖放行為皆可透過 UI automation 驗證。
- Reset 可清除所有相關互動狀態。
- 表單必填與 Email 格式驗證正常。
- 不會將表單資料或登入資訊送往伺服器。

## 7. Out of Scope

- 真實帳號驗證與登入服務。
- 真實聯絡表單提交。
- 密碼重設流程。
- 資料庫、API 與使用者資料保存。
- 完整的社群網站功能。

## 8. Suggested Test Coverage

- Page load and title validation
- Language switching
- Section navigation
- Button status and reset behavior
- Contact form validation
- Demo login behavior
- Password visibility toggle
- Extra field expand/collapse
- Social link accessibility
- Drag-and-drop status update
- Responsive layout and keyboard accessibility
