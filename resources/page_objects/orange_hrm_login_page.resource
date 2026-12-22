*** Settings ***
Resource    ../keywords/browser_keywords.resource

*** Variables ***
${ORANGE_HRM_USERNAME_FIELD}      name:username
${ORANGE_HRM_PASSWORD_FIELD}      name:password
${ORANGE_HRM_LOGIN_BUTTON}        xpath://button[@type="submit"]
${ORANGE_HRM_DASHBOARD_HEADER}    xpath://header

*** Keywords ***
Open OrangeHRM Login Page
    Open Browser For Test    ${ORANGE_HRM_URL}
    Wait Until Element Is Visible    ${ORANGE_HRM_USERNAME_FIELD}

Login To OrangeHRM
    [Arguments]    ${username}=${ORANGE_HRM_USERNAME}    ${password}=${ORANGE_HRM_PASSWORD}
    Input Text    ${ORANGE_HRM_USERNAME_FIELD}    ${username}
    Input Text    ${ORANGE_HRM_PASSWORD_FIELD}    ${password}
    Click Button    ${ORANGE_HRM_LOGIN_BUTTON}

Verify OrangeHRM Login Successful
    Wait Until Page Contains Element    ${ORANGE_HRM_DASHBOARD_HEADER}

Get OrangeHRM Page Title
    ${title}=    Get Title
    RETURN    ${title}
