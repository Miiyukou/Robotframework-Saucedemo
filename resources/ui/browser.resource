*** Settings ***
Library    Browser
Resource    common.resource
Resource    locators.resource

*** Keywords ***
Open SauceDemo
    New Browser    chromium    headless=True
    New Page    https://www.saucedemo.com/

Close SauceDemo
    Close Browser

Log In As User
    [Arguments]    ${username}
    Fill Text    ${LOGIN_USERNAME_FIELD}    ${username}
    Fill Text    ${LOGIN_PASSWORD_FIELD}    ${SAUCEDEMO_PASSWORD}
    Click    ${LOGIN_BUTTON}

Log In As Standard User
    Log In As User    ${SAUCEDEMO_USERNAME}

Log In As Problem User
    Log In As User    ${PROBLEM_USERNAME}

Log In As Visual User
    Log In As User    ${VISUAL_USERNAME}

Enter Customer Information
    [Arguments]    ${first_name}    ${last_name}    ${postal_code}
    Fill Text    ${FIRST_NAME_FIELD}    ${first_name}
    Fill Text    ${LAST_NAME_FIELD}    ${last_name}
    Fill Text    ${POSTAL_CODE_FIELD}    ${postal_code}
    Click    ${CONTINUE_BUTTON}