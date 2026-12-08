# `qa-playwright` 分支進度與 TODO 紀錄

- **所屬分支**：`qa-playwright`
- **最後更新時間**：2026-12-08
- **最新 Commit**：`5e7c57d` (`Add Playwright JS API test and manual dispatch workflow`)
- **最終目標**：完成 Playwright 測試腳本（API & UI）與對應的 GitHub Actions Workflow 建置。

---

## 已完成項目 (Done)

- [x] 建立 Playwright UI 測試套件（[test_ui.py](tests/ui_test/playwright/test_ui.py)、[ui_test.spec.ts](tests/ui_test/playwright/ui_test.spec.ts)），對應 `tests/ui_test/robot/ui_test.robot`。
- [x] 建立 Playwright API 測試腳本（[api_test.spec.ts](tests/api/api_test.spec.ts)），對應 `tests/api/api_test.robot`。
- [x] 建立僅限手動觸發（`workflow_dispatch`）的 Playwright JS Workflow（[.github/workflows/playwright-js.yml](.github/workflows/playwright-js.yml)），涵蓋 API 與 UI 測試執行及 HTML Report 產出。
- [x] 已將上述變更 commit 並 push 至遠端 `origin/qa-playwright`。

---

## 待辦清單 (TODO List)

- [ ] **1. 啟用並驗證新的 Workflow**
  - 目前新的 workflow（`.github/workflows/playwright-js.yml`）僅存在於 `qa-playwright` 分支，GitHub Actions 預設分支（`main`）尚未包含此檔案，因此還無法在 GitHub Actions UI 中直接看到與手動執行（須合併至 `main` 後才會在 Actions 列表顯示並允許 `workflow_dispatch`）。
  - **執行提案**：
    - 建立 PR 將 `qa-playwright` 合併至 `main`（或先單獨將 `.github/workflows/playwright-js.yml` 與 `tests/` 併入 `main`），讓 GitHub Actions 註冊此 workflow；因 `.assetsignore` 僅上傳 `index.html`，此合併不會影響 Cloudflare Workers 部署內容。
    - 合併後至 GitHub Actions UI 點選 `Playwright JS Tests` → `Run workflow`，分別驗證「留空 `base_url`（測試本機 server）」與「指定線上 URL」兩種模式皆能正常通過。
    - 額外檢查：目前 `smoke-and-deploy.yml` 第 46 行寫 `tests/api tests/ui_test`，待後續若要將 Playwright 納入自動回歸或保持分離，需確認 `tests/ui_test/robot` 與 `tests/ui_test/playwright` 的 CI 執行邊界。
- [ ] **2. 建構 Local 端測試環境**
  - 建立本機可同時執行 Robot Framework 與 Playwright（Python / JS）測試的環境（例如使用 Docker / `Dockerfile` 或 `docker-compose.yml`）。
  - **執行提案**：
    - 在專案建立 `Dockerfile.test`（基於官方 `mcr.microsoft.com/playwright:v1.50.0-noble` 或對應版本 image），內建 Node.js 與瀏覽器依賴，並額外安裝 Python 3、`robotframework`、`robotframework-browser`（執行 `rfbrowser init chromium`）、`pytest-playwright` 與 `@playwright/test`。
    - 建立 `docker-compose.yml` 定義測試服務（如 `qa-runner`），將專案目錄掛載為 volume，並提供統一入口腳本（如 `scripts/run-tests.sh`）支援參數切換執行 `robot`、`pytest` 或 `npx playwright test`。
    - 於 `tests/README.md` 補充 Docker 一鍵執行指令，確保 Windows / macOS / Linux 本機環境一致。
- [x] **3. 評估 Workflow 環境改用 Docker Image**
  - 檢視目前 GitHub Actions workflow 的環境建構方式（目前為每次執行時 `pip install` / `npm install` + 下載 Chromium），評估是否改以預建好的 Docker Image 取代以提升穩定性與執行速度。
  - **評估結論（DONE）**：
    - 在僅測 Chromium 的情境下，維持現狀（`ubuntu-latest` + `npx playwright install --with-deps chromium`）準備時間約 20–30 秒，比拉取 ~1GB+ 的 `mcr.microsoft.com/playwright` Docker Image（約 30–50 秒，且仍需 `npm install` 並嚴格鎖定版本）更快速輕量。
    - 決定暫時維持現有設定，並已於 `.github/workflows/playwright-js.yml` 的測試執行區塊補齊完整指令註解（未來若擴充多瀏覽器測試或與 Task 2 統一環境時再改用 Docker）。
- [x] **4. 測試報告與歷史紀錄可視化（非 Artifacts）**
  - 規劃不使用 GitHub Artifacts 作為長期儲存方案，改為自動產出並保存可視化的測試結果與歷史趨勢儀表板（例如 GitHub Pages + Allure Report / Playwright HTML Report 歷史聚合，或整合第三方 Test Dashboard）。
  - **執行進度（DONE - Playwright JS 已完成）**：
    - 已建立並推送 `gh-pages` 分支至遠端，並將 GitHub Pages Source 切換為 `gh-pages`（`https://yojeanchang0923.github.io/QATestJob/`）。
    - 已更新 `.github/workflows/playwright-js.yml`：改用 `allure-playwright` 產出結果，並結合 `simple-elf/allure-report-action@v1.9` 與 `peaceiris/actions-gh-pages@v4` 自動保留最近 20 次歷史趨勢並發佈至 GitHub Pages（已移除 Artifacts 上傳）。
    - 後續可選：待 TODO #1 合併至 `main` 驗證通過後，若有需要可再將 `smoke-and-deploy.yml` 的 Robot Framework 結果（`allure-robotframework`）一併整合至同一 Dashboard。
