*** Settings ***
Resource    ../keywords/browser_keywords.resource

*** Variables ***
${WINDOWS_TABBED_LINK}       xpath://*[@id="Tabbed"]/a
${WINDOWS_PROJECTS_LINK}     xpath://a[.="Projects"]

*** Keywords ***
Open Windows Practice Page
    Open Browser For Test    ${WINDOWS_PRACTICE_URL}
    Wait Until Element Is Visible    ${WINDOWS_TABBED_LINK}

Open Tabbed Window
    Click Link    ${WINDOWS_TABBED_LINK}

Switch To Selenium Window
    Switch Window    title=Selenium

Open Selenium Projects Page
    Wait Until Element Is Visible    ${WINDOWS_PROJECTS_LINK}
    Click Element    ${WINDOWS_PROJECTS_LINK}
