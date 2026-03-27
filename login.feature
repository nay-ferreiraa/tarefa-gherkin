# language: pt

Funcionalidade: Login
  Como usuário da plataforma
  Quero realizar login
  Para acessar minha conta com segurança

  Contexto:
    Dado que o usuário está na tela de login

  Cenário: Login com credenciais válidas
    Quando informar o e-mail "nayara@email.com"
    E informar a senha "123456"
    E clicar no botão "Entrar"
    Então o sistema deve permitir o acesso à conta
    E o usuário deve ser redirecionado para a página inicial

  Esquema do Cenário: Validar login com credenciais inválidas
    Quando informar o e-mail "<email>"
    E informar a senha "<senha>"
    E clicar no botão "Entrar"
    Então o sistema deve exibir a mensagem "<mensagem>"

    Exemplos:
      | email            | senha  | mensagem                   |
      |                  | 123456 | E-mail é obrigatório       |
      | nayara@email.com |        | Senha é obrigatória        |
      | teste@email.com  | 123    | Usuário ou senha inválidos |