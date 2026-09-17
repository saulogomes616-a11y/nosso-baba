NOSSO BABA V4.4.0

NOVIDADE PRINCIPAL — “SUA CARTINHA” PARA INTEGRANTES

- Contas com papel Integrante não veem mais a lista completa de Jogadores pela interface.
- Para Integrante, a aba “Jogadores” passa a se chamar “Sua cartinha” no desktop e no mobile.
- O jogador exibido é definido pelo vínculo feito em Configurar Baba > Pessoas com acesso.
- A tela mostra apenas o jogador vinculado àquela conta: imagem/cartinha em destaque, OVR, posições, intensidade, atributos e estatísticas pessoais da temporada atual.
- Há um botão “Meu histórico” para abrir somente o histórico daquele jogador.
- Mesmo que alguém tente abrir o histórico de outro jogador pela interface, uma conta Integrante é redirecionada para o próprio perfil.
- Se a conta ainda não estiver vinculada a um jogador, a tela explica ao usuário que o dono do Baba precisa fazer o vínculo.
- Dono e Administradores continuam vendo a aba Jogadores completa, com importação, edição e todas as avaliações.

IMAGEM / CARTINHA

- O campo de upload no cadastro do jogador agora deixa claro que pode receber uma imagem/cartinha.
- Na tela “Sua cartinha”, o arquivo aparece inteiro e centralizado, sem o recorte circular do campinho.
- Nos campinhos a mesma imagem continua sendo usada como avatar, com recorte circular.

PESSOAS COM ACESSO

- A seção agora destaca que o vínculo com um jogador é o que define a cartinha mostrada para um Integrante.
- Não houve alteração de banco nesta versão: o vínculo player_id já existe desde a V4.1.1.

BANCO DE DADOS

NÃO há SQL novo para a V4.4.0.
Ela pressupõe que o SQL corrigido da V4.1.1 (acessos + player_id) já foi aplicado.

ATUALIZAÇÃO NO GITHUB

Na raiz do repositório, substitua:
- index.html
- sw.js

O manifest e os ícones estão incluídos apenas por conveniência.
Depois faça commit na branch main; a Vercel deve publicar automaticamente.

TESTE RECOMENDADO

1. No dono/admin, abra Configurar Baba > Pessoas com acesso.
2. Pegue uma conta Integrante e vincule-a ao jogador correspondente.
3. Entre nessa conta Integrante.
4. Confira se “Jogadores” virou “Sua cartinha” no menu.
5. Abra a aba e confirme que somente o jogador vinculado aparece, com a imagem inteira e seus dados.
6. Abra “Meu histórico” e confirme que retorna ao próprio jogador.
7. Teste também uma conta Integrante sem jogador vinculado para conferir a mensagem orientando o vínculo.
8. Entre novamente como administrador e confirme que a lista completa de Jogadores continua normal.
