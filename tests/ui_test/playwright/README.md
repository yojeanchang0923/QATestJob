# Playwright UI Test Suite

本目錄為 `tests/ui_test/ui_test.robot` 測試套件的 Playwright 完整對應版本。

## 測試案例列表
1. **Page Opens With Expected Title**：驗證頁面標題。
2. **Button Section Has Three Visible Buttons And Behaves Correctly**：按鈕顯示、樣式顏色變更及 Reset 重設驗證。
3. **Navigation Switches Between Sections**：分頁導航切換與顯示/隱藏狀態。
4. **Language Popup Offers English Japanese And Traditional Chinese**：語言選單展開與繁體中文選項。
5. **Contact Form Shows All Controls**：聯絡表單各欄位與標籤顯示。
6. **Login Panel Shows All Controls And Expandable Fields**：登入控制項與展開自訂測試欄位。
7. **Drag And Drop Updates Drop Area Status**：HTML5 拖曳項目至放置區及狀態更新。

## 執行方式

### Python (`pytest-playwright`)
```bash
pip install pytest-playwright
playwright install chromium
pytest tests/ui_test/playwright/test_ui.py
```

自訂目標網址：
```bash
BASE_URL="http://127.0.0.1:8080" UI_URL="http://127.0.0.1:8080/?lang=en" pytest tests/ui_test/playwright/test_ui.py
```

### TypeScript / Node.js (`@playwright/test`)
```bash
npm install -D @playwright/test
npx playwright install chromium
npx playwright test tests/ui_test/playwright/ui_test.spec.ts
```
