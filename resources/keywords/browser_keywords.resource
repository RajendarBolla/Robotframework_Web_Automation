*** Settings ***
Library    SeleniumLibrary
Resource    ../variables/environment_variables.resource

*** Keywords ***
Open Browser For Test
    [Arguments]    ${url}    ${browser}=${BROWSER}
    Open Browser    ${url}    ${browser}
    Maximize Browser Window
    Set Selenium Timeout    ${SELENIUM_TIMEOUT}
    Set Selenium Implicit Wait    ${SELENIUM_IMPLICIT_WAIT}

Close Browser For Test
    Close All Browsers

Set Browser Timeout
    [Arguments]    ${timeout}
    Set Selenium Timeout    ${timeout}

Get Browser Timeout
    ${timeout}=    Get Selenium Timeout
    RETURN    ${timeout}
