*** Settings ***
Resource    ../resources/browser.resource
Test Setup       Open SauceDemo
Test Teardown    Close SauceDemo

*** Test Cases ***
User Can Log In
    [Tags]    login    positive
    Log In As Standard User
    Get Url    ==     https://www.saucedemo.com/inventory.html

User Cannot Log In
    [Tags]    login    negative
    Fill Text    ${LOGIN_USERNAME_FIELD}    ${INVALID_USERNAME}
    Fill Text    ${LOGIN_PASSWORD_FIELD}    ${INVALID_PASSWORD}
    Click    ${LOGIN_BUTTON}
    Get Text    ${LOGIN_ERROR_MESSAGE}    ==    ${INVALID_LOGIN_ERROR}

Problem User Can Log In   
    [Tags]    login    problem-user 
    Log In As Problem User
    Get Url    ==     https://www.saucedemo.com/inventory.html

Visual User Can Log In
    [Tags]    login    visual-user
    Log In As Visual User
    Get Url    ==     https://www.saucedemo.com/inventory.html
