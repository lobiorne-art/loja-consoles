-- =====================================================
-- Retro & Next Games - Banco de dados (MySQL/MariaDB)
-- Para usar: phpMyAdmin > Importar > escolher este arquivo
-- =====================================================
CREATE DATABASE IF NOT EXISTS loja_consoles
    CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE loja_consoles;

-- Recria tudo do zero (ordem: primeiro quem depende dos outros)
DROP TABLE IF EXISTS itens_pedido;
DROP TABLE IF EXISTS pedidos;
DROP TABLE IF EXISTS produtos;
DROP TABLE IF EXISTS categorias;
DROP TABLE IF EXISTS usuarios;

-- Clientes e administradores (e-mail único, senha criptografada)
CREATE TABLE usuarios (
    id        INT AUTO_INCREMENT PRIMARY KEY,
    nome      VARCHAR(100) NOT NULL,
    email     VARCHAR(150) NOT NULL UNIQUE,
    senha     VARCHAR(255) NOT NULL,                 -- hash do password_hash()
    perfil    ENUM('cliente','admin') NOT NULL DEFAULT 'cliente',
    criado_em TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

CREATE TABLE categorias (
    id   INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(80) NOT NULL UNIQUE
) ENGINE=InnoDB;

CREATE TABLE produtos (
    id           INT AUTO_INCREMENT PRIMARY KEY,
    categoria_id INT NOT NULL,
    nome         VARCHAR(120) NOT NULL,
    descricao    TEXT,
    preco        DECIMAL(10,2) NOT NULL,
    estoque      INT NOT NULL DEFAULT 0,
    imagem       VARCHAR(255) NOT NULL DEFAULT 'console-novo.svg',
    ativo        TINYINT(1) NOT NULL DEFAULT 1,
    criado_em    TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (categoria_id) REFERENCES categorias(id)
) ENGINE=InnoDB;

-- Uma compra: quem comprou, quando, como pagou e o total
CREATE TABLE pedidos (
    id              INT AUTO_INCREMENT PRIMARY KEY,
    usuario_id      INT NOT NULL,
    data_pedido     DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    forma_pagamento ENUM('PIX','Boleto','Cartao') NOT NULL,
    total           DECIMAL(10,2) NOT NULL,
    status          VARCHAR(30) NOT NULL DEFAULT 'Pago',
    FOREIGN KEY (usuario_id) REFERENCES usuarios(id)
) ENGINE=InnoDB;

-- Relação N:N entre pedidos e produtos (guarda o preço da hora da compra)
CREATE TABLE itens_pedido (
    id             INT AUTO_INCREMENT PRIMARY KEY,
    pedido_id      INT NOT NULL,
    produto_id     INT NOT NULL,
    quantidade     INT NOT NULL,
    preco_unitario DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (pedido_id)  REFERENCES pedidos(id) ON DELETE CASCADE,
    FOREIGN KEY (produto_id) REFERENCES produtos(id)
) ENGINE=InnoDB;

-- ---------------- CARGA INICIAL DE TESTE ----------------
-- Logins de teste:  admin@loja.com / admin123   |   cliente@teste.com / cliente123
INSERT INTO usuarios (nome, email, senha, perfil) VALUES
('Administrador', 'admin@loja.com',   '$2y$12$6xlDV/mwEiniZ6f/5hXIWu6M7ZuUZjJ2937198mKwPEHHk726ITBm', 'admin'),
('Cliente Teste', 'cliente@teste.com', '$2y$12$P4uTgMi70SnnL5ENs3y2kuaN/4cTAcMGath87T..1xtSPwh/hDpVy',   'cliente');

INSERT INTO categorias (nome) VALUES
('Consoles Novos'), ('Consoles Antigos'), ('Acessórios');

INSERT INTO produtos (categoria_id, nome, descricao, preco, estoque, imagem) VALUES
(1, 'PlayStation 5 Slim com Leitor', 'Console de nova geração da Sony com leitor de discos, SSD ultrarrápido e controle DualSense.', 3799.90, 8, 'console-novo.svg'),
(1, 'PlayStation 5 Slim Digital', 'Versão 100% digital do PS5, sem leitor de discos. Jogos pela PlayStation Store.', 3299.90, 6, 'console-novo.svg'),
(1, 'Xbox Series X 1TB', 'O Xbox mais potente da Microsoft: 4K, SSD de 1TB e compatível com Game Pass.', 4299.90, 5, 'console-novo.svg'),
(1, 'Xbox Series S 512GB', 'Console compacto e digital da Microsoft, ótimo custo-benefício para a nova geração.', 2499.90, 10, 'console-novo.svg'),
(1, 'Nintendo Switch OLED', 'Híbrido portátil e de mesa com tela OLED de 7 polegadas. Perfeito para jogar em qualquer lugar.', 2399.90, 12, 'console-novo.svg'),
(1, 'Nintendo Switch Lite', 'Versão portátil e compacta do Switch. Poucas unidades em estoque.', 1599.90, 3, 'console-novo.svg'),
(2, 'Super Nintendo (SNES) Revisado', 'Clássico dos 16 bits revisado e testado. Acompanha 1 controle, fonte e cabo AV.', 899.90, 2, 'console-retro.svg'),
(2, 'Mega Drive III', 'Console 16 bits da Sega, revisado, com 1 controle e cabos. Peça de colecionador.', 749.90, 3, 'console-retro.svg'),
(2, 'PlayStation 1 (PS One)', 'O primeiro PlayStation, em versão compacta, testado, com 1 controle e cabos.', 499.90, 4, 'console-retro.svg'),
(2, 'Nintendo 64', 'Console de 64 bits da Nintendo, revisado, acompanha 1 controle e cabos.', 1099.90, 2, 'console-retro.svg'),
(2, 'Atari 2600', 'O console que começou tudo. Acompanha 2 joysticks e fonte. Última unidade!', 699.90, 1, 'console-retro.svg'),
(2, 'Game Boy Color', 'Portátil clássico da Nintendo em ótimo estado. Esgotado no momento.', 399.90, 0, 'console-retro.svg'),
(2, 'Sega Dreamcast', 'Último console da Sega, revisado, com 1 controle, VMU e cabos.', 1299.90, 2, 'console-retro.svg'),
(3, 'Controle DualSense (PS5)', 'Controle sem fio original do PlayStation 5, com gatilhos adaptáveis e feedback tátil.', 449.90, 15, 'acessorio.svg'),
(3, 'Controle Xbox Wireless', 'Controle sem fio original para Xbox e PC, conexão Bluetooth.', 399.90, 12, 'acessorio.svg'),
(3, 'Cabo HDMI 2.1 (2 metros)', 'Cabo HDMI 2.1 para 4K a 120Hz, compatível com PS5 e Xbox Series.', 59.90, 30, 'acessorio.svg');


-- ---------------- IMAGENS REAIS DA VITRINE ----------------
-- Para bancos já existentes, importe database/atualizar_imagens.sql.
UPDATE produtos SET imagem = 'https://www.jib.co.th/img_master/product/original/2026011408550082892_2.png' WHERE nome = 'PlayStation 5 Slim com Leitor';
UPDATE produtos SET imagem = 'https://gamescorner.bh/cdn/shop/files/07.jpg?v=1776098321&width=1445' WHERE nome = 'PlayStation 5 Slim Digital';
UPDATE produtos SET imagem = 'https://www.micromania.fr/on/demandware.static/-/Sites-masterCatalog_Micromania/default/dw628814de/images/high-res/83bd5864-395d-4464-a225-d5df3518e13b_scrmax.jpg' WHERE nome = 'Xbox Series X 1TB';
UPDATE produtos SET imagem = 'https://assets.xboxservices.com/assets/07/a9/07a93846-20c6-4ccd-9b0a-88718a99f894.png?n=389964_Hero-Gallery-0_A2_857x676.png' WHERE nome = 'Xbox Series S 512GB';
UPDATE produtos SET imagem = 'https://i5.walmartimages.com/asr/a3994f7a-c633-4173-a891-8d6fdbbbe98f.0f12f532abff9b3858512fa3fc503398.jpeg?odnBg=FFFFFF&odnHeight=768&odnWidth=768' WHERE nome = 'Nintendo Switch OLED';
UPDATE produtos SET imagem = 'https://www.proshop.no/Images/915x900/2789302_18bff24a5be3.jpg' WHERE nome = 'Nintendo Switch Lite';
UPDATE produtos SET imagem = 'https://superretro.com.au/cdn/shop/files/console-super-nintendo-107482-152976_1600x.jpg?v=1722960253' WHERE nome = 'Super Nintendo (SNES) Revisado';
UPDATE produtos SET imagem = 'https://cdn.awsli.com.br/2500x2500/138/138431/produto/196764245/mcu-2287-n-sozbszn4gx.jpg' WHERE nome = 'Mega Drive III';
UPDATE produtos SET imagem = 'https://c1-ebgames.eb-cdn.com.au/merchandising/images/packshots/d0c3367d757c4f46996bad717b916cfa_Original.jpg' WHERE nome = 'PlayStation 1 (PS One)';
UPDATE produtos SET imagem = 'https://cgxuk.co.uk/media/catalog/product/f/2/f28b6cc4-469f-4b24-b275-e07f1df136a5.jpeg?height=600&image-type=image&store=default&width=600' WHERE nome = 'Nintendo 64';
UPDATE produtos SET imagem = 'https://d2j6dbq0eux0bg.cloudfront.net/images/17412255/1859514930.jpg' WHERE nome = 'Atari 2600';
UPDATE produtos SET imagem = 'https://superretro.com.au/cdn/shop/files/console-game-boy-color-teal-16705-103178_1600x.jpg?v=1722860305' WHERE nome = 'Game Boy Color';
UPDATE produtos SET imagem = 'https://cdn2.steamgriddb.com/icon/6260fe7b21d72d3521d999c79fe01fc7.png' WHERE nome = 'Sega Dreamcast';
UPDATE produtos SET imagem = 'https://images.tcdn.com.br/img/img_prod/466588/controle_dualsense_ps5_sony_sem_fio_branco_2121_1_99c64dfecbeb80ad2611bb8b080f2c1f.jpg' WHERE nome = 'Controle DualSense (PS5)';
UPDATE produtos SET imagem = 'https://images.fravega.com/f500/9bf0c5a87ddb069a1a9f14c9854a0e4c.jpg' WHERE nome = 'Controle Xbox Wireless';
UPDATE produtos SET imagem = 'https://i5.walmartimages.com/seo/Ultra-HD-High-Speed-HDMI-2-1-Cable-Optimal-Viewing-for-Apple-TV-and-Apple-TV-4K-Dolby-Vision-HDR-1-M-3-3ft-Grey_49878bed-ce82-440c-ba7b-4728c514f79a.779fe64e2e4f39ad617823ef74ed0f39.jpeg' WHERE nome = 'Cabo HDMI 2.1 (2 metros)';
