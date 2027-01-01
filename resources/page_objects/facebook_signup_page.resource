*** Settings ***
Resource    ../keywords/browser_keywords.resource

*** Variables ***
${FACEBOOK_FIRST_NAME_FIELD}       css:input[autocomplete="given-name"]
${FACEBOOK_LAST_NAME_FIELD}        css:input[autocomplete="family-name"]
${FACEBOOK_MOBILE_FIELD}           css:input[autocomplete="email"]
${FACEBOOK_PASSWORD_FIELD}         css:input[autocomplete="new-password"]
${FACEBOOK_DAY_FIELD}              xpath://div[@role="combobox" and @aria-label="Select day"]
${FACEBOOK_MONTH_FIELD}            xpath://div[@role="combobox" and @aria-label="Select month"]
${FACEBOOK_YEAR_FIELD}             xpath://div[@role="combobox" and @aria-label="Select year"]
${FACEBOOK_GENDER_FIELD}           xpath://div[@role="combobox" and @aria-label="Gender"]
${FACEBOOK_SUBMIT_BUTTON}          xpath://*[(self::button or @role="button") and normalize-space(.)="Submit"]

*** Keywords ***
Open Facebook Signup Page
    Open Browser For Test    ${FACEBOOK_SIGNUP_URL}
    Wait Until Element Is Visible    ${FACEBOOK_FIRST_NAME_FIELD}

Submit Facebook Signup
    [Arguments]
    ...    ${first_name}=${FACEBOOK_FIRST_NAME}
    ...    ${last_name}=${FACEBOOK_LAST_NAME}
    ...    ${mobile}=${FACEBOOK_MOBILE}
    ...    ${password}=${FACEBOOK_PASSWORD}
    Input Text    ${FACEBOOK_FIRST_NAME_FIELD}    ${first_name}
    Input Text    ${FACEBOOK_LAST_NAME_FIELD}    ${last_name}
    Input Text    ${FACEBOOK_MOBILE_FIELD}    ${mobile}
    Input Text    ${FACEBOOK_PASSWORD_FIELD}    ${password}
    Select Facebook Custom Option    ${FACEBOOK_DAY_FIELD}    22
    Select Facebook Custom Option    ${FACEBOOK_MONTH_FIELD}    October
    Select Facebook Custom Option    ${FACEBOOK_YEAR_FIELD}    1997
    Select Facebook Custom Option    ${FACEBOOK_GENDER_FIELD}    Female
    Click Element    ${FACEBOOK_SUBMIT_BUTTON}

Select Facebook Custom Option
    [Arguments]    ${field}    ${option}
    Wait Until Element Is Visible    ${field}
    Click Element    ${field}
    ${option_locator}=    Set Variable
    ...    xpath://div[@role="option" and normalize-space(.)="${option}"]
    Wait Until Element Is Visible    ${option_locator}
    Click Element    ${option_locator}
