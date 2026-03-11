*** Settings ***
Resource       ../../resources/keywords/mobile_keywords.robot
Resource       ../../resources/variables/mobile_variables.robot
Library        AppiumLibrary

Suite Setup    Open App
Suite Teardown  Close App

*** Test Cases ***
# App Launch
Test App Launch
    [Documentation]    Verify that the app launches successfully
    Wait Until Element Is Visible    ${HOME_SCREEN}

# Positive Scenarios
Test Successful Login
    Login With Valid Credentials
    Verify Login Successful

Test Successful Registration
    Register With Valid Details
    Verify Login Successful

Test Open Notifications
    Login With Valid Credentials
    Open Notifications
    Wait Until Element Is Visible    ${NOTIFICATIONS_SCREEN}

Test Open Communities
    Login With Valid Credentials
    Open Communities
    Wait Until Element Is Visible    ${COMMUNITIES_SCREEN}

Test Open Profile
    Login With Valid Credentials
    Open Profile
    Wait Until Element Is Visible    ${PROFILE_SCREEN}

# Negative Scenarios
Test Login With Invalid Password
    Login With Invalid Password
    Verify Login Failed

Test Login With Invalid Username
    Login With Invalid Username
    Verify Login Failed

Test Register With Invalid Email
    Register With Invalid Email
    Verify Login Failed