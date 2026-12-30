*** Settings ***
Resource    ../resources/page_objects/sauce_demo_page.resource
Test Setup    Open Sauce Demo Login Page
Test Teardown    Close Browser For Test

*** Variables ***
${SAUCE_PRODUCT}    Sauce Labs Backpack

*** Test Cases ***
Login
    Login To Sauce Demo
    Verify Sauce Demo Inventory Page

Search Product
    Login To Sauce Demo
    Search For Sauce Demo Product    ${SAUCE_PRODUCT}

Add To Cart
    Login To Sauce Demo
    Add Sauce Demo Product To Cart    ${SAUCE_PRODUCT}

Checkout
    Login To Sauce Demo
    Add Sauce Demo Product To Cart    ${SAUCE_PRODUCT}
    Open Sauce Demo Cart
    Verify Sauce Demo Cart Item    ${SAUCE_PRODUCT}
    Start Sauce Demo Checkout
    Enter Sauce Demo Checkout Information
    Verify Sauce Demo Checkout Overview    ${SAUCE_PRODUCT}

Place Order
    Login To Sauce Demo
    Add Sauce Demo Product To Cart    ${SAUCE_PRODUCT}
    Open Sauce Demo Cart
    Start Sauce Demo Checkout
    Enter Sauce Demo Checkout Information
    Place Sauce Demo Order

Order Details Invoice Validations
    Login To Sauce Demo
    Add Sauce Demo Product To Cart    ${SAUCE_PRODUCT}
    Open Sauce Demo Cart
    Start Sauce Demo Checkout
    Enter Sauce Demo Checkout Information
    Validate Sauce Demo Order Invoice
    Place Sauce Demo Order
