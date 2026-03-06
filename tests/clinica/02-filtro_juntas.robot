*** Settings ***
Resource    ../../resources/base.robot
Resource    ../../resources/api.robot
Resource    ../../pages/login/actions.robot
Resource    ../../pages/clinica/actions.robot

Suite Setup       Abrir sistema mihmo
Suite Teardown    Fechar navegador


*** Test Cases ***
Filtrar apenas juntas médicas

    Realizar login mihmo    ${USER_EMAIL}    ${USER_PASSWORD}

    Abrir pendências da clínica

    Filtrar apenas juntas médicas

    Wait Until Element Is Visible    css=div.po-page-content    20s

    Wait Until Element Does Not Contain    css=div.po-page-content    loading    20s

    Sleep    10s

    Capture Page Screenshot    results/filtro_junta_medica_clinica/filtro_juntas_medicas.png