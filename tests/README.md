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

The API suite uses Browser library's `HTTP` keyword from a page on the same origin and asserts the GET status is 200. The UI suite uses the English URL parameter (`lang=us`) so its accessible text assertions are stable. It covers the title, all three section buttons and their feedback/reset effects, contact form controls, and login controls including the expandable extra fields.

Set `BASE_URL` / `UI_URL` in the suite files if the deployment address changes.
