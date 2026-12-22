*** Settings ***
Resource    ../resources/page_objects/nopcommerce_home_page.resource
Test Setup    Open NopCommerce Home Page
Test Teardown    Close Browser For Test

*** Test Cases ***
speedtest
    ${default_timeout}=    Get NopCommerce Page Timeout
    Should Not Be Empty    ${default_timeout}

    Set NopCommerce Page Timeout    10 seconds
    ${updated_timeout}=    Get NopCommerce Page Timeout
    Should Be Equal As Strings    ${updated_timeout}    10 seconds
