*** Settings ***
Resource    ../resources/browser.resource

Test Setup    Open SauceDemo
Test Teardown    Close SauceDemo

*** Test Cases ***
User Can Complete A Purchase
    [Tags]    checkout    positive
    Log In As Standard User
    Click    ${BACKPACK_ADD_BUTTON}
    Click    ${CART_LINK}
    Click    ${CHECKOUT_BUTTON}
    Enter Customer Information    John    Doe    85005
    Click    ${FINISH_BUTTON}
    Get Text    ${ORDER_CONFIRMATION}    ==    Thank you for your order!

Checkout Requires Customer Information
    [Tags]    checkout    negative
    Log In As Standard User
    Click    ${BACKPACK_ADD_BUTTON}
    Click    ${CART_LINK}
    Click    ${CHECKOUT_BUTTON}
    Click    ${CONTINUE_BUTTON}
    Get Text    ${CHECKOUT_ERROR}    *=    First Name is required