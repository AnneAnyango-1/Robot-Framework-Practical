*** Settings ***
Library    SeleniumLibrary
Resource   ../variables/variables.robot
Resource   ../locators/login_locators.robot

*** Variables ***
${BASE_URL}      https://kiwamitech.com/
${BROWSER}  chrome

*** Keywords ***

Open Landing Page
    Open Browser    ${BASE_URL}    ${BROWSER}
    Maximize Browser Window

Verify Page Loaded
    Title Should Be    Kiwami Tech

Click Kiwami School
    Click Element    ${NAV_SCHOOL}

Click Community
    Click Element    ${NAV_COMMUNITY}

Click QA Events
    Click Element    ${NAV_EVENTS}

Click Hire Talent
    Click Element    ${HIRE_TALENT_BTN}

Scroll To About Section
    Scroll Element Into View    ${ABOUT_SECTION}

Scroll To Services Section
    Scroll Element Into View    ${SERVICES_SECTION}

Verify Device Farm Service
    Element Should Be Visible    ${SERVICE_DEVICE}

Verify Automation Testing Service
    Element Should Be Visible    ${SERVICE_AUTOMATION}

Verify Non Functional Service
    Element Should Be Visible    ${SERVICE_NONFUNC}

Verify Manual Testing Service
    Element Should Be Visible    ${SERVICE_MANUAL}

Click Learn More
    Click Element    ${LEARN_MORE_BTN}

Scroll Back To Top
    Click Element    ${SCROLL_TOP_BTN}

Close Browser Session
    Close Browser   