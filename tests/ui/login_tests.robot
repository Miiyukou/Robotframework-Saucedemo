*** Settings ***
Resource    ../../resources/ui/browser.resource
Test Setup       Open SauceDemo
Test Teardown    Close SauceDemo

*** Test Cases ***
User Can Log In
    Fill Text    ${LOGIN_USERNAME_FIELD}    ${SAUCEDEMO_USERNAME}
    Fill Text    ${LOGIN_PASSWORD_FIELD}    ${SAUCEDEMO_PASSWORD}
    Click    ${LOGIN_BUTTON}
    Get Url    ==     https://www.saucedemo.com/inventory.html

User Cannot Log In
    Fill Text    ${LOGIN_USERNAME_FIELD}    ${INVALID_USERNAME}
    Fill Text    ${LOGIN_PASSWORD_FIELD}    ${INVALID_PASSWORD}
    Click    ${LOGIN_BUTTON}
    Get Text    ${LOGIN_ERROR_MESSAGE}    ==    ${INVALID_LOGIN_ERROR}

Problem User Can Log In    
    Fill Text    ${LOGIN_USERNAME_FIELD}    ${PROBLEM_USERNAME}
    Fill Text    ${LOGIN_PASSWORD_FIELD}    ${SAUCEDEMO_PASSWORD}
    Click    ${LOGIN_BUTTON}
    Get Url    ==     https://www.saucedemo.com/inventory.html

Visual User Can Log In
    Fill Text    ${LOGIN_USERNAME_FIELD}    ${VISUAL_USERNAME}
    Fill Text    ${LOGIN_PASSWORD_FIELD}    ${SAUCEDEMO_PASSWORD}
    Click    ${LOGIN_BUTTON}
    Get Url    ==     https://www.saucedemo.com/inventory.html
