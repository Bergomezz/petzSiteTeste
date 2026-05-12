*** Settings ***

Resource    ../../../Resource/PetzAppSite.robot
Resource    ../../../Resource/Comum.robot
Test Setup    Comecar os Testes
Test Teardown    Terminar Os Testes


*** Variables ***
${URL}    https://www.petz.com.br
${BROWSER}    chrome
${FBROWSER}    firefox
${TIME}    10s
&{DADOS_CADASTRO}    cadastroNome=Testando
...                  cadastroEmailFisica=Testando@testando.com.br
...                  cadastroCelularFisica=123456789
...                  cadastroDataNascimento=11/01/2000
...                  cadastroCPF=11122233344


*** Test Cases ***
TC0001 - Validação de Acesso ao E-commerce
        [Tags]    TC0001    Smoke Test
        [Documentation]    Garantir que o portal principal da Petz está on-line e acessível
        Acessar Ao E-commerce    ${URL}
        Validar Pagina Inicial Do E-commerce

TC0002 - Navegação para a Central de Ajuda
        [Tags]    TC0002    Functionality Test
        [Documentation]    Verificar se o link de suporte direciona corretamente o usuário para a página de FQA/Ajuda
        Acessar Ao E-commerce    ${URL}
        Navegar Para Central De Ajuda


TC0003 - Pesquisar Produtos Barra Busca
    [Tags]    TC0003    Functionality Test
    [Documentation]    Verificar a funcionalidade da barra de busca
    Acessar Ao E-commerce    ${URL}
    Utilizar A Barra De Busca


TC0004 - Cadastrar com Dados Válidos
        [Tags]    TC0004    Functionality Test
        [Documentation]    Cadastrar um novo usuário com sucesso
        Acessar Ao E-commerce    ${URL}
        Mouse Over    class:ptz-header-profile-button-content-login
        Wait Until Element Is Enabled    class:ptz-header-profile-button-content-register
        Wait Until Page Contains Element    class:ptz-header-profile
        Click Element    class:ptz-header-profile
        Click Link    https://www.petz.com.br/checkout/cadastro/home
        Wait Until Page Contains    Criar uma conta é rápido, fácil e gratuito
        FOR    ${id}    ${valor}    IN    &{DADOS_CADASTRO}
            Execute Javascript    document.getElementById('${id}').value='${valor}'
        END

#TC0004 - Voltando a Página Inicial
        #[Tags]    TC0004    Smoke Test
        #[Documentation]    Retornar a página inicial
        #Click Element    class:img-responsive
        #Wait Until Element Is Visible    class:ds-phone
        #Element Should Be Visible    class:ds-phone
