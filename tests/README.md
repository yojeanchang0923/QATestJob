# Robot Framework test suites

These suites use the Robot Framework Browser library and target the deployed sample at `https://qatestjob.yojeanchang.workers.dev`.

## Setup

```sh
python -m pip install robotframework robotframework-browser
rfbrowser init
```

## Run suites separately

```sh
robot --outputdir results/api tests/api/api_test.robot
robot --outputdir results/ui tests/ui_test/ui_test.robot
```

The API suite uses Browser library's `HTTP` keyword from a page on the same origin and asserts the GET status is 200. The UI suite uses the English URL parameter (`lang=en`) so its accessible text assertions are stable. It covers the language popup, exclusive section navigation, all three button feedback/reset effects, contact form controls, login controls, expandable extra fields, and drag-and-drop behavior.

Set `BASE_URL` / `UI_URL` in the suite files if the deployment address changes.


## GitHub Actions and gated deploy

`.github/workflows/smoke-and-deploy.yml` runs both suites on every push and pull request. It serves the checked-out commit locally so pull requests test their own changes. A failed smoke suite fails the job, and the deploy job is skipped. Only a passing push to `main` deploys to Cloudflare Workers; pull requests never deploy to production.

Add these repository Actions secrets under **Settings → Secrets and variables → Actions** before deployment:

- `CLOUDFLARE_API_TOKEN` — token allowed to deploy Workers.
- `CLOUDFLARE_ACCOUNT_ID` — the Cloudflare account hosting the Worker.

The Worker name and static asset configuration are in `wrangler.jsonc`. `.assetsignore` limits the upload to `index.html`.
