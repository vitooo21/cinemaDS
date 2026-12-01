-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Tempo de geração: 01/12/2026 às 17:55
-- Versão do servidor: 10.11.19-MariaDB
-- Versão do PHP: 8.3.37

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Banco de dados: `cinemadb`
--

-- --------------------------------------------------------

--
-- Estrutura para tabela `filmes`
--

CREATE TABLE `filmes` (
  `IdFilme` int(11) NOT NULL,
  `Titulo` varchar(100) NOT NULL,
  `Genero` varchar(50) NOT NULL,
  `ClassificacaoIndicativa` varchar(10) NOT NULL,
  `DuracaoMinutos` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `filmes`
--

INSERT INTO `filmes` (`IdFilme`, `Titulo`, `Genero`, `ClassificacaoIndicativa`, `DuracaoMinutos`) VALUES
(1, 'Duna: Parte Dois', 'Ficção Científica', '14 anos', 166),
(2, 'Divertida Mente 2', 'Animação', 'Livre', 96),
(3, 'Jogos Vorazes', 'Ação', '14 anos', 146),
(4, 'De Repente 30', 'Drama', '14 anos', 90),
(5, 'Amanhecer na Colheita', 'Ação', '16 anos', 158),
(6, 'Gladiador II', 'Acao', '16 anos', 148),
(7, 'Ainda Estou Aqui', 'Drama', '14 anos', 137),
(8, 'Wicked', 'Musical', 'Livre', 160),
(9, 'Deadpool & Wolverine', 'Acao', '18 anos', 128),
(10, 'Coringa: Delirio a Dois', 'Drama', '16 anos', 138),
(11, 'Kung Fu Panda 4', 'Animacao', 'Livre', 94),
(12, 'Alien: Romulus', 'Terror', '16 anos', 119),
(13, 'Robô Selvagem', 'Animacao', 'Livre', 102),
(14, 'Pecadores', 'Suspense', '16 anos', 137),
(15, 'Sonic 3: O Filme', 'Acao', 'Livre', 110);

-- --------------------------------------------------------

--
-- Estrutura para tabela `ingressos`
--

CREATE TABLE `ingressos` (
  `IdIngresso` int(11) NOT NULL,
  `IdSessao` int(11) NOT NULL,
  `NomeCliente` varchar(100) NOT NULL,
  `TipoIngresso` varchar(20) NOT NULL,
  `Assento` varchar(10) NOT NULL,
  `ValorPago` decimal(10,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `ingressos`
--

INSERT INTO `ingressos` (`IdIngresso`, `IdSessao`, `NomeCliente`, `TipoIngresso`, `Assento`, `ValorPago`) VALUES
(1, 3, 'vitor', 'Meia', '37', 44.00);

-- --------------------------------------------------------

--
-- Estrutura para tabela `salas`
--

CREATE TABLE `salas` (
  `IdSala` int(11) NOT NULL,
  `NomeSala` varchar(50) NOT NULL,
  `CapacidadeTotal` int(11) NOT NULL,
  `TipoTela` varchar(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `salas`
--

INSERT INTO `salas` (`IdSala`, `NomeSala`, `CapacidadeTotal`, `TipoTela`) VALUES
(1, 'Sala 01 - XD', 120, '3D'),
(2, 'Sala 02 - Padrão', 80, '2D'),
(6, 'Sala 03 - VIP Lounge', 48, 'VIP'),
(7, 'Sala 04 - 3D Digital', 96, '3D'),
(8, 'Sala 05 - IMAX Premium', 150, 'IMAX'),
(9, 'Sala 06 - VIP Privativa', 40, 'VIP');

-- --------------------------------------------------------

--
-- Estrutura para tabela `sessoes`
--

CREATE TABLE `sessoes` (
  `IdSessao` int(11) NOT NULL,
  `IdFilme` int(11) NOT NULL,
  `IdSala` int(11) NOT NULL,
  `DataHora` datetime NOT NULL,
  `ValorIngresso` decimal(10,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `sessoes`
--

INSERT INTO `sessoes` (`IdSessao`, `IdFilme`, `IdSala`, `DataHora`, `ValorIngresso`) VALUES
(1, 1, 1, '2026-12-01 19:30:00', 44.00),
(2, 2, 2, '2026-12-01 16:00:00', 36.00),
(3, 3, 1, '2026-12-01 05:40:21', 50.00),
(4, 1, 1, '2026-12-01 05:48:44', 65.75);

--
-- Índices para tabelas despejadas
--

--
-- Índices de tabela `filmes`
--
ALTER TABLE `filmes`
  ADD PRIMARY KEY (`IdFilme`);

--
-- Índices de tabela `ingressos`
--
ALTER TABLE `ingressos`
  ADD PRIMARY KEY (`IdIngresso`),
  ADD KEY `FK_Ingressos_Sessoes` (`IdSessao`);

--
-- Índices de tabela `salas`
--
ALTER TABLE `salas`
  ADD PRIMARY KEY (`IdSala`);

--
-- Índices de tabela `sessoes`
--
ALTER TABLE `sessoes`
  ADD PRIMARY KEY (`IdSessao`),
  ADD KEY `FK_Sessoes_Filmes` (`IdFilme`),
  ADD KEY `FK_Sessoes_Salas` (`IdSala`);

--
-- AUTO_INCREMENT para tabelas despejadas
--

--
-- AUTO_INCREMENT de tabela `filmes`
--
ALTER TABLE `filmes`
  MODIFY `IdFilme` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT de tabela `ingressos`
--
ALTER TABLE `ingressos`
  MODIFY `IdIngresso` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=24;

--
-- AUTO_INCREMENT de tabela `salas`
--
ALTER TABLE `salas`
  MODIFY `IdSala` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT de tabela `sessoes`
--
ALTER TABLE `sessoes`
  MODIFY `IdSessao` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=35;

--
-- Restrições para tabelas despejadas
--

--
-- Restrições para tabelas `ingressos`
--
ALTER TABLE `ingressos`
  ADD CONSTRAINT `FK_Ingressos_Sessoes` FOREIGN KEY (`IdSessao`) REFERENCES `sessoes` (`IdSessao`);

--
-- Restrições para tabelas `sessoes`
--
ALTER TABLE `sessoes`
  ADD CONSTRAINT `FK_Sessoes_Filmes` FOREIGN KEY (`IdFilme`) REFERENCES `filmes` (`IdFilme`),
  ADD CONSTRAINT `FK_Sessoes_Salas` FOREIGN KEY (`IdSala`) REFERENCES `salas` (`IdSala`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
