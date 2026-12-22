*** Settings ***
Resource    ../keywords/browser_keywords.resource

*** Variables ***
${TABLE_SORT_TABLE}          xpath://table[@id="table1"]
${TABLE_SORT_FIRST_HEADER}   xpath://table[@id="table1"]/thead/tr/th[1]

*** Keywords ***
Open Table Sort Page
    Open Browser For Test    ${TABLE_SORT_URL}
    Wait Until Element Is Visible    ${TABLE_SORT_TABLE}

Sort Table By First Column
    Click Element    ${TABLE_SORT_FIRST_HEADER}

Verify Table Row Contains
    [Arguments]    ${row}    ${text}
    Table Row Should Contain    ${TABLE_SORT_TABLE}    ${row}    ${text}
