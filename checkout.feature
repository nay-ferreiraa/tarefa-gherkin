# language: pt

Funcionalidade: Checkout
  Como cliente da loja
  Quero finalizar minha compra
  Para concluir meu pedido com sucesso

  Contexto:
    Dado que o usuário possui um produto adicionado ao carrinho
    E acessou a tela de checkout

  Cenário: Finalizar compra com dados válidos
    Quando preencher os dados obrigatórios de faturamento
    E selecionar uma forma de entrega
    E selecionar uma forma de pagamento válida
    E clicar no botão "Finalizar compra"
    Então o sistema deve concluir o pedido com sucesso
    E exibir uma mensagem de confirmação

  Cenário: Tentar finalizar compra com campos obrigatórios em branco
    Quando deixar os campos obrigatórios sem preenchimento
    E clicar no botão "Finalizar compra"
    Então o sistema deve exibir mensagens de validação
    E não deve concluir o pedido