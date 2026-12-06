# Roteiro ajustado do vídeo

## Bloco 1 — Demonstração P1 e P2 (Integrante 1, 0:00–1:45)
Ações: `make`, `./P1`, `ls -lh dados.bin`; `./P2` com 1, 2 (cat 7), 3 (cat 7), 6 (cat 7, 15 a 35), 8 (cat 7 + nº de um alimento), 7 (cat 11), 1, 9; depois `./P2` e 1.

"Olá, meu nome é [Nome do Integrante 1] e vou iniciar demonstrando os programas P1 e P2. Compilamos com o Makefile e executamos o P1, que lê os 597 alimentos do alimentos.csv e gera o dados.bin com 85.968 bytes, ou seja, 597 registros de 144 bytes.
Agora executamos o P2, que carrega o dados.bin na memória heap. Na opção 1 listamos as 15 categorias em ordem alfabética. Na opção 2, escolhemos a categoria 7, Leite e derivados, e vemos seus alimentos em ordem alfabética. Na opção 3, para a mesma categoria, percorremos a árvore de energia e listamos em ordem decrescente de quilocalorias.
Na opção 6, consultamos a árvore de proteína filtrando de 15 a 35 gramas, e todos os resultados respeitam o intervalo. Na opção 8, removemos um alimento e o programa reconstrói as duas árvores da categoria. Na opção 7, removemos a categoria 11 inteira e, na opção 1, conferimos que restaram 14 categorias.
Por fim, a opção 9 encerra: como houve remoção, o P2 reescreve o dados.bin e libera toda a memória. Ao abrir o P2 de novo e digitar 1, vemos que só 14 categorias ficaram salvas."

## Bloco 2 — Questão 1 (Integrante 1, 1:45–2:45)
"Respondendo à Questão 1, sobre a organização modular: todo arquivo .h tem um .c correspondente, e o P1.c e o P2.c têm somente a função main, sem cabeçalho próprio.
Para não duplicar código entre os dois executáveis, criamos o módulo compartilhado alimento.h e alimento.c, com o enumerado das 15 categorias e a struct RegistroAlimento, usada na gravação pelo P1 e na leitura pelo P2. O módulo estruturas.h e estruturas.c guarda as listas ligadas e as árvores binárias na heap, e interface.h e interface.c cuida da interação com o usuário. Todos os cabeçalhos têm proteção #ifndef."

## Bloco 3 — Questão 2 (Integrante 2, 2:45–3:45)
"Meu nome é [Nome do Integrante 2] e vou explicar o código do P1. No P1.c, a main só chama converter_csv_para_binario, definida em alimento.c. Essa função abre o alimentos.csv para leitura e cria o dados.bin em modo wb; se qualquer abertura falhar, mostra uma mensagem de erro e encerra com exit(1).
Depois, um laço while, sem break nem continue, lê o CSV linha a linha com fgets. Para cada linha, linha_csv_para_registro usa sscanf para ler o número, e depois a energia, a proteína e a categoria; a descrição é copiada por um laço manual até o ponto e vírgula. O registro fica numa struct RegistroAlimento na stack e o fwrite grava no binário. No fim, os dois arquivos são fechados com fclose e a função tem um único return."

## Bloco 4 — Questão 3 (Integrante 3, 3:45–4:55)
"Meu nome é [Nome do Integrante 3] e vou responder à Questão 3, sobre a lista ligada de categorias na heap. Ao carregar o dados.bin, cada registro chama obter_ou_criar_categoria em estruturas.c. Para manter a ordem alfabética sem algoritmo de ordenação, usamos um ponteiro duplo, NoCategoria **cursor, que avança pela lista enquanto comparar_texto_alfabetico, que ignora acentos, indicar que o nome atual vem antes do novo.
Quando o laço para, o cursor aponta para a posição certa. Se a categoria não existe, alocamos o nó com calloc; se der nulo, chamamos abortar_sem_memoria. Depois encadeamos com novo->proximo = *cursor e *cursor = novo.
Antes de encerrar o P2, liberar_todas_categorias percorre as categorias, libera as árvores e a lista de alimentos de cada uma, guarda o proximo numa variável auxiliar e só então dá free no nó."

## Bloco 5 — Questão 5 (Integrante 4, 4:55–6:05)
"Meu nome é [Nome do Integrante 4] e vou responder à Questão 5, sobre a árvore binária de indexação na heap. Em estruturas.h, cada NoArvore guarda a chave, um ponteiro NoAlimento *alimento para o nó já existente na lista, sem copiar strings, e os ponteiros esquerda e direita. Cada categoria tem duas árvores: a chave é a energia em kcal na árvore de energia e a proteína em gramas na árvore de proteína.
Em estruturas.c, construir_arvores_categoria primeiro libera as árvores antigas e depois percorre a lista de alimentos, inserindo em ambas com inserir_na_arvore. O nó é alocado com malloc; se falhar, chamamos abortar_sem_memoria. Valores menores vão para a esquerda e os demais para a direita.
Na liberação, liberar_arvore aceita ponteiro nulo e faz pós-ordem: libera esquerda, direita e por último a raiz, sem apagar o alimento da lista."

## Bloco 6 — Questão 6 (Integrante 5, 6:05–7:15)
"Meu nome é [Nome do Integrante 5] e vou responder à Questão 6, sobre a listagem em ordem decrescente de energia. No interface.c, o executar_menu pede a categoria e, na opção 3, chama listar_decrescente com a arvore_energia dela. Essa função, que é static, chama percorrer_decrescente passando imprimir_alimento, também static, como função de callback.
Em estruturas.c, percorrer_decrescente faz o percurso em ordem invertido: visita a direita, depois o nó, depois a esquerda. Como os maiores ou iguais ficam à direita, a listagem sai do alimento mais calórico para o menos calórico."

*Obs.: o roteiro não tem bloco para a Questão 4.*
