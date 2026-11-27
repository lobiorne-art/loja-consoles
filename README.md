# 🎮 Retro & Next Games — E-commerce de Consoles (novos e antigos)

Projeto do Challenge do 4º Bimestre. Feito com **HTML5, CSS3, Bootstrap, JavaScript, PHP (PDO) e MySQL/MariaDB**.

## Como rodar no XAMPP (passo a passo)

1. Copie a pasta `loja-consoles` inteira para `C:\xampp\htdocs\`.
2. Abra o **XAMPP Control Panel** e clique em **Start** em **Apache** e em **MySQL**.
3. No navegador, abra `http://localhost/phpmyadmin`.
4. Clique na aba **Importar** → **Escolher arquivo** → selecione `database/schema.sql` → **Importar**.
   (O próprio arquivo cria o banco `loja_consoles`, as tabelas e os dados de teste.)

### Atualizar somente as imagens (se o banco já existe)

1. Abra `http://localhost/phpmyadmin` e selecione o banco `loja_consoles`.
2. Clique em **Importar** e escolha `database/atualizar_imagens.sql`.
3. Clique em **Importar/Executar**. Esse arquivo altera apenas a coluna `imagem` dos 16 produtos iniciais; não apaga seus dados.
4. Atualize a vitrine com `Ctrl + F5`.

As fotos são carregadas por links externos, então a máquina precisa estar conectada à internet. Se algum fornecedor mudar ou bloquear o endereço, substitua o link no painel **Admin → Editar produto → Imagem (arquivo ou link)**. Para uso comercial, confira a licença/permissão de cada fotografia.
5. O arquivo `.env` já vem pronto para o XAMPP (usuário `root`, sem senha). Se o seu MySQL tiver senha, edite o `.env`.
   - Se o `.env` não existir, copie o `.env.example` e renomeie para `.env`.
6. Acesse: **http://localhost/loja-consoles/**

## Logins de teste

| Perfil | E-mail | Senha |
|---|---|---|
| Administrador | admin@loja.com | admin123 |
| Cliente | cliente@teste.com | cliente123 |

O painel administrativo fica em `/admin` (só abre para quem tem perfil admin).

## Estrutura

```
loja-consoles/
├── .env.example        modelo das variáveis (vai para o Git)
├── .env                dados reais do banco (NÃO vai para o Git)
├── .gitignore
├── index.php           vitrine com busca e filtro por categoria
├── produto.php         página do produto
├── carrinho.php        carrinho (sessão)
├── login.php / cadastro.php / logout.php
├── checkout.php        pagamento simulado + pedido + baixa de estoque
├── pedido_ok.php       confirmação do pedido
├── admin/              painel (produtos e pedidos)
├── config/             env.php (lê o .env) e conexao.php (PDO)
├── includes/           funcoes.php, header.php, footer.php
├── database/schema.sql tabelas + carga inicial de teste
└── assets/             css, js e imagens
```

## Requisitos do enunciado → onde estão

- **.env fora do código:** `config/env.php` e `config/conexao.php`; `.env` está no `.gitignore`; modelo em `.env.example`.
- **Prepared statements:** todas as consultas usam `?` e `execute([...])`.
- **Senhas:** `password_hash()` em `cadastro.php` e `password_verify()` em `login.php`.
- **Controle de acesso:** `exigir_login()` e `exigir_admin()` em `includes/funcoes.php`, validados no servidor.
- **Carrinho em `$_SESSION`:** `carrinho.php` (adicionar, alterar com limite de estoque, remover, total).
- **Checkout:** só logado; PIX/Boleto/Cartão simulados; cria pedido + itens + baixa de estoque (com transação) + limpa o carrinho.
- **Admin:** CRUD de produtos (se já foi vendido, só desativa) e lista de pedidos com itens e total.
- **Banco:** `usuarios`, `categorias`, `produtos`, `pedidos`, `itens_pedido` (preço congelado), com PK/FK e `DECIMAL`.

## Entrega no Git (obrigatório: link do GitHub/GitLab, sem .zip, vários commits)

Crie um repositório vazio no GitHub e, dentro da pasta do projeto, faça commits **separados**, por exemplo:

