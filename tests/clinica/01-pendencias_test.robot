*** Settings ***
Resource    ../../resources/base.robot
Resource    ../../resources/variables.robot
Resource    ../../pages/login/actions.robot
Resource    ../../pages/clinica/actions.robot

Suite Setup       Abrir sistema mihmo
Suite Teardown    Fechar navegador

*** Test Cases ***
Abrir pendências da clínica
    Realizar login mihmo    gestormihmo@mihmo.com.br    mihmo123
    Abrir pendências da clínica