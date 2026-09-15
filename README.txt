Nosso Baba V4.0.4

Correções desta versão:
- O modal "+ Novo Baba" agora mantém as ações "Cancelar" e "Criar e abrir Baba" sempre acessíveis, inclusive no celular.
- Configurar Baba agora possui uma "Zona de perigo" para excluir o Baba inteiro.
- A exclusão é exclusiva do dono, exige digitar exatamente o nome do Baba e uma confirmação final.
- Fotos, logo e vídeos enviados ao Storage são removidos antes da exclusão do banco.

IMPORTANTE — uma vez apenas:
Antes de usar "Excluir Baba", abra o SQL Editor do Supabase e execute o arquivo:
  nosso_baba_v4_0_4_delete_baba.sql

Depois, envie para a raiz do GitHub:
- index.html
- sw.js
- manifest.webmanifest
- icon-192.png
- icon-512.png

O arquivo SQL não precisa ir para a Vercel; ele só precisa ser executado uma vez no Supabase.
