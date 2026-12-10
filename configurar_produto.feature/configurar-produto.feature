# language: pt

Funcionalidade: Configuração de produto na EBAC-SHOP
  Como cliente da EBAC-SHOP
  Quero escolher a cor, o tamanho e a quantidade do produto
  Para adicioná-lo ao carrinho de acordo com minhas preferências

  Contexto:
    Dado que estou na página de detalhes de um produto disponível para compra

  Esquema do Cenário: Validar as opções e a quantidade do produto
    Quando tento adicionar ao carrinho o produto com a cor "<cor>", o tamanho "<tamanho>" e a quantidade "<quantidade>"
    E clico no botão "Comprar"
    Então o sistema deve <resultado>

    Exemplos:
      | cor             | tamanho         | quantidade    | resultado                                                        |
      | Não selecionada | P               | 1             | impedir a inclusão e avisar que a cor é obrigatória              |
      | Azul            | Não selecionado | 1             | impedir a inclusão e avisar que o tamanho é obrigatório          |
      | Azul            | P               | Não informada | impedir a inclusão e avisar que a quantidade é obrigatória      |
      | Azul            | P               | 10            | adicionar o produto ao carrinho                                  |
      | Azul            | P               | 11            | impedir a inclusão e avisar que o limite é de 10 produtos por venda |

  Cenário: Restaurar as configurações originais do produto
    Dado que o produto está configurado com uma cor, um tamanho e uma quantidade
    Quando clico no botão "Limpar"
    Então o sistema deve retornar todos os campos ao estado original
