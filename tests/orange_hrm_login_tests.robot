*** Settings ***
Resource    ../resources/page_objects/orange_hrm_login_page.resource
Test Setup    Open OrangeHRM Login Page
Test Teardown    Close Browser For Test

*** Test Cases ***
login
    Login To OrangeHRM    ${ORANGE_HRM_USERNAME}    ${ORANGE_HRM_PASSWORD}
    Verify OrangeHRM Login Successful

login test without arguments
    Login To OrangeHRM
    Verify OrangeHRM Login Successful

login test with arguments
    Login To OrangeHRM    Admin    admin123
    Verify OrangeHRM Login Successful

login test with return value
    ${page_title}=    Get OrangeHRM Page Title
    Should Contain    ${page_title}    OrangeHRM
    Login To OrangeHRM
    Verify OrangeHRM Login Successful
