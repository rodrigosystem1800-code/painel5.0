-- ============================================================
--  Painel 5.0 - correcao da tela "Grupo de Acesso" (v37)
--
--  A tela Grupo de Acesso ficava travada no loader (girando) porque
--  as tabelas de acesso do banco painel_acessos nao tinham a coluna
--  id_grupo. As funcoes SelecionarAcessos(), AtualizarAcessos() e
--  ExcluirPorGrupo() consultam "AND id_grupo = :id_grupo" quando o
--  acesso e de um grupo -> SQL falhava (coluna inexistente) -> o
--  modal de Acessos nao abria e o loader nunca saia.
--
--  Este script SO ADICIONA a coluna id_grupo (e um indice) nas
--  tabelas que ainda nao a tem. Nao apaga nem altera nenhum dado.
--  Pode ser executado varias vezes sem efeito colateral.
-- ============================================================

USE `painel_acessos`;

SET @sql = NULL;
SELECT GROUP_CONCAT(
         CONCAT('ALTER TABLE `', TABLE_NAME, '` ADD COLUMN `id_grupo` INT NULL DEFAULT NULL, ADD INDEX `idx_id_grupo` (`id_grupo`);')
         SEPARATOR ' ')
  INTO @sql
  FROM information_schema.COLUMNS
 WHERE TABLE_SCHEMA = 'painel_acessos'
   AND COLUMN_NAME = 'CadUser'
   AND TABLE_NAME NOT IN (
        SELECT TABLE_NAME FROM information_schema.COLUMNS
         WHERE TABLE_SCHEMA = 'painel_acessos' AND COLUMN_NAME = 'id_grupo'
   );

SET @sql = IFNULL(@sql, 'SELECT 1');
PREPARE stmt FROM @sql;
EXECUTE stmt;
DEALLOCATE PREPARE stmt;
