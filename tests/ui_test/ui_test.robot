*** Settings ***
Documentation    UI smoke and interaction tests for the multilingual automation sample.
Library          Browser
Test Setup       Open Sample Page
Test Teardown    Close Browser

*** Variables ***
${BASE_URL}     https://qatestjob.yojeanchang.workers.dev
${UI_URL}       ${BASE_URL}?lang=us
@{CONTACT_ELEMENTS}    id=name    id=email    id=topic    id=message    id=subscribe    [data-testid="contact-submit"]    id=form-status
@{LOGIN_ELEMENTS}      id=username    id=password    id=show-password    [data-testid="login-submit"]    id=forgot-button    id=login-status    id=details-toggle

*** Test Cases ***
Page Opens With Expected Title
    Get Title    ==    Automation Practice Page

Button Section Has Three Visible Buttons And Behaves Correctly
    Wait For Elements State    [data-testid="action-primary"]    visible
    Wait For Elements State    [data-testid="action-secondary"]    visible
    Wait For Elements State    [data-testid="action-reset"]    visible
    ${button_count}=    Get Element Count    css=#buttons button
    Should Be Equal As Integers    ${button_count}    3

    ${initial_heading_color}=    Get Style    css=#buttons h2    color
    Click    [data-testid="action-primary"]
    Get Text    id=button-status    ==    Button clicked successfully.

    Click    [data-testid="action-secondary"]
    Get Text    id=button-status    ==    The page accent changed.
    ${changed_heading_color}=    Get Style    css=#buttons h2    color
    Should Not Be Equal    ${changed_heading_color}    ${initial_heading_color}

    Fill Text    id=name    Sample User
    Fill Text    id=email    sample@example.com
    Fill Text    id=username    sample-user
    Fill Text    id=password    demo-password
    Check Checkbox    id=details-toggle
    Wait For Elements State    id=details-panel    visible

    Click    [data-testid="action-reset"]
    Get Text    id=button-status    ==    The page has been reset.
    ${reset_heading_color}=    Get Style    css=#buttons h2    color
    Should Be Equal    ${reset_heading_color}    ${initial_heading_color}
    Get Property    id=name    value    ==    ${EMPTY}
    Get Property    id=email    value    ==    ${EMPTY}
    Get Property    id=username    value    ==    ${EMPTY}
    Get Property    id=password    value    ==    ${EMPTY}
    Wait For Elements State    id=details-panel    hidden

Contact Form Shows All Controls
    FOR    ${selector}    IN    @{CONTACT_ELEMENTS}
        Wait For Elements State    ${selector}    visible
    END
    Get Text    label[for="name"]    ==    Name
    Get Text    label[for="email"]    ==    Email address
    Get Text    label[for="topic"]    ==    Topic
    Get Text    label[for="message"]    ==    Message

Login Panel Shows All Controls And Expandable Fields
    FOR    ${selector}    IN    @{LOGIN_ELEMENTS}
        Wait For Elements State    ${selector}    visible
    END
    Get Text    label[for="username"]    ==    Username
    Get Text    label[for="password"]    ==    Password
    Wait For Elements State    id=details-panel    hidden

    Check Checkbox    id=details-toggle
    Wait For Elements State    id=details-panel    visible
    Wait For Elements State    id=favorite-color    visible
    Wait For Elements State    input[name="experience"][value="beginner"]    visible
    Wait For Elements State    input[name="experience"][value="experienced"]    visible

*** Keywords ***
Open Sample Page
    New Browser    chromium    headless=${TRUE}
    New Context
    New Page    ${UI_URL}
