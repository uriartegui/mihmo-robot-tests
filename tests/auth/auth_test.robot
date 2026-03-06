*** Settings ***
Resource    ../../resources/base.robot
Resource    ../../resources/variables.robot
Resource    ../../pages/login/actions.robot
Resource    ../../pages/logout/actions.robot

Suite Setup       Abrir sistema mihmo
Suite Teardown    Fechar navegador

*** Test Cases ***
Login no sistema
    Realizar login mihmo    ${USER_EMAIL}    ${USER_PASSWORD}
    Wait Until Page Contains    Olá

Logout do sistema
    Realizar login mihmo    ${USER_EMAIL}    ${USER_PASSWORD}
    Realizar logout mihmo