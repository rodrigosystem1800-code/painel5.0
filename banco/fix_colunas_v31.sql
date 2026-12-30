-- ============================================================
--  Painel 5.0 - correcao de colunas ausentes (v31)
--
--  A tela de PERFIL ficava em branco porque a tabela `perfil` do
--  banco painel_geral nao tinha as colunas que o perfil.php consulta
--  (nome, valorcsp, bloqueado, imagem, url, porta, painel, tipo) e a
--  tabela `perfil` do painel_acessos nao tinha as colunas de permissao
--  (PerfilAdicionar, PerfilBloquear, PerfilEditar, PerfilExcluir).
--  Sem elas o PHP morre com "Unknown column" e a pagina fica so com o
--  menu (tela em branco).
--
--  Este script SO ADICIONA colunas que faltam (ADD COLUMN IF NOT
--  EXISTS). Nao apaga, nao altera e nao apaga nenhum dado.
--  Pode ser executado varias vezes sem efeito colateral.
-- ============================================================

USE `painel_geral`;

ALTER TABLE `perfil` ADD COLUMN IF NOT EXISTS `nome`      varchar(120) DEFAULT NULL;
ALTER TABLE `perfil` ADD COLUMN IF NOT EXISTS `valorcsp`  varchar(120) DEFAULT NULL;
ALTER TABLE `perfil` ADD COLUMN IF NOT EXISTS `bloqueado` varchar(1)   DEFAULT 'N';
ALTER TABLE `perfil` ADD COLUMN IF NOT EXISTS `imagem`    int(11)      DEFAULT 1;
ALTER TABLE `perfil` ADD COLUMN IF NOT EXISTS `url`       varchar(255) DEFAULT NULL;
ALTER TABLE `perfil` ADD COLUMN IF NOT EXISTS `porta`     varchar(20)  DEFAULT NULL;
ALTER TABLE `perfil` ADD COLUMN IF NOT EXISTS `painel`    varchar(20)  DEFAULT NULL;
ALTER TABLE `perfil` ADD COLUMN IF NOT EXISTS `tipo`      varchar(60)  DEFAULT NULL;

ALTER TABLE `perfil_icone` ADD COLUMN IF NOT EXISTS `img`  varchar(120) DEFAULT NULL;
ALTER TABLE `perfil_icone` ADD COLUMN IF NOT EXISTS `nome` varchar(120) DEFAULT NULL;

-- Preenche os nomes dos perfis padrao somente se estiverem vazios
-- (nao sobrescreve nada que ja exista).
UPDATE `perfil` SET `nome` = 'Padrao',  `valorcsp` = '1', `tipo` = 'Padrao'
  WHERE `id` = 1 AND (`nome` IS NULL OR `nome` = '');
UPDATE `perfil` SET `nome` = 'Premium', `valorcsp` = '2', `tipo` = 'Premium'
  WHERE `id` = 2 AND (`nome` IS NULL OR `nome` = '');

USE `painel_acessos`;

ALTER TABLE `perfil` ADD COLUMN IF NOT EXISTS `PerfilAdicionar` varchar(1) DEFAULT 'S';
ALTER TABLE `perfil` ADD COLUMN IF NOT EXISTS `PerfilBloquear`  varchar(1) DEFAULT 'S';
ALTER TABLE `perfil` ADD COLUMN IF NOT EXISTS `PerfilEditar`    varchar(1) DEFAULT 'S';
ALTER TABLE `perfil` ADD COLUMN IF NOT EXISTS `PerfilExcluir`   varchar(1) DEFAULT 'S';
