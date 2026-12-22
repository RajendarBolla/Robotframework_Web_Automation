*** Settings ***
Resource    ../resources/page_objects/facebook_signup_page.resource
Test Setup    Open Facebook Signup Page
Test Teardown    Close Browser For Test

*** Test Cases ***
FB
    Submit Facebook Signup
