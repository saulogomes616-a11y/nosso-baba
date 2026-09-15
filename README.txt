Nosso Baba V4.1.0

Novidades:
- novo papel Integrante: entra com conta e vê o Baba em modo consulta;
- dono/admin continuam com acesso de gerenciamento;
- dono pode adicionar conta por e-mail como Integrante ou Administrador;
- vínculo opcional entre conta e jogador do elenco;
- integrantes veem jogadores, rodadas, histórico, rankings e gravações, mas não veem botões de edição;
- tela sem Baba agora explica que a conta pode ser adicionada a um Baba existente;
- mantém o fundo de login desktop/mobile embutido no index.html.

IMPORTANTE — ordem de atualização:
1. No Supabase > SQL Editor, execute todo o arquivo nosso_baba_v4_1_members.sql.
2. Depois envie para a raiz do GitHub: index.html, manifest.webmanifest, sw.js, icon-192.png e icon-512.png.
3. O arquivo SQL não precisa ficar no site; ele pode ser guardado apenas como histórico no repositório, se quiser.
4. Aguarde o deploy automático da Vercel e faça um recarregamento completo.
