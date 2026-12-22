*** Settings ***
Resource    ../resources/page_objects/internet_tables_page.resource
Test Setup    Open Table Sort Page
Test Teardown    Close Browser For Test

*** Test Cases ***
sorting
    Sort Table By First Column
    Verify Table Row Contains    1    Bach
