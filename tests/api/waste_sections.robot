*** Settings ***
Resource    ../../resources/keywords/api_keywords.robot

*** Test Cases ***

Add Waste Section
    Create API Session
    Add Waste Section

Update Waste Section
    Create API Session
    Update Waste Section

Delete Waste Section
    Create API Session
    Delete Waste Section

Get Waste Section
    Create API Session
    Get Waste Section