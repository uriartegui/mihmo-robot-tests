*** Settings ***
Library    SeleniumLibrary
Resource   locators.robot

*** Keywords ***

Abrir pendências da clínica
    Wait Until Element Is Visible    ${MENU_CLINICA}    20s

    Execute Javascript    document.querySelector('[aria-label="Clínica"]').click();

    Sleep    1s

    Execute Javascript    document.querySelector('[aria-label="Pendências"]').click();


Filtrar apenas juntas médicas
    Wait Until Element Is Visible    ${BUSCA_AVANCADA}    20s
    Click Element    ${BUSCA_AVANCADA}

    Wait Until Element Is Visible    ${CHECK_JUNTAS}    20s
    Click Element    ${CHECK_JUNTAS}

    Wait Until Element Is Visible    ${CONFIRMAR}    20s
    Click Element    ${CONFIRMAR}