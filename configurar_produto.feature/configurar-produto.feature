# language: pt

Funcionalidade: Configurar produto
  Como cliente da EBAC-SHOP
  Quero escolher a cor, o tamanho e a quantidade do produto
  Para adicioná-lo ao carrinho de acordo com minhas preferências

  Contexto:
    Dado que existe um produto disponível para compra

  Cenário: Adicionar produto com as opções selecionadas
    Quando adiciono o produto com uma cor e um tamanho disponíveis
    E escolho uma quantidade entre 1 e 10 unidades
    Então o produto deve aparecer no carrinho com a cor, o tamanho e a quantidade escolhidos

  Esquema do Cenário: Exigir todas as opções do produto
    Dado que selecionei as outras opções obrigatórias
    Quando tento adicionar o produto sem informar <opcao>
    Então devo receber uma mensagem indicando que <opcao> é obrigatória

    Exemplos:
      | opcao      |
      | cor        |
      | tamanho    |
      | quantidade |

  Esquema do Cenário: Aplicar o limite de quantidade por venda
    Dado que selecionei uma cor e um tamanho disponíveis
    Quando tento adicionar <quantidade> unidades do produto
    Então a quantidade informada deve ser <resultado>

    Exemplos:
      | quantidade | resultado                                     |
      | 10         | aceitar                                       |
      | 11         | rejeitada por exceder o limite de 10 unidades |

  Cenário: Limpar as opções do produto
    Dado que selecionei uma cor e um tamanho e escolhi uma quantidade
    Quando limpo as opções do produto
    Então cor, tamanho e quantidade devem voltar aos valores originais
