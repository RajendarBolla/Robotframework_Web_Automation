*** Settings ***
Resource    ../resources/page_objects/test_automation_practice_page.resource
Test Setup    Open Test Automation Practice Page
Test Teardown    Close Browser For Test

*** Test Cases ***
table data testing
    Scroll To Book Table

    ${row_count}=    Get Book Table Row Count
    Should Be Equal As Integers    ${row_count}    7

    ${column_count}=    Get Book Table Column Count
    Should Be Equal As Integers    ${column_count}    4

    Verify Book Table Row Contains    4    Animesh
    Verify Book Table Column Contains    3    JAVA
    Verify Book Table Cell Contains    6    2    Amod
    Verify Book Table Contains    2000

    ${first_data_cell}=    Get First Book Table Data Cell
    Should Be Equal    ${first_data_cell}    Animesh
