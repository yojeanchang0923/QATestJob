*** Settings ***
Documentation    UI smoke and interaction tests for the multilingual automation sample.
Library          Browser
Test Setup       Open Sample Page
Test Teardown    Close Browser

*** Variables ***
${BASE_URL}     https://qatestjob.yojeanchang.workers.dev
${UI_URL}       ${BASE_URL}?lang=en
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

    Click    css=#section-navigation [data-section="forms"]
    Fill Text    id=name    Sample User
    Fill Text    id=email    sample@example.com
    Click    css=#section-navigation [data-section="login"]
    Fill Text    id=username    sample-user
    Fill Text    id=password    demo-password
    Check Checkbox    id=details-toggle
    Wait For Elements State    id=details-panel    visible

    Click    css=#section-navigation [data-section="buttons"]
    Click    [data-testid="action-reset"]
    Get Text    id=button-status    ==    The page has been reset.
    ${reset_heading_color}=    Get Style    css=#buttons h2    color
    Should Be Equal    ${reset_heading_color}    ${initial_heading_color}
    Get Property    id=name    value    ==    ${EMPTY}
    Get Property    id=email    value    ==    ${EMPTY}
    Get Property    id=username    value    ==    ${EMPTY}
    Get Property    id=password    value    ==    ${EMPTY}
    Wait For Elements State    id=details-panel    hidden

Navigation Switches Between Sections
    Click    css=#section-navigation [data-section="forms"]
    Wait For Elements State    id=forms    visible
    Wait For Elements State    id=buttons    hidden
    Get Text    css=#section-navigation [aria-current="page"]    ==    Forms
    Click    css=#section-navigation [data-section="login"]
    Wait For Elements State    id=login    visible
    Wait For Elements State    id=forms    hidden

Language Popup Offers English Japanese And Traditional Chinese
    Click    css=#language-switcher summary
    Wait For Elements State    css=.language-menu [data-lang="en"]    visible
    Wait For Elements State    css=.language-menu [data-lang="ja"]    visible
    Wait For Elements State    css=.language-menu [data-lang="zh"]    visible
    ${zh_option}=    Get Text    css=.language-menu [data-lang="zh"]
    Should Contain    ${zh_option}    繁體中文

Contact Form Shows All Controls
    Click    css=#section-navigation [data-section="forms"]
    Wait For Elements State    id=forms    visible
    FOR    ${selector}    IN    @{CONTACT_ELEMENTS}
        Wait For Elements State    ${selector}    visible
    END
    Get Text    label[for="name"]    ==    Name
    Get Text    label[for="email"]    ==    Email address
    Get Text    label[for="topic"]    ==    Topic
    Get Text    label[for="message"]    ==    Message

Login Panel Shows All Controls And Expandable Fields
    Click    css=#section-navigation [data-section="login"]
    Wait For Elements State    id=login    visible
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

Drag And Drop Updates Drop Area Status
    Click    css=#section-navigation [data-section="drag-drop"]
    Wait For Elements State    id=drag-drop    visible
    Get Text    id=drop-status    ==    No item selected
    Drag And Drop    [data-testid="drag-item-alpha"]    [data-testid="drop-zone"]
    Get Text    id=dropped-item    ==    First item
    Get Text    id=drop-status    ==    Dropped item - First item

*** Keywords ***
Open Sample Page
    New Browser    chromium    headless=${TRUE}
    New Context
    New Page    ${UI_URL}
