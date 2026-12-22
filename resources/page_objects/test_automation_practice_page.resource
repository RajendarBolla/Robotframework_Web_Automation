*** Settings ***
Resource    ../keywords/browser_keywords.resource

*** Variables ***
${PRACTICE_ALERT_BUTTON}        xpath://*[@id="HTML9"]/div[1]/button[2]
${PRACTICE_BOOK_TABLE}          xpath://table[@name="BookTable"]
${PRACTICE_BOOK_TABLE_ROWS}     xpath://table[@name="BookTable"]/tbody/tr
${PRACTICE_BOOK_TABLE_HEADERS}    xpath://table[@name="BookTable"]/tbody/tr/th
${PRACTICE_FIRST_DATA_CELL}     xpath://table[@name="BookTable"]/tbody/tr/td[2]

*** Keywords ***
Open Test Automation Practice Page
    Open Browser For Test    ${TESTAUTOMATIONPRACTICE_URL}
    Wait Until Element Is Visible    ${PRACTICE_ALERT_BUTTON}

Trigger Confirmation Alert
    Click Element    ${PRACTICE_ALERT_BUTTON}

Verify Confirmation Alert Is Present
    Alert Should Be Present    Press a button!

Scroll To Book Table
    Scroll Element Into View    ${PRACTICE_BOOK_TABLE}
    Wait Until Element Is Visible    ${PRACTICE_BOOK_TABLE}

Get Book Table Row Count
    ${row_count}=    Get Element Count    ${PRACTICE_BOOK_TABLE_ROWS}
    RETURN    ${row_count}

Get Book Table Column Count
    ${column_count}=    Get Element Count    ${PRACTICE_BOOK_TABLE_HEADERS}
    RETURN    ${column_count}

Verify Book Table Row Contains
    [Arguments]    ${row}    ${text}
    Table Row Should Contain    ${PRACTICE_BOOK_TABLE}    ${row}    ${text}

Verify Book Table Column Contains
    [Arguments]    ${column}    ${text}
    Table Column Should Contain    ${PRACTICE_BOOK_TABLE}    ${column}    ${text}

Verify Book Table Cell Contains
    [Arguments]    ${row}    ${column}    ${text}
    Table Cell Should Contain    ${PRACTICE_BOOK_TABLE}    ${row}    ${column}    ${text}

Verify Book Table Contains
    [Arguments]    ${text}
    Table Should Contain    ${PRACTICE_BOOK_TABLE}    ${text}

Get First Book Table Data Cell
    ${data}=    Get Text    ${PRACTICE_FIRST_DATA_CELL}
    RETURN    ${data}