```bash
git init
git add .gitignore .env.example README.md
git commit -m "Estrutura inicial, .gitignore e .env.example"

git add database/
git commit -m "Modelagem do banco e schema.sql com carga de teste"

git add config/ includes/
git commit -m "Conexão PDO com .env e funções comuns"

git add index.php produto.php assets/
git commit -m "Vitrine com busca/filtro e página do produto"

git add carrinho.php
git commit -m "Carrinho de compras na sessão"

git add login.php cadastro.php logout.php
git commit -m "Login e cadastro com password_hash"

git add checkout.php pedido_ok.php
git commit -m "Checkout com pagamento simulado e baixa de estoque"

git add admin/
git commit -m "Painel administrativo: produtos e pedidos"

git branch -M main
git remote add origin https://github.com/SEU-USUARIO/SEU-REPO.git
git push -u origin main
```

> Dica: se for em equipe, cada integrante faz seus commits com o próprio usuário. Confira com `git status` que o `.env` **não** aparece.

## Problemas comuns

- **"Erro ao conectar no banco":** MySQL não está ligado no XAMPP, o `schema.sql` não foi importado ou o `.env` está errado.
- **Página abre em branco ou mostra o código PHP:** abra pelo endereço `http://localhost/...`, nunca clicando duas vezes no arquivo.
- **Porta 80 ocupada:** no XAMPP, altere a porta do Apache (Config → httpd.conf) ou feche o programa que a usa (Skype/IIS).
- **MySQL em outra porta:** ajuste `DB_PORT` no `.env`.


## Fontes das fotografias dos produtos

As imagens de referência são servidas pelos endereços abaixo (os direitos pertencem aos respectivos titulares):

- **PlayStation 5 Slim com Leitor:** https://www.jib.co.th/img_master/product/original/2026011408550082892_2.png
- **PlayStation 5 Slim Digital:** https://gamescorner.bh/cdn/shop/files/07.jpg?v=1776098321&width=1445
- **Xbox Series X 1TB:** https://www.micromania.fr/on/demandware.static/-/Sites-masterCatalog_Micromania/default/dw628814de/images/high-res/83bd5864-395d-4464-a225-d5df3518e13b_scrmax.jpg
- **Xbox Series S 512GB:** https://assets.xboxservices.com/assets/07/a9/07a93846-20c6-4ccd-9b0a-88718a99f894.png?n=389964_Hero-Gallery-0_A2_857x676.png
- **Nintendo Switch OLED:** https://i5.walmartimages.com/asr/a3994f7a-c633-4173-a891-8d6fdbbbe98f.0f12f532abff9b3858512fa3fc503398.jpeg?odnBg=FFFFFF&odnHeight=768&odnWidth=768
- **Nintendo Switch Lite:** https://www.proshop.no/Images/915x900/2789302_18bff24a5be3.jpg
- **Super Nintendo (SNES) Revisado:** https://superretro.com.au/cdn/shop/files/console-super-nintendo-107482-152976_1600x.jpg?v=1722960253
- **Mega Drive III:** https://cdn.awsli.com.br/2500x2500/138/138431/produto/196764245/mcu-2287-n-sozbszn4gx.jpg
- **PlayStation 1 (PS One):** https://c1-ebgames.eb-cdn.com.au/merchandising/images/packshots/d0c3367d757c4f46996bad717b916cfa_Original.jpg
- **Nintendo 64:** https://cgxuk.co.uk/media/catalog/product/f/2/f28b6cc4-469f-4b24-b275-e07f1df136a5.jpeg?height=600&image-type=image&store=default&width=600
- **Atari 2600:** https://d2j6dbq0eux0bg.cloudfront.net/images/17412255/1859514930.jpg
- **Game Boy Color:** https://superretro.com.au/cdn/shop/files/console-game-boy-color-teal-16705-103178_1600x.jpg?v=1722860305
- **Sega Dreamcast:** https://cdn2.steamgriddb.com/icon/6260fe7b21d72d3521d999c79fe01fc7.png
- **Controle DualSense (PS5):** https://images.tcdn.com.br/img/img_prod/466588/controle_dualsense_ps5_sony_sem_fio_branco_2121_1_99c64dfecbeb80ad2611bb8b080f2c1f.jpg
- **Controle Xbox Wireless:** https://images.fravega.com/f500/9bf0c5a87ddb069a1a9f14c9854a0e4c.jpg
- **Cabo HDMI 2.1 (2 metros):** https://i5.walmartimages.com/seo/Ultra-HD-High-Speed-HDMI-2-1-Cable-Optimal-Viewing-for-Apple-TV-and-Apple-TV-4K-Dolby-Vision-HDR-1-M-3-3ft-Grey_49878bed-ce82-440c-ba7b-4728c514f79a.779fe64e2e4f39ad617823ef74ed0f39.jpeg
