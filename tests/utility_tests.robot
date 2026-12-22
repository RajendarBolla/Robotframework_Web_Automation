*** Test Cases ***
Sort List Test
    ${numbers}=    Create List    2    1    4    6    3    5
    ${ascending}=    Evaluate    sorted(${numbers})
    ${descending}=    Evaluate    sorted(${numbers}, reverse=True)

    Should Be Equal As Strings    ${ascending}    ['1', '2', '3', '4', '5', '6']
    Should Be Equal As Strings    ${descending}    ['6', '5', '4', '3', '2', '1']

Testt
    @{numbers}=    Create List    1    2    3    4    5    6
    FOR    ${number}    IN    @{numbers}
        Log    ${number}
        Exit For Loop If    ${number} == 4
    END
    Should Be Equal As Integers    ${number}    4

tags testing
    [Tags]    prashanth    anil    rajendar
    Log    this is pre login test
    Log    this is login test
    Log    this is pre logout test
    Log    this is logout test
    Log    this is pre signup test
    Log    this is signup test
