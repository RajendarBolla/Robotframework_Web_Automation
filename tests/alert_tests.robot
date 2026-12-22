*** Settings ***
Resource    ../resources/page_objects/test_automation_practice_page.resource
Test Setup    Open Test Automation Practice Page
Test Teardown    Close Browser For Test

*** Test Cases ***
handlealerts
    Trigger Confirmation Alert
    Verify Confirmation Alert Is Present
