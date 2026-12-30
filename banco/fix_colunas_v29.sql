-- ============================================================
--  Painel 5.0 - correcao de colunas ausentes (v29)
--
--  O dump painel28_completo.sql nao trazia algumas colunas que o
--  codigo PHP consulta. Sem elas a tela do CSP ficava em branco
--  (Unknown column 'ServidorcspAdicionar') e a listagem de grupos
--  dava erro 500 no DataTables (Unknown column 'data_premio').
--
--  Este script SO ADICIONA colunas que faltam (ADD COLUMN IF NOT
--  EXISTS). Nao apaga, nao altera e nao apaga nenhum dado.
--  Pode ser executado varias vezes sem efeito colateral.
-- ============================================================

USE `painel_acessos`;

ALTER TABLE `servidorcsp` ADD COLUMN IF NOT EXISTS `ServidorcspAdicionar` varchar(1) DEFAULT 'S';
ALTER TABLE `servidorcsp` ADD COLUMN IF NOT EXISTS `ServidorcspConfig`    varchar(1) DEFAULT 'S';
ALTER TABLE `servidorcsp` ADD COLUMN IF NOT EXISTS `ServidorcspInfo`      varchar(1) DEFAULT 'S';
ALTER TABLE `servidorcsp` ADD COLUMN IF NOT EXISTS `ServidorcspBloquear`  varchar(1) DEFAULT 'S';
ALTER TABLE `servidorcsp` ADD COLUMN IF NOT EXISTS `ServidorcspEditar`    varchar(1) DEFAULT 'S';
ALTER TABLE `servidorcsp` ADD COLUMN IF NOT EXISTS `ServidorcspExcluir`   varchar(1) DEFAULT 'S';

USE `painel_user`;

ALTER TABLE `admin`   ADD COLUMN IF NOT EXISTS `data_premio` varchar(20) DEFAULT NULL;
ALTER TABLE `admin`   ADD COLUMN IF NOT EXISTS `conexao`     varchar(1)  DEFAULT 'N';
ALTER TABLE `admin`   ADD COLUMN IF NOT EXISTS `xml`         varchar(1)  DEFAULT 'N';
ALTER TABLE `admin`   ADD COLUMN IF NOT EXISTS `grupo`       varchar(1)  DEFAULT 'N';
ALTER TABLE `admin`   ADD COLUMN IF NOT EXISTS `PrePago`     varchar(1)  DEFAULT 'N';

ALTER TABLE `rev`     ADD COLUMN IF NOT EXISTS `xml`         varchar(1)  DEFAULT 'N';
ALTER TABLE `rev`     ADD COLUMN IF NOT EXISTS `grupo`       varchar(1)  DEFAULT 'N';

ALTER TABLE `teste`   ADD COLUMN IF NOT EXISTS `grupo`       varchar(1)  DEFAULT 'N';
ALTER TABLE `teste`   ADD COLUMN IF NOT EXISTS `PrePago`     varchar(1)  DEFAULT 'N';

ALTER TABLE `usuario` ADD COLUMN IF NOT EXISTS `grupo`       varchar(1)  DEFAULT 'N';
ALTER TABLE `usuario` ADD COLUMN IF NOT EXISTS `PrePago`     varchar(1)  DEFAULT 'N';
