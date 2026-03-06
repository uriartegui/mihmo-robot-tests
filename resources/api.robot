*** Settings ***
Library    RequestsLibrary
Library    JSONLibrary
Library    SeleniumLibrary


*** Keywords ***
Validar retorno apenas juntas médicas

    ${cookie}=    Get Cookie    connect.sid

    ${headers}=    Create Dictionary
    ...    Cookie=connect.sid=${cookie.value}

    Create Session
    ...    mihmo
    ...    https://homolog.mihmo.com.br
    ...    headers=${headers}
    ...    verify=False

    ${params}=    Create Dictionary
    ...    page=1
    ...    pageSize=20
    ...    search=
    ...    medicalBoard=true

    ${response}=    GET On Session
    ...    mihmo
    ...    /backend-nest/medical-expert-report-adjustment
    ...    params=${params}

    Should Be Equal As Integers    ${response.status_code}    200