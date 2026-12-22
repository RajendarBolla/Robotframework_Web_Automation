*** Settings ***
Resource    ../keywords/browser_keywords.resource

*** Variables ***
${NOPCOMMERCE_LOGO}    xpath://div[@class="header-logo"]

*** Keywords ***
Open NopCommerce Home Page
    Open Browser For Test    ${NOPCOMMERCE_URL}
    Wait Until Element Is Visible    ${NOPCOMMERCE_LOGO}

Set NopCommerce Page Timeout
    [Arguments]    ${timeout}
    Set Browser Timeout    ${timeout}

Get NopCommerce Page Timeout
    ${timeout}=    Get Browser Timeout
    RETURN    ${timeout}
