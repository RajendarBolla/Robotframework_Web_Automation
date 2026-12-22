*** Settings ***
Resource    ../keywords/browser_keywords.resource

*** Variables ***
${FACEBOOK_FIRST_NAME_FIELD}       name:first_name
${FACEBOOK_LAST_NAME_FIELD}        name:last_name
${FACEBOOK_MOBILE_FIELD}           name:reg_email__
${FACEBOOK_PASSWORD_FIELD}         name:reg_passwd__
${FACEBOOK_DAY_FIELD}              name:birthday_day
${FACEBOOK_MONTH_FIELD}            name:birthday_month
${FACEBOOK_YEAR_FIELD}             name:birthday_year
${FACEBOOK_GENDER_FIELD}           xpath://input[@value="2"]
${FACEBOOK_SUBMIT_BUTTON}          name:websubmit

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
    Select From List By Label    ${FACEBOOK_DAY_FIELD}    22
    Select From List By Index    ${FACEBOOK_MONTH_FIELD}    9
    Select From List By Label    ${FACEBOOK_YEAR_FIELD}    1997
    Click Element    ${FACEBOOK_GENDER_FIELD}
    Click Button    ${FACEBOOK_SUBMIT_BUTTON}
