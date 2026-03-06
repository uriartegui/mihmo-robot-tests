*** Settings ***
Library    SeleniumLibrary
Resource   locators.robot

*** Keywords ***
Realizar logout mihmo
    Wait Until Element Is Visible    ${USER_MENU}    20s
    Click Element    ${USER_MENU}

    Wait Until Element Is Visible    ${LOGOUT_BUTTON}    20s
    Click Element    ${LOGOUT_BUTTON}

    Wait Until Page Contains Element    ${LOGIN_FIELD}    20s