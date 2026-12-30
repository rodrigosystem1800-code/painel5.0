-- ============================================================
--  Painel 5.0 - correcao da tela de Configuracoes do CSP (v33)
--
--  A tela "Servidor CSP -> Configuracoes" abria em branco quando a
--  tabela painel_config nao existia (ou estava sem colunas / sem a
--  linha de configuracao): o SELECT do modal falhava e o PHP morria.
--
--  Este script SO CRIA o que falta (CREATE TABLE IF NOT EXISTS e
--  ADD COLUMN IF NOT EXISTS). Nao apaga nem altera nenhum dado.
--  Pode ser executado varias vezes sem efeito colateral.
-- ============================================================

USE `painel_geral`;

CREATE TABLE IF NOT EXISTS `painel_config` (
  `id` INT AUTO_INCREMENT PRIMARY KEY,
  `deskeys` VARCHAR(255) DEFAULT NULL,
  `ip` VARCHAR(60) DEFAULT NULL,
  `iplock` VARCHAR(1) DEFAULT 'N',
  `senha` VARCHAR(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

ALTER TABLE `painel_config` ADD COLUMN IF NOT EXISTS `deskeys` VARCHAR(255) DEFAULT NULL;
ALTER TABLE `painel_config` ADD COLUMN IF NOT EXISTS `ip`      VARCHAR(60)  DEFAULT NULL;
ALTER TABLE `painel_config` ADD COLUMN IF NOT EXISTS `iplock`  VARCHAR(1)   DEFAULT 'N';
ALTER TABLE `painel_config` ADD COLUMN IF NOT EXISTS `senha`   VARCHAR(255) DEFAULT NULL;

-- Garante a linha unica de configuracao (somente se a tabela estiver vazia)
INSERT INTO `painel_config` (`id`,`deskeys`,`ip`,`iplock`,`senha`)
  SELECT 1,'','','N','' FROM DUAL
  WHERE NOT EXISTS (SELECT 1 FROM `painel_config`);
