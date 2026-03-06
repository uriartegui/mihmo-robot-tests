*** Settings ***
Library    SeleniumLibrary
Resource   variables.robot

*** Keywords ***
Abrir sistema mihmo
    Open Browser    ${URL}    ${BROWSER}
    Maximize Browser Window
    Set Selenium Implicit Wait    ${TIMEOUT}

Fechar navegador
    Close Browser