-- phpMyAdmin SQL Dump
-- version 4.9.1
-- https://www.phpmyadmin.net/
--
-- Host: mariadb-208585-db.mariadb-208585:10054
-- Tempo de geração: 25-Fev-2026 às 18:29
-- Versão do servidor: 11.1.2-MariaDB-1:11.1.2+maria~ubu2004
-- versão do PHP: 7.2.34

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
SET AUTOCOMMIT = 0;
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Banco de dados: `viagens`
--

-- --------------------------------------------------------

--
-- Estrutura da tabela `destinos`
--

CREATE TABLE `destinos` (
  `id` int(11) NOT NULL,
  `nome` varchar(255) NOT NULL COMMENT 'Nome do destino',
  `descricao` varchar(255) NOT NULL COMMENT 'Descrição do destino'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Extraindo dados da tabela `destinos`
--

INSERT INTO `destinos` (`id`, `nome`, `descricao`) VALUES
(1, 'Praia das Tartarugas', 'Uma bela praia com areias brancas e mar cristalino'),
(2, 'Cachoeira do Vale Verde', 'Uma cachoeira exuberante cercada por natureza'),
(3, 'Cidade Histórica de Pedra Alta', 'Uma cidade rica em história e arquitetura');

-- --------------------------------------------------------

--
-- Estrutura da tabela `reservas`
--

CREATE TABLE `reservas` (
  `id` int(11) NOT NULL,
  `id_usuario` int(11) DEFAULT NULL COMMENT 'Referência ao ID do usuário que fez a reserva',
  `id_destino` int(11) DEFAULT NULL COMMENT 'Referência ao ID do destino da reserva',
  `data` date DEFAULT NULL COMMENT 'Data da reserva',
  `status` varchar(255) DEFAULT 'pendente' COMMENT 'Status da reserva (confirmada, pendente, cancelada, etc.)'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Extraindo dados da tabela `reservas`
--

INSERT INTO `reservas` (`id`, `id_usuario`, `id_destino`, `data`, `status`) VALUES
(16, 16, 2, '2023-07-10', 'confirmada'),
(17, 17, 1, '2023-08-05', 'pendente'),
(18, 18, 3, '2023-09-20', 'cancelada'),
(20, 2, 3, '2024-01-10', 'pendente');

-- --------------------------------------------------------

--
-- Estrutura da tabela `usuarios`
--

CREATE TABLE `usuarios` (
  `id` int(11) NOT NULL,
  `nome` varchar(255) NOT NULL COMMENT 'Nome do usuário',
  `email` varchar(255) NOT NULL COMMENT 'Endereço de e-mail do usuário',
  `data_nascimento` date NOT NULL COMMENT 'Data de nascimento do usuário',
  `rua` varchar(100) DEFAULT NULL,
  `numero` varchar(50) DEFAULT NULL,
  `cidade` varchar(50) DEFAULT NULL,
  `estado` varchar(20) DEFAULT NULL,
  `endereco` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Extraindo dados da tabela `usuarios`
--

INSERT INTO `usuarios` (`id`, `nome`, `email`, `data_nascimento`, `rua`, `numero`, `cidade`, `estado`, `endereco`) VALUES
(2, 'Maria Santos', 'maria@example.com', '1985-08-22', NULL, '', NULL, NULL, '0'),
(3, 'Pedro Souza', 'pedro@example.com', '1998-02-10', NULL, '', NULL, NULL, '0'),
(4, 'Pamela Apolinario', 'teste@teste.com', '1992-10-05', NULL, '', NULL, NULL, '0'),
(16, 'João Silva', 'joao2@example.com', '1990-05-15', NULL, NULL, NULL, NULL, 'Rua A, 123, Cidade X, Estado Y'),
(17, 'Maria Santos', 'maria2@example.com', '1985-08-22', NULL, NULL, NULL, NULL, 'Rua B, 456, Cidade Y, Estado Z'),
(18, 'Pedro Souza', 'pedro2@example.com', '1998-02-10', NULL, NULL, NULL, NULL, 'Avenida C, 789, Cidade X, Estado Y'),
(19, 'João Silva', 'joao.silva@example.com', '1990-01-01', 'Rua A', NULL, NULL, NULL, NULL),
(20, 'Maria Santos', 'maria.santos@example.com', '1992-03-15', 'Rua B', NULL, NULL, NULL, NULL),
(21, 'Pedro Almeida', 'pedro.almeida@example.com', '1985-07-10', 'Rua C', NULL, NULL, NULL, NULL),
(22, 'Ana Oliveira', 'ana.oliveira@example.com', '1998-12-25', 'Rua D', NULL, NULL, NULL, NULL),
(23, 'Carlos Pereira', 'carlos.pereira@example.com', '1991-06-05', 'Rua E', NULL, NULL, NULL, NULL),
(24, 'Laura Mendes', 'laura.mendes@example.com', '1994-09-12', 'Rua F', NULL, NULL, NULL, NULL),
(25, 'Fernando Santos', 'fernando.santos@example.com', '1988-02-20', 'Rua G', NULL, NULL, NULL, NULL),
(26, 'Mariana Costa', 'mariana.costa@example.com', '1997-11-30', 'Rua H', NULL, NULL, NULL, NULL),
(27, 'Ricardo Rodrigues', 'ricardo.rodrigues@example.com', '1993-04-18', 'Rua I', NULL, NULL, NULL, NULL),
(28, 'Camila Alves', 'camila.alves@example.com', '1989-08-08', 'Rua J', NULL, NULL, NULL, NULL),
(29, 'Bruno Carvalho', 'bruno.carvalho@example.com', '1995-03-25', 'Rua K', NULL, NULL, NULL, NULL),
(30, 'Amanda Silva', 'amanda.silva@example.com', '1996-12-02', 'Rua L', NULL, NULL, NULL, NULL),
(31, 'Paulo Mendonça', 'paulo.mendonca@example.com', '1999-07-20', 'Rua M', NULL, NULL, NULL, NULL),
(32, 'Larissa Oliveira', 'larissa.oliveira@example.com', '1987-10-15', 'Rua N', NULL, NULL, NULL, NULL),
(33, 'Fernanda Sousa', 'fernanda.sousa@example.com', '1992-05-08', 'Rua O', NULL, NULL, NULL, NULL),
(34, 'Gustavo Santos', 'gustavo.santos@example.com', '1993-09-18', 'Rua P', NULL, NULL, NULL, NULL),
(35, 'Helena Costa', 'helena.costa@example.com', '1998-02-22', 'Rua Q', NULL, NULL, NULL, NULL),
(36, 'Diego Almeida', 'diego.almeida@example.com', '1991-11-27', 'Rua R', NULL, NULL, NULL, NULL),
(37, 'Juliana Lima', 'juliana.lima@example.com', '1997-04-05', 'Rua S', NULL, NULL, NULL, NULL),
(38, 'Rafaela Silva', 'rafaela.silva@example.com', '1996-01-10', 'Rua T', NULL, NULL, NULL, NULL),
(39, 'Lucas Pereira', 'lucas.pereira@example.com', '1986-08-30', 'Rua U', NULL, NULL, NULL, NULL),
(40, 'Fábio Rodrigues', 'fabio.rodrigues@example.com', '1989-03-12', 'Rua V', NULL, NULL, NULL, NULL),
(41, 'Isabela Santos', 'isabela.santos@example.com', '1994-12-07', 'Rua W', NULL, NULL, NULL, NULL),
(42, 'André Alves', 'andre.alves@example.com', '1995-09-28', 'Rua X', NULL, NULL, NULL, NULL),
(43, 'Clara Carvalho', 'clara.carvalho@example.com', '1990-02-15', 'Rua Y', NULL, NULL, NULL, NULL),
(44, 'Roberto Mendes', 'roberto.mendes@example.com', '1992-07-21', 'Rua Z', NULL, NULL, NULL, NULL),
(45, 'Mariana Oliveira', 'mariana.oliveira@example.com', '1997-05-03', 'Av. A', NULL, NULL, NULL, NULL),
(46, 'Gustavo Costa', 'gustavo.costa@example.com', '1998-11-16', 'Av. B', NULL, NULL, NULL, NULL),
(47, 'Lara Sousa', 'lara.sousa@example.com', '1993-06-09', 'Av. C', NULL, NULL, NULL, NULL),
(48, 'Pedro Lima', 'pedro.lima@example.com', '1996-09-27', 'Av. D', NULL, NULL, NULL, NULL);

--
-- Índices para tabelas despejadas
--

--
-- Índices para tabela `destinos`
--
ALTER TABLE `destinos`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `nome` (`nome`);

--
-- Índices para tabela `reservas`
--
ALTER TABLE `reservas`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_reservas_destino` (`id_destino`),
  ADD KEY `fk_usuario` (`id_usuario`);

--
-- Índices para tabela `usuarios`
--
ALTER TABLE `usuarios`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`),
  ADD KEY `idx_nome` (`nome`);

--
-- AUTO_INCREMENT de tabelas despejadas
--

--
-- AUTO_INCREMENT de tabela `destinos`
--
ALTER TABLE `destinos`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT de tabela `reservas`
--
ALTER TABLE `reservas`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT de tabela `usuarios`
--
ALTER TABLE `usuarios`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=49;

--
-- Restrições para despejos de tabelas
--

--
-- Limitadores para a tabela `reservas`
--
ALTER TABLE `reservas`
  ADD CONSTRAINT `fk_reservas_destino` FOREIGN KEY (`id_destino`) REFERENCES `destinos` (`id`),
  ADD CONSTRAINT `fk_reservas_destinos` FOREIGN KEY (`id_usuario`) REFERENCES `usuarios` (`id`),
  ADD CONSTRAINT `fk_reservas_usuarios` FOREIGN KEY (`id_usuario`) REFERENCES `usuarios` (`id`),
  ADD CONSTRAINT `fk_usuario` FOREIGN KEY (`id_usuario`) REFERENCES `usuarios` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
