Nosso Baba V4.7.0

PRINCIPAL NOVIDADE: cargo GERENCIADOR

Gerenciador pode:
- abrir e operar Nova Rodada / rodada ao vivo;
- registrar presença, times, partidas, gols, assistências, cartões, substituições e finalizar a rodada;
- ver Histórico (somente leitura);
- ver Estatísticas (somente leitura dos dados; filtros/compartilhamento continuam disponíveis);
- administrar Financeiro, pagamentos, liberações e movimentações;
- cadastrar convidado rápido pelo Financeiro (OVR/atributos 65);
- adicionar/editar Gravações;
- usar Minha cartinha e trocar somente a própria foto, se a conta estiver vinculada a um jogador;
- abrir Configurar Baba em modo limitado, com identidade/logo em leitura e código/link de convite para copiar/compartilhar.

Gerenciador NÃO pode:
- abrir a aba Jogadores nem editar avaliações/OVR/atributos;
- cadastrar/importar jogadores pela área Jogadores;
- cadastrar ou editar Rodada Anterior;
- reabrir, editar ou excluir rodadas históricas;
- fechar/reabrir temporadas ou alterar estatísticas históricas;
- mudar nome/logo/Pix/valores/configurações gerais do Baba;
- ver ou alterar Pessoas com acesso;
- aprovar convites, trocar permissões ou gerar novo código de convite.

Administradores / dono:
- continuam com os controles existentes;
- agora também têm uma aba separada Minha cartinha quando a conta está vinculada a um jogador;
- podem trocar a própria foto nessa cartinha sem precisar editar o jogador.

Proteção importante:
- as restrições críticas do Gerenciador não ficam apenas escondidas na interface;
- o Supabase recebeu políticas específicas para impedir o Gerenciador de alterar rodadas históricas e jogadores;
- ao encerrar uma rodada ao vivo, ela deixa de ser gravável pelo Gerenciador.

Supabase:
- a migração V4.7.0 já foi aplicada diretamente ao projeto conectado.
- NÃO é necessário executar SQL manualmente para publicar esta versão.
- nosso_baba_v4_7_0_manager_role.sql fica no pacote apenas como referência.

Publicação:
1. substitua index.html no GitHub;
2. substitua sw.js no GitHub;
3. faça commit na main;
4. o Vercel fará o deploy automaticamente.

Cache PWA: nosso-baba-v4-7-0
