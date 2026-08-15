*** Settings ***
Library    Browser

*** Test Cases ***
Verify Google Website
    New Browser    chromium    headless=False
    New Page    https://www.google.com
    Get Title    ==    Google
    