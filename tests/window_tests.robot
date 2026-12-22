*** Settings ***
Resource    ../resources/page_objects/windows_practice_page.resource
Test Setup    Open Windows Practice Page
Test Teardown    Close Browser For Test

*** Test Cases ***
tabbedwindows
    Open Tabbed Window
    Switch To Selenium Window
    Open Selenium Projects Page
