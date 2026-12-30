-- v38: data de vencimento do administrador
-- O admin nao tem data_premio (NULL) e a barra do topo mostrava
-- "Esgotado (01/01/1970)". Define 31/12/2050 (timestamp 2556143999)
-- somente quando estiver vazia/NULL. Nao altera nenhum outro dado.
UPDATE painel_user.admin
   SET data_premio = '2556143999'
 WHERE data_premio IS NULL OR data_premio = '' OR data_premio = '0';
