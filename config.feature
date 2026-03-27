# language: pt

Funcionalidade: Configurações da conta
  Como usuário autenticado
  Quero atualizar meus dados
  Para manter minhas informações corretas no sistema

  Contexto:
    Dado que o usuário está logado no sistema
    E acessou a tela de configurações da conta

  Cenário: Atualizar dados com sucesso
    Quando alterar o nome para "Nayara Ferreira"
    E alterar o telefone para "11999999999"
    E clicar no botão "Salvar"
    Então o sistema deve salvar as alterações com sucesso
    E exibir uma mensagem de confirmação

  Cenário: Tentar salvar configuração com e-mail inválido
    Quando informar um e-mail inválido
    E clicar no botão "Salvar"
    Então o sistema deve exibir uma mensagem de erro
    E não deve salvar as alterações