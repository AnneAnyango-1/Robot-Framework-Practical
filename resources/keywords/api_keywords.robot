*** Settings ***
Library    RequestsLibrary
Resource   ../variables/variables.robot

*** Keywords ***

Create API Session
    Create Session    wasteapi    ${API_BASE_URL}

Add Waste Section
    ${body}=    Create Dictionary
    ...    user_id=1
    ...    fullname=Test Waste
    ...    latitude=0.123
    ...    longitude=36.123
    ...    alias=testalias
    ...    status=Active

    ${response}=    POST On Session
    ...    wasteapi
    ...    /addwastesection
    ...    json=${body}

    Should Be Equal As Integers    ${response.status_code}    200
    Log    ${response.json()}


Update Waste Section
    ${body}=    Create Dictionary
    ...    id=1
    ...    status=Inactive

    ${response}=    POST On Session
    ...    wasteapi
    ...    /updatewastesection
    ...    json=${body}

    Should Be Equal As Integers    ${response.status_code}    200


Delete Waste Section
    ${body}=    Create Dictionary
    ...    id=1
    ...    status=Inactive

    ${response}=    POST On Session
    ...    wasteapi
    ...    /deletewastesection
    ...    json=${body}

    Should Be Equal As Integers    ${response.status_code}    200


Get Waste Section
    ${body}=    Create Dictionary
    ...    alias=testalias

    ${response}=    POST On Session
    ...    wasteapi
    ...    /getwastesection
    ...    json=${body}

    Should Be Equal As Integers    ${response.status_code}    200
    Log    ${response.json()}