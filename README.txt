NOSSO BABA V4.3.0

NOVIDADES DESTA VERSÃO

1) ESTATÍSTICAS DIRETO NA RODADA AO VIVO
- Ao alterar o placar, o modo ao vivo cria automaticamente um campo para cada gol daquele time.
- Em cada gol você pode escolher quem marcou e, opcionalmente, quem deu a assistência.
- Há botões “+ Cartão Time A/B” (ou os times que estiverem em campo) para lançar amarelo, vermelho ou azul sem procurar o jogador numa tabela grande.
- Substitutos e enxertos que estiverem em campo aparecem normalmente nas opções.
- Ao registrar o resultado, os eventos daquele jogo são somados aos totais da rodada.
- Ao desfazer/remover um jogo, os eventos registrados naquele jogo também são estornados.
- Se o andamento for salvo no meio de um jogo, placar, gols/assistências ainda em preenchimento e cartões atuais ficam no live_state.
- A antiga tabela completa de estatísticas continua existindo, mas em rodadas ao vivo fica recolhida em “Correção manual das estatísticas”.
- Rodadas anteriores continuam usando a tabela completa, já que não é razoável reconstruir lance a lance.

2) REABRIR TEMPORADA
- Uma temporada encerrada mostra “Reabrir temporada”.
- Reabrir remove os snapshots congelados de retrospectiva/seleção e libera a temporada para correções.
- A temporada atual mais nova NÃO é apagada e continua sendo a ativa.
- Depois das correções, encerre novamente a temporada reaberta para gerar uma nova retrospectiva e seleção.

3) IMPORTAR JOGADORES POR LISTA/TXT
- Aba Jogadores > “Importar lista/TXT”.
- Um nome por linha já basta.
- Linhas somente com nome viram jogadores de linha, sem OVR e sem posição definida; isso permite usar o sorteio mesmo em grupos que não querem cadastrar atributos.
- Formato opcional com ponto e vírgula:
  João Neto; GOL
  Joaquim; ZAG
  Luan; ALA; MEI,ZAG
- Numeração de lista (1., 2., - etc.) é removida automaticamente.
- Nomes que já existirem no mesmo Baba são ignorados para evitar duplicidade.
- O cadastro individual continua disponível; nele, somente o nome é obrigatório na prática.

BANCO DE DADOS
Esta atualização é incremental e pressupõe que a V4.2.0 já foi aplicada.
Execute no Supabase > SQL Editor:
  nosso_baba_v4_3_0_live_stats.sql

O SQL apenas adiciona a coluna matches.stat_events (JSON). Não apaga rodadas, jogadores ou estatísticas existentes.

ATUALIZAÇÃO NO GITHUB
Na raiz do repositório, substitua:
- index.html
- sw.js

O manifest e os ícones estão incluídos apenas por conveniência.
Depois faça commit na branch main; a Vercel deve publicar automaticamente.

TESTE RECOMENDADO
1. Crie/abra uma rodada de teste com A x B.
2. Coloque 2 x 1 no placar.
3. Confira se aparecem 2 linhas de gol para um time e 1 para o outro.
4. Escolha autores/assistências e lance um cartão.
5. Registre o resultado e confira os totais na “Correção manual das estatísticas”.
6. Use “Desfazer último jogo” e confirme que gols/assistências/cartões voltam aos totais anteriores.
7. Salve um andamento no meio de um jogo e reabra para verificar que os lances atuais permanecem.
8. Na aba Jogadores, importe uma lista curta por texto/TXT.
9. Em Estatísticas, selecione uma temporada encerrada e teste “Reabrir temporada” somente numa temporada de teste primeiro.
