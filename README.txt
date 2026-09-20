NOSSO BABA V4.4.1

Correções desta versão:
- Separação persistente entre rodada AO VIVO e rodada HISTÓRICA.
- Rodadas históricas não calculam pontos para goleiros, pois o rodízio antigo pode ser incerto.
- Nova opção de rotação "Saem os dois" quando há 4 times / dois times na fila.
- No ao vivo, o próximo confronto é atualizado imediatamente após registrar o jogo.
- Com menos goleiros do que times, os goleiros permanecem vinculados ao lado/gol e o time que entra herda aquele goleiro.
- Cadastro de rodadas anteriores agora sugere automaticamente o próximo confronto ao usar "+ Próximo jogo".
- A rotação histórica passa a ser explícita: Time X permanece / Time Y permanece / Saem os dois / Não informado.
- Histórico exibe a rotação de cada partida.

SUPABASE
A migração V4.4.1 já foi aplicada diretamente ao projeto Supabase conectado durante a criação desta versão.
O arquivo nosso_baba_v4_4_1_round_flow.sql fica incluído apenas para referência e reprodução.

GITHUB / VERCEL
Substitua na raiz do repositório:
- index.html
- sw.js

Os demais arquivos podem permanecer como estão. O service worker usa o cache nosso-baba-v4-4-1.
