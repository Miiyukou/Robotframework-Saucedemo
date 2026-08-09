*** Settings ***
Resource    ../../resources/ui/browser.resource

Test Setup       Open SauceDemo
Test Teardown    Close SauceDemo

*** Test Cases ***
User Can Add A Product To The Cart
    Log In As Standard User
    Click    ${BACKPACK_ADD_BUTTON}
    Get Text    ${CART_BADGE}    ==    1

User Can View Added Product In The Cart
    Log In As Standard User
    Click    ${BACKPACK_ADD_BUTTON}
    Click    ${CART_LINK}
    Get Text    ${CART_ITEM_NAME}    ==    Sauce Labs Backpack
    Get Text    ${CART_ITEM_PRICE}    ==    $29.99

User Can Remove A Product From The Cart
    Log In As Standard User
    Click    ${BACKPACK_ADD_BUTTON}
    Click    ${CART_LINK}
    Click    ${BACKPACK_REMOVE_BUTTON}
    Get Element Count    ${CART_ITEM}    ==    0

Problem User Has Incorrect Product Image
    Log In As Problem User
    Get Attribute    ${BACKPACK_IMAGE}    src    *=    sl-404

Visual User Has Incorrect Product Prices
    Log In As Visual User
    Get Text    ${BACKPACK_PRICE}    !=    $29.99