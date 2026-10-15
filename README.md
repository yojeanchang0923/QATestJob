# QATestJob

A small static page for web UI automation practice, inspired by the kinds of controls found on Ultimate QA's Complicated Page. This is an original sample implementation, not a copy of that page.
##### URL:
https://qatestjob.yojeanchang.workers.dev/

## Run

Open `index.html` directly in a browser or serve this folder with any static file server.

## Languages

Use the `lang` query parameter:

- `?lang=tw` — Traditional Chinese
- `?lang=ja` — Japanese
- `?lang=us` — English (default)

Unknown or missing values fall back to English.

## UI automation coverage

The page includes navigation anchors, buttons with visible status feedback, social links, a validated contact form, select and checkbox controls, a demo login form, password visibility toggle, forgot-password feedback, expandable extra fields, radio buttons, and stable `data-testid` attributes.

All interactions are client-side. Form submissions are not sent to a server, and login credentials are not retained after submission.
