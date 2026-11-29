-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Tempo de geração: 29/11/2026 às 00:36
-- Versão do servidor: 10.4.32-MariaDB
-- Versão do PHP: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Banco de dados: `fatia_feliz`
--

-- --------------------------------------------------------

--
-- Estrutura para tabela `categorias`
--

CREATE TABLE `categorias` (
  `id` int(10) UNSIGNED NOT NULL,
  `codigo` varchar(40) NOT NULL,
  `nome` varchar(80) NOT NULL,
  `ordem` tinyint(3) UNSIGNED NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Despejando dados para a tabela `categorias`
--

INSERT INTO `categorias` (`id`, `codigo`, `nome`, `ordem`) VALUES
(1, 'pizzas', 'Pizzas', 1),
(2, 'bebidas', 'Bebidas', 2),
(3, 'acomp', 'Acompanhamentos', 3),
(4, 'sobremesas', 'Sobremesas', 4),
(5, 'combos', 'Combos', 5);

-- --------------------------------------------------------

--
-- Estrutura para tabela `itens_pedido`
--

CREATE TABLE `itens_pedido` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `pedido_id` bigint(20) UNSIGNED NOT NULL,
  `produto_id` int(10) UNSIGNED DEFAULT NULL,
  `nome_produto` varchar(150) NOT NULL,
  `detalhes` varchar(500) DEFAULT NULL,
  `quantidade` smallint(5) UNSIGNED NOT NULL,
  `preco_unitario_centavos` int(10) UNSIGNED NOT NULL,
  `subtotal_centavos` int(10) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Despejando dados para a tabela `itens_pedido`
--

INSERT INTO `itens_pedido` (`id`, `pedido_id`, `produto_id`, `nome_produto`, `detalhes`, `quantidade`, `preco_unitario_centavos`, `subtotal_centavos`) VALUES
(1, 1, 6, 'Pizza Bacon', 'Mussarela, bacon crocante e milho.', 1, 4290, 4290),
(2, 2, 5, 'Pizza Portuguesa', 'Presunto, cebola, tomate, azeitona e mussarela.', 1, 4490, 4490),
(3, 3, 32, 'Cupcake', 'Cupcake especial, feito diretamente pela chica!.', 1, 2000, 2000),
(4, 4, 5, 'Pizza Portuguesa', 'Presunto, cebola, tomate, azeitona e mussarela.', 1, 4490, 4490),
(5, 5, 2, 'Pizza Mussarela', 'Molho de tomate, mussarela, tomate e azeitona.', 1, 3490, 3490),
(6, 6, NULL, 'Pizza grande', 'Massa tradicional · Borda Catupiry · Molho branco · Queijo Mussarela · Calabresa | {\"size\":\"grande\",\"dough\":\"tradicional\",\"border\":\"catupiry\",\"sauce\":\"branco\",\"cheese\":\"mussarela\",\"ings\":[\"calabresa\"]}', 1, 5700, 5700),
(7, 7, 6, 'Pizza Bacon', 'Mussarela, bacon crocante e milho.', 1, 4290, 4290),
(8, 8, 6, 'Pizza Bacon', 'Mussarela, bacon crocante e milho.', 1, 4290, 4290),
(9, 9, 6, 'Pizza Bacon', 'Mussarela, bacon crocante e milho.', 1, 4290, 4290),
(10, 10, NULL, 'Pizza média', 'Massa tradicional · Borda tradicional · Molho tomate · Queijo Mussarela · Calabresa | {\"size\":\"media\",\"dough\":\"tradicional\",\"border\":\"tradicional\",\"sauce\":\"tradicional\",\"cheese\":\"mussarela\",\"ings\":[\"calabresa\"]}', 1, 3900, 3900),
(11, 11, NULL, 'Pizza média', 'Massa tradicional · Borda tradicional · Molho tomate · Queijo Mussarela · Calabresa | {\"size\":\"media\",\"dough\":\"tradicional\",\"border\":\"tradicional\",\"sauce\":\"tradicional\",\"cheese\":\"mussarela\",\"ings\":[\"calabresa\"]}', 1, 3900, 3900),
(12, 12, 5, 'Pizza Portuguesa', 'Presunto, cebola, tomate, azeitona e mussarela.', 1, 4490, 4490),
(13, 13, 6, 'Pizza Bacon', 'Mussarela, bacon crocante e milho.', 1, 4290, 4290),
(14, 14, 6, 'Pizza Bacon', 'Mussarela, bacon crocante e milho.', 1, 4290, 4290),
(15, 15, 1, 'Pizza Calabresa', 'Molho de tomate, mussarela, calabresa e cebola.', 1, 3990, 3990),
(16, 15, 2, 'Pizza Mussarela', 'Molho de tomate, mussarela, tomate e azeitona.', 1, 3490, 3490),
(17, 15, 5, 'Pizza Portuguesa', 'Presunto, cebola, tomate, azeitona e mussarela.', 1, 4490, 4490),
(18, 15, 3, 'Pizza Pepperoni', 'Molho de tomate, mussarela e muito pepperoni.', 1, 4390, 4390),
(19, 15, 32, 'Cupcake', 'Cupcake especial, feito diretamente pela chica!.', 1, 2000, 2000),
(20, 15, 14, 'Brownie', 'Chocolate intenso, quentinho.', 1, 1490, 1490),
(21, 15, 16, 'Fatia de bolo', 'Bolo da casa com cobertura.', 1, 1390, 1390),
(22, 15, 15, 'Sorvete', 'Duas bolas à sua escolha.', 1, 1290, 1290),
(23, 16, 5, 'Pizza Portuguesa', 'Presunto, cebola, tomate, azeitona e mussarela.', 1, 4490, 4490),
(24, 17, 2, 'Pizza Mussarela', 'Molho de tomate, mussarela, tomate e azeitona.', 1, 3490, 3490),
(25, 18, 4, 'Frango c/ Catupiry', 'Frango desfiado, milho e catupiry cremoso.', 1, 4290, 4290),
(26, 19, 6, 'Pizza Bacon', 'Mussarela, bacon crocante e milho.', 1, 4290, 4290),
(27, 20, 2, 'Pizza Mussarela', 'Molho de tomate, mussarela, tomate e azeitona.', 1, 3490, 3490),
(28, 21, 6, 'Pizza Bacon', 'Mussarela, bacon crocante e milho.', 1, 4290, 4290),
(29, 22, 6, 'Pizza Bacon', 'Mussarela, bacon crocante e milho.', 1, 4290, 4290),
(30, 23, 6, 'Pizza Bacon', 'Mussarela, bacon crocante e milho.', 1, 4290, 4290),
(31, 24, 5, 'Pizza Portuguesa', 'Presunto, cebola, tomate, azeitona e mussarela.', 1, 4490, 4490),
(33, 26, 2, 'Pizza Mussarela', 'Molho de tomate, mussarela, tomate e azeitona.', 1, 3490, 3490),
(34, 27, 2, 'Pizza Mussarela', 'Molho de tomate, mussarela, tomate e azeitona.', 1, 3490, 3490),
(35, 27, 5, 'Pizza Portuguesa', 'Presunto, cebola, tomate, azeitona e mussarela.', 1, 4490, 4490),
(36, 28, 19, 'Combo Família', 'Pizza família + 2L + batata frita.', 1, 8490, 8490),
(37, 29, 4, 'Frango c/ Catupiry', 'Frango desfiado, milho e catupiry cremoso.', 1, 4290, 4290),
(38, 29, 6, 'Pizza Bacon', 'Mussarela, bacon crocante e milho.', 1, 4290, 4290),
(39, 29, 1, 'Pizza Calabresa', 'Molho de tomate, mussarela, calabresa e cebola.', 1, 3990, 3990),
(40, 29, 2, 'Pizza Mussarela', 'Molho de tomate, mussarela, tomate e azeitona.', 1, 3490, 3490),
(41, 29, 3, 'Pizza Pepperoni', 'Molho de tomate, mussarela e muito pepperoni.', 1, 4390, 4390),
(42, 29, 5, 'Pizza Portuguesa', 'Presunto, cebola, tomate, azeitona e mussarela.', 1, 4490, 4490),
(43, 30, 5, 'Pizza Portuguesa', 'Presunto, cebola, tomate, azeitona e mussarela.', 1, 4490, 4490);

-- --------------------------------------------------------

--
-- Estrutura para tabela `pedidos`
--

CREATE TABLE `pedidos` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `data_pedido` timestamp NOT NULL DEFAULT current_timestamp(),
  `valor_total_centavos` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `forma_pagamento` enum('pix','credito','debito','dinheiro') NOT NULL,
  `status` varchar(30) NOT NULL DEFAULT 'recebido'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Despejando dados para a tabela `pedidos`
--

INSERT INTO `pedidos` (`id`, `data_pedido`, `valor_total_centavos`, `forma_pagamento`, `status`) VALUES
(1, '2026-11-18 18:17:01', 4290, 'pix', 'recebido'),
(2, '2026-11-18 18:17:34', 4490, 'pix', 'recebido'),
(3, '2026-11-18 18:22:26', 2000, 'pix', 'recebido'),
(4, '2026-11-18 18:25:46', 4490, 'pix', 'recebido'),
(5, '2026-11-18 18:25:59', 3490, 'pix', 'recebido'),
(6, '2026-11-18 18:28:44', 5700, 'pix', 'recebido'),
(7, '2026-11-18 18:28:56', 4290, 'pix', 'recebido'),
(8, '2026-11-18 18:32:26', 4290, 'pix', 'recebido'),
(9, '2026-11-18 18:32:43', 4290, 'pix', 'recebido'),
(10, '2026-11-18 18:34:04', 3900, 'pix', 'recebido'),
(11, '2026-11-18 18:36:58', 3900, 'pix', 'recebido'),
(12, '2026-11-18 18:38:08', 4490, 'pix', 'recebido'),
(13, '2026-11-18 18:39:37', 4290, 'pix', 'recebido'),
(14, '2026-11-18 18:39:50', 4290, 'pix', 'recebido'),
(15, '2026-11-18 18:40:46', 22530, 'pix', 'recebido'),
(16, '2026-11-18 18:40:58', 4490, 'pix', 'recebido'),
(17, '2026-11-18 18:42:33', 3490, 'pix', 'recebido'),
(18, '2026-11-18 18:45:28', 4290, 'pix', 'recebido'),
(19, '2026-11-18 18:48:16', 4290, 'pix', 'recebido'),
(20, '2026-11-18 18:49:09', 3490, 'pix', 'recebido'),
(21, '2026-11-18 18:50:20', 4290, 'pix', 'recebido'),
(22, '2026-11-18 18:51:17', 4290, 'pix', 'recebido'),
(23, '2026-11-18 18:53:50', 4290, 'pix', 'recebido'),
(24, '2026-11-18 18:54:03', 4490, 'debito', 'recebido'),
(26, '2026-11-18 19:02:02', 3490, 'pix', 'recebido'),
(27, '2026-11-23 21:10:04', 7980, 'pix', 'recebido'),
(28, '2026-11-25 22:08:45', 8490, 'pix', 'recebido'),
(29, '2026-11-25 22:12:59', 24940, 'debito', 'recebido'),
(30, '2026-11-25 22:14:11', 4490, 'debito', 'recebido');

-- --------------------------------------------------------

--
-- Estrutura para tabela `produtos`
--

CREATE TABLE `produtos` (
  `id` int(10) UNSIGNED NOT NULL,
  `codigo` varchar(12) NOT NULL,
  `categoria_id` int(10) UNSIGNED NOT NULL,
  `nome` varchar(120) NOT NULL,
  `descricao` varchar(255) NOT NULL,
  `preco_centavos` int(10) UNSIGNED NOT NULL,
  `imagem` varchar(255) NOT NULL,
  `imagens_extra` text DEFAULT NULL,
  `disponivel` tinyint(1) NOT NULL DEFAULT 1,
  `criado_em` timestamp NOT NULL DEFAULT current_timestamp(),
  `atualizado_em` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Despejando dados para a tabela `produtos`
--

INSERT INTO `produtos` (`id`, `codigo`, `categoria_id`, `nome`, `descricao`, `preco_centavos`, `imagem`, `imagens_extra`, `disponivel`, `criado_em`, `atualizado_em`) VALUES
(1, 'p1', 1, 'Pizza Calabresa', 'Molho de tomate, mussarela, calabresa e cebola.', 3990, 'assets/pizza-calabresa.jpg', NULL, 1, '2026-11-18 18:14:34', '2026-11-18 18:14:34'),
(2, 'p2', 1, 'Pizza Mussarela', 'Molho de tomate, mussarela, tomate e azeitona.', 3490, 'assets/pizza-mussarela.jpg', NULL, 1, '2026-11-18 18:14:34', '2026-11-18 18:14:34'),
(3, 'p3', 1, 'Pizza Pepperoni', 'Molho de tomate, mussarela e muito pepperoni.', 4390, 'assets/pizza-pepperoni.jpg', NULL, 1, '2026-11-18 18:14:34', '2026-11-18 18:14:34'),
(4, 'p4', 1, 'Frango c/ Catupiry', 'Frango desfiado, milho e catupiry cremoso.', 4290, 'assets/pizza-frango.jpg', NULL, 1, '2026-11-18 18:14:34', '2026-11-18 18:14:34'),
(5, 'p5', 1, 'Pizza Portuguesa', 'Presunto, cebola, tomate, azeitona e mussarela.', 4490, 'assets/pizza-portuguesa.jpg', NULL, 1, '2026-11-18 18:14:34', '2026-11-18 18:14:34'),
(6, 'p6', 1, 'Pizza Bacon', 'Mussarela, bacon crocante e milho.', 4290, 'assets/pizza-bacon.jpg', NULL, 1, '2026-11-18 18:14:34', '2026-11-18 18:14:34'),
(7, 'b1', 2, 'Refrigerante lata', '350 ml, bem gelado.', 600, 'assets/refrigerante-lata.jpg', NULL, 1, '2026-11-18 18:14:34', '2026-11-18 18:14:34'),
(8, 'b2', 2, 'Refrigerante 2L', 'Ideal para dividir.', 1400, 'assets/refrigerante.jpg', NULL, 1, '2026-11-18 18:14:34', '2026-11-18 18:14:34'),
(9, 'b3', 2, 'Suco natural', 'Laranja, 400 ml.', 900, 'assets/suco.jpg', NULL, 1, '2026-11-18 18:14:34', '2026-11-18 18:14:34'),
(10, 'b4', 2, 'Água mineral', '500 ml, sem gás.', 500, 'assets/agua.jpg', NULL, 1, '2026-11-18 18:14:34', '2026-11-18 18:14:34'),
(11, 'a1', 3, 'Batata frita', 'Porção crocante com sal.', 1890, 'assets/batata.jpg', NULL, 1, '2026-11-18 18:14:34', '2026-11-18 18:14:34'),
(12, 'a2', 3, 'Pão de alho', '6 unidades com manteiga de alho.', 1590, 'assets/pao-de-alho.jpg', NULL, 1, '2026-11-18 18:14:34', '2026-11-18 18:14:34'),
(13, 'a3', 3, 'Anéis de cebola', 'Empanados e sequinhos.', 1990, 'assets/aneis-de-cebola.jpg', NULL, 1, '2026-11-18 18:14:34', '2026-11-18 18:14:34'),
(14, 's1', 4, 'Brownie', 'Chocolate intenso, quentinho.', 1490, 'assets/brownie.jpg', NULL, 1, '2026-11-18 18:14:34', '2026-11-18 18:14:34'),
(15, 's2', 4, 'Sorvete', 'Duas bolas à sua escolha.', 1290, 'assets/sorvete.jpg', NULL, 1, '2026-11-18 18:14:34', '2026-11-18 18:14:34'),
(16, 's3', 4, 'Fatia de bolo', 'Bolo da casa com cobertura.', 1390, 'assets/bolo.jpg', NULL, 1, '2026-11-18 18:14:34', '2026-11-18 18:14:34'),
(17, 'c1', 5, 'Combo Solo', 'Pizza pequena + refrigerante lata.', 3490, 'assets/pizza-mussarela.jpg', '[\"assets/refrigerante-lata.jpg\"]', 1, '2026-11-18 18:14:34', '2026-11-18 18:14:34'),
(18, 'c2', 5, 'Combo Casal', 'Pizza grande + refrigerante 2L.', 6290, 'assets/pizza-calabresa.jpg', '[\"assets/refrigerante.jpg\"]', 1, '2026-11-18 18:14:34', '2026-11-18 18:14:34'),
(19, 'c3', 5, 'Combo Família', 'Pizza família + 2L + batata frita.', 8490, 'assets/pizza-pepperoni.jpg', '[\"assets/refrigerante.jpg\", \"assets/batata.jpg\"]', 1, '2026-11-18 18:14:34', '2026-11-18 18:14:34'),
(32, 's4', 4, 'Cupcake', 'Cupcake especial, feito diretamente pela chica!.', 2000, './ArgFnaf-20261116T232651Z-1-001/ArgFnaf/2D/Cupcake.png', NULL, 1, '2026-11-18 18:21:36', '2026-11-18 18:21:36'),
(33, 'a4', 3, 'Exotic Butters', 'Exotic Butters, perfeitas para degustar algo amanteigado.', 4000, './ArgFnaf-20261116T232651Z-1-001/ArgFnaf/Produtos/Exotic_Butters.png', NULL, 1, '2026-11-28 23:33:23', '2026-11-28 23:33:23');

--
-- Índices para tabelas despejadas
--

--
-- Índices de tabela `categorias`
--
ALTER TABLE `categorias`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_categorias_codigo` (`codigo`);

--
-- Índices de tabela `itens_pedido`
--
ALTER TABLE `itens_pedido`
  ADD PRIMARY KEY (`id`),
  ADD KEY `ix_itens_pedido_pedido` (`pedido_id`),
  ADD KEY `ix_itens_pedido_produto` (`produto_id`);

--
-- Índices de tabela `pedidos`
--
ALTER TABLE `pedidos`
  ADD PRIMARY KEY (`id`),
  ADD KEY `ix_pedidos_data` (`data_pedido`);

--
-- Índices de tabela `produtos`
--
ALTER TABLE `produtos`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_produtos_codigo` (`codigo`),
  ADD KEY `ix_produtos_categoria_disponivel` (`categoria_id`,`disponivel`);

--
-- AUTO_INCREMENT para tabelas despejadas
--

--
-- AUTO_INCREMENT de tabela `categorias`
--
ALTER TABLE `categorias`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT de tabela `itens_pedido`
--
ALTER TABLE `itens_pedido`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=44;

--
-- AUTO_INCREMENT de tabela `pedidos`
--
ALTER TABLE `pedidos`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=31;

--
-- AUTO_INCREMENT de tabela `produtos`
--
ALTER TABLE `produtos`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=34;

--
-- Restrições para tabelas despejadas
--

--
-- Restrições para tabelas `itens_pedido`
--
ALTER TABLE `itens_pedido`
  ADD CONSTRAINT `fk_itens_pedido_pedido` FOREIGN KEY (`pedido_id`) REFERENCES `pedidos` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_itens_pedido_produto` FOREIGN KEY (`produto_id`) REFERENCES `produtos` (`id`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Restrições para tabelas `produtos`
--
ALTER TABLE `produtos`
  ADD CONSTRAINT `fk_produtos_categoria` FOREIGN KEY (`categoria_id`) REFERENCES `categorias` (`id`) ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
