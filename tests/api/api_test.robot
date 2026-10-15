*** Settings ***
Documentation    Smoke test for the public Cloudflare-hosted sample page.
Library          Browser
Suite Setup      Start API Test Browser
Suite Teardown   Close Browser

*** Variables ***
${BASE_URL}     https://qatestjob.yojeanchang.workers.dev

*** Test Cases ***
GET Sample Domain Returns HTTP 200
    [Documentation]    Send an HTTP GET to the sample domain and assert the response status.
    ${response}=    HTTP    ${BASE_URL}    method=GET
    Should Be Equal As Integers    ${response.status}    200

*** Keywords ***
Start API Test Browser
    New Browser    chromium    headless=${TRUE}
    New Context
    New Page    ${BASE_URL}
