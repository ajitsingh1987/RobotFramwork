*** Settings ***
Library    Browser

*** Test Cases ***
Verify Google Website
    New Browser    chromium    headless=True
    New Page    https://www.google.com
    ${title}    Get Title
    Should Be Equal    ${title}    Google
    Close Browser
