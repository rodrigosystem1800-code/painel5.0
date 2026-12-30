-- ============================================================
-- Painel 2.8 (tema 3D / Dark Glass) - banco de dados completo
-- Bases: painel_geral, painel_user, painel_acessos
-- Reconstruido a partir do codigo PHP do pacote (o pacote nao
-- trazia dump SQL). Importar como root:
--   mysql -uroot < painel28_completo.sql
-- Admin inicial: usuario admin / senha admin123
-- ============================================================
SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS=0;

CREATE DATABASE IF NOT EXISTS `painel_geral` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci */;

USE `painel_geral`;

DROP TABLE IF EXISTS `bit`;


CREATE TABLE `bit` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `CadUser` varchar(80) DEFAULT NULL,
  `url` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

DROP TABLE IF EXISTS `captcha`;


CREATE TABLE `captcha` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `status` varchar(1) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

DROP TABLE IF EXISTS `email_adicionar`;


CREATE TABLE `email_adicionar` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `CadUser` varchar(80) DEFAULT NULL,
  `email` varchar(120) DEFAULT NULL,
  `bloqueado` varchar(1) DEFAULT 'N',
  Host varchar(120) DEFAULT NULL,
  Port varchar(10) DEFAULT NULL,
  SMTPSecure varchar(20) DEFAULT NULL,
  exibicao varchar(120) DEFAULT NULL,
  senha varchar(255) DEFAULT NULL,
  servidor varchar(120) DEFAULT NULL,
  usuario varchar(120) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

DROP TABLE IF EXISTS `leiaute`;


CREATE TABLE `leiaute` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `CadUser` varchar(80) DEFAULT NULL,
  `leiaute` int(11) DEFAULT 0,
  `wall` varchar(40) DEFAULT 'wall_1',
  `cabecalho` int(11) DEFAULT 0,
  `barralateral` int(11) DEFAULT 0,
  `scroll` int(11) DEFAULT 0,
  `barradireita` int(11) DEFAULT 0,
  `navpersonalizado` int(11) DEFAULT 0,
  `alternarnav` int(11) DEFAULT 0,
  `minimizar` int(11) DEFAULT 0,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

DROP TABLE IF EXISTS `liberarcomputador`;


CREATE TABLE `liberarcomputador` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `CadUser` varchar(80) DEFAULT NULL,
  `codigo` varchar(80) DEFAULT NULL,
  `ip` varchar(60) DEFAULT NULL,
  `ativo` varchar(1) DEFAULT NULL,
  computador varchar(120) DEFAULT NULL,
  data varchar(30) DEFAULT NULL,
  gethostbyaddr varchar(120) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

DROP TABLE IF EXISTS `perfil`;


CREATE TABLE `perfil` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `nome` varchar(120) DEFAULT NULL,
  `valorcsp` varchar(120) DEFAULT NULL,
  `bloqueado` varchar(1) DEFAULT 'N',
  `imagem` int(11) DEFAULT 1,
  `url` varchar(255) DEFAULT NULL,
  `porta` varchar(20) DEFAULT NULL,
  `painel` varchar(20) DEFAULT NULL,
  tipo varchar(60) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

DROP TABLE IF EXISTS `perfil_icone`;


CREATE TABLE `perfil_icone` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `img` varchar(120) DEFAULT NULL,
  nome varchar(120) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

DROP TABLE IF EXISTS `rede_social`;


CREATE TABLE `rede_social` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `CadUser` varchar(80) DEFAULT NULL,
  `facebook` varchar(255) DEFAULT NULL,
  `whatsapp` varchar(60) DEFAULT NULL,
  `telegram` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

DROP TABLE IF EXISTS `registro_acesso`;


CREATE TABLE `registro_acesso` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `CadUser` varchar(80) DEFAULT NULL,
  `status` int(11) DEFAULT NULL,
  `ip` varchar(60) DEFAULT NULL,
  `navegador` varchar(80) DEFAULT NULL,
  `versao` varchar(40) DEFAULT NULL,
  `plataforma` varchar(60) DEFAULT NULL,
  `data` timestamp NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=67 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

DROP TABLE IF EXISTS `site_config`;


CREATE TABLE `site_config` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `NomePainel` varchar(120) DEFAULT NULL,
  `LegendaPainel` varchar(200) DEFAULT NULL,
  `TemaPainel` varchar(60) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

DROP TABLE IF EXISTS `suporte`;


CREATE TABLE `suporte` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `UserEmissor` varchar(80) DEFAULT NULL,
  `UserReceptor` varchar(80) DEFAULT NULL,
  `Assunto` varchar(200) DEFAULT NULL,
  `PastaReceptor` varchar(60) DEFAULT NULL,
  `PastaEmissor` varchar(60) DEFAULT NULL,
  `LidaReceptor` varchar(1) DEFAULT NULL,
  `LidaEmissor` varchar(1) DEFAULT NULL,
  Mensagem text DEFAULT NULL,
  data varchar(30) DEFAULT NULL,
  anexo varchar(255) DEFAULT NULL,
  Estrela varchar(1) DEFAULT 'N',
  Marcacao varchar(1) DEFAULT 'N',
  ExcluirEmissor varchar(1) DEFAULT 'N',
  ExcluirReceptor varchar(1) DEFAULT 'N',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

DROP TABLE IF EXISTS `urlteste`;


CREATE TABLE `urlteste` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `CadUser` varchar(80) DEFAULT NULL,
  `status` varchar(1) DEFAULT NULL,
  `tempo` varchar(20) DEFAULT NULL,
  `cemail` varchar(1) DEFAULT NULL,
  `email` varchar(120) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

DROP TABLE IF EXISTS `versao`;


CREATE TABLE `versao` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `versao` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE DATABASE IF NOT EXISTS `painel_user` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci */;

USE `painel_user`;

DROP TABLE IF EXISTS `admin`;


CREATE TABLE `admin` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `CadUser` varchar(80) DEFAULT NULL,
  `usuario` varchar(80) DEFAULT NULL,
  `senha` varchar(120) DEFAULT NULL,
  `nome` varchar(80) DEFAULT NULL,
  `sobrenome` varchar(80) DEFAULT NULL,
  `email` varchar(120) DEFAULT NULL,
  `foto` varchar(120) DEFAULT NULL,
  `celular` varchar(40) DEFAULT NULL,
  `data_nascimento` varchar(20) DEFAULT NULL,
  `data_cadastro` varchar(20) DEFAULT NULL,
  `obs` text DEFAULT NULL,
  `MensagemInterna` text DEFAULT NULL,
  `bloqueado` varchar(1) DEFAULT 'N',
  `inativo` varchar(1) DEFAULT 'N',
  `perfil` varchar(200) DEFAULT '',
  ValorCobrado varchar(20) DEFAULT NULL,
  ValorCobradoCabo varchar(20) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

DROP TABLE IF EXISTS `rev`;


CREATE TABLE `rev` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `CadUser` varchar(80) DEFAULT NULL,
  `usuario` varchar(80) DEFAULT NULL,
  `senha` varchar(120) DEFAULT NULL,
  `nome` varchar(80) DEFAULT NULL,
  `sobrenome` varchar(80) DEFAULT NULL,
  `email` varchar(120) DEFAULT NULL,
  `foto` varchar(120) DEFAULT NULL,
  `celular` varchar(40) DEFAULT NULL,
  `data_nascimento` varchar(20) DEFAULT NULL,
  `data_cadastro` varchar(20) DEFAULT NULL,
  `data_premio` varchar(20) DEFAULT NULL,
  `PrePago` varchar(1) DEFAULT 'N',
  `Cota` int(11) DEFAULT 0,
  `CotaDias` int(11) DEFAULT 0,
  `obs` text DEFAULT NULL,
  `MensagemInterna` text DEFAULT NULL,
  `bloqueado` varchar(1) DEFAULT 'N',
  `inativo` varchar(1) DEFAULT 'N',
  `LimiteUser` int(11) DEFAULT 0,
  `perfil` varchar(200) DEFAULT '',
  `LimiteTeste` int(11) DEFAULT 10,
  VencEmail varchar(20) DEFAULT NULL,
  VencSMS varchar(20) DEFAULT NULL,
  ValorCobrado varchar(20) DEFAULT NULL,
  ValorCobradoCabo varchar(20) DEFAULT NULL,
  DataEnviado varchar(30) DEFAULT NULL,
  conexao varchar(1) DEFAULT 'N',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

DROP TABLE IF EXISTS `teste`;


CREATE TABLE `teste` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `CadUser` varchar(80) DEFAULT NULL,
  `usuario` varchar(80) DEFAULT NULL,
  `senha` varchar(120) DEFAULT NULL,
  `nome` varchar(80) DEFAULT NULL,
  `sobrenome` varchar(80) DEFAULT NULL,
  `email` varchar(120) DEFAULT NULL,
  `foto` varchar(120) DEFAULT NULL,
  `celular` varchar(40) DEFAULT NULL,
  `data_nascimento` varchar(20) DEFAULT NULL,
  `data_cadastro` varchar(20) DEFAULT NULL,
  `data_premio` varchar(20) DEFAULT NULL,
  `obs` text DEFAULT NULL,
  `MensagemInterna` text DEFAULT NULL,
  `bloqueado` varchar(1) DEFAULT 'N',
  `inativo` varchar(1) DEFAULT 'N',
  `perfil` varchar(200) DEFAULT 'Teste',
  `conexao` varchar(1) DEFAULT 'N',
  `xml` varchar(10) DEFAULT 'N',
  VencEmail varchar(20) DEFAULT NULL,
  VencSMS varchar(20) DEFAULT NULL,
  DataEnviado varchar(30) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

DROP TABLE IF EXISTS `usuario`;


CREATE TABLE `usuario` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `CadUser` varchar(80) DEFAULT NULL,
  `usuario` varchar(80) DEFAULT NULL,
  `senha` varchar(120) DEFAULT NULL,
  `nome` varchar(80) DEFAULT NULL,
  `sobrenome` varchar(80) DEFAULT NULL,
  `email` varchar(120) DEFAULT NULL,
  `foto` varchar(120) DEFAULT NULL,
  `celular` varchar(40) DEFAULT NULL,
  `data_nascimento` varchar(20) DEFAULT NULL,
  `data_cadastro` varchar(20) DEFAULT NULL,
  `data_premio` varchar(20) DEFAULT NULL,
  `ValorCobrado` varchar(20) DEFAULT NULL,
  `ValorCobradoCab` varchar(20) DEFAULT NULL,
  `obs` text DEFAULT NULL,
  `MensagemInterna` text DEFAULT NULL,
  `bloqueado` varchar(1) DEFAULT 'N',
  `inativo` varchar(1) DEFAULT 'N',
  `conexao` varchar(1) DEFAULT 'N',
  `perfil` varchar(120) DEFAULT NULL,
  `xml` varchar(10) DEFAULT 'N',
  VencEmail varchar(20) DEFAULT NULL,
  VencSMS varchar(20) DEFAULT NULL,
  DataEnviado varchar(30) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE DATABASE IF NOT EXISTS `painel_acessos` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci */;

USE `painel_acessos`;

DROP TABLE IF EXISTS `admin`;


CREATE TABLE `admin` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `CadUser` varchar(80) DEFAULT NULL,
  `grupo` varchar(1) DEFAULT NULL,
  `AdminVisualizar` varchar(1) DEFAULT NULL,
  `AdminAcesso` varchar(1) DEFAULT 'S',
  `AdminInfo` varchar(1) DEFAULT 'S',
  `AdminMensagem` varchar(1) DEFAULT 'S',
  `AdminBloquear` varchar(1) DEFAULT 'S',
  `AdminDesativar` varchar(1) DEFAULT 'S',
  `AdminEditar` varchar(1) DEFAULT 'S',
  `AdminExcluir` varchar(1) DEFAULT 'S',
  `AdminAdicionar` varchar(1) DEFAULT 'S',
  `AdminLogin` varchar(1) DEFAULT 'S',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

DROP TABLE IF EXISTS `email_adicionar`;


CREATE TABLE `email_adicionar` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `CadUser` varchar(80) DEFAULT NULL,
  `grupo` varchar(1) DEFAULT NULL,
  `EmailadicionarVisualizar` varchar(1) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

DROP TABLE IF EXISTS `email_modelo`;


CREATE TABLE `email_modelo` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `CadUser` varchar(80) DEFAULT NULL,
  `grupo` varchar(1) DEFAULT NULL,
  `EmailModeloVisualizar` varchar(1) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

DROP TABLE IF EXISTS `imagemperfil`;


CREATE TABLE `imagemperfil` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `CadUser` varchar(80) DEFAULT NULL,
  `grupo` varchar(1) DEFAULT NULL,
  `ImagemperfilVisualizar` varchar(1) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

DROP TABLE IF EXISTS `opcoes`;


CREATE TABLE `opcoes` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `CadUser` varchar(80) DEFAULT NULL,
  `grupo` varchar(1) DEFAULT NULL,
  `OpcoesExportar` varchar(1) DEFAULT NULL,
  `OpcoesImportar` varchar(1) DEFAULT NULL,
  `OpcoesVencimento` varchar(1) DEFAULT NULL,
  `OpcoesRelatorio` varchar(1) DEFAULT NULL,
  `OpcoesGrupoAcesso` varchar(1) DEFAULT NULL,
  `OpcoesMascaraURL` varchar(1) DEFAULT NULL,
  `OpcoesLiberarComputador` varchar(1) DEFAULT NULL,
  `OpcoesCircular` varchar(1) DEFAULT NULL,
  `OpcoesBackup` varchar(1) DEFAULT NULL,
  `OpcoesEmailTemporario` varchar(1) DEFAULT NULL,
  `OpcoesStatusServer` varchar(1) DEFAULT 'S',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

DROP TABLE IF EXISTS `pagamentos`;


CREATE TABLE `pagamentos` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `CadUser` varchar(80) DEFAULT NULL,
  `grupo` varchar(1) DEFAULT NULL,
  `PagamentoPagSeguro` varchar(1) DEFAULT NULL,
  `PagamentoPayPal` varchar(1) DEFAULT NULL,
  `PagamentoMercadoPago` varchar(1) DEFAULT NULL,
  `PagamentoContaBancaria` varchar(1) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

DROP TABLE IF EXISTS `perfil`;


CREATE TABLE `perfil` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `CadUser` varchar(80) DEFAULT NULL,
  `grupo` varchar(1) DEFAULT NULL,
  `PerfilVisualizar` varchar(1) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

DROP TABLE IF EXISTS `rev`;


CREATE TABLE `rev` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `CadUser` varchar(80) DEFAULT NULL,
  `grupo` varchar(1) DEFAULT NULL,
  `RevVisualizar` varchar(1) DEFAULT NULL,
  `RevUrldeTeste` varchar(1) DEFAULT 'S',
  `RevInfo` varchar(1) DEFAULT 'S',
  `RevMensagem` varchar(1) DEFAULT 'S',
  `RevBloquear` varchar(1) DEFAULT 'S',
  `RevEditar` varchar(1) DEFAULT 'S',
  `RevExcluir` varchar(1) DEFAULT 'S',
  `RevAdicionar` varchar(1) DEFAULT 'S',
  `RevLogin` varchar(1) DEFAULT 'S',
  `RevAcesso` varchar(1) DEFAULT 'S',
  `RevDesativar` varchar(1) DEFAULT 'S',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

DROP TABLE IF EXISTS `servidorcsp`;


CREATE TABLE `servidorcsp` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `CadUser` varchar(80) DEFAULT NULL,
  `grupo` varchar(1) DEFAULT NULL,
  `ServidorcspVisualizar` varchar(1) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

DROP TABLE IF EXISTS `sms_adicionar`;


CREATE TABLE `sms_adicionar` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `CadUser` varchar(80) DEFAULT NULL,
  `grupo` varchar(1) DEFAULT NULL,
  `SMSadicionarVisualizar` varchar(1) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

DROP TABLE IF EXISTS `sms_modelo`;


CREATE TABLE `sms_modelo` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `CadUser` varchar(80) DEFAULT NULL,
  `grupo` varchar(1) DEFAULT NULL,
  `SMSModeloVisualizar` varchar(1) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

DROP TABLE IF EXISTS `status`;


CREATE TABLE `status` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `CadUser` varchar(80) DEFAULT NULL,
  `grupo` varchar(1) DEFAULT NULL,
  `StatusOnline` varchar(1) DEFAULT NULL,
  `StatusDesconectado` varchar(1) DEFAULT NULL,
  `StatusFalhado` varchar(1) DEFAULT NULL,
  `StatusLogs` varchar(1) DEFAULT NULL,
  `StatusReshare` varchar(1) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

DROP TABLE IF EXISTS `template`;


CREATE TABLE `template` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `CadUser` varchar(80) DEFAULT NULL,
  `grupo` varchar(1) DEFAULT NULL,
  `TemplateTema` varchar(1) DEFAULT NULL,
  `TemplateInfo` varchar(1) DEFAULT NULL,
  `TemplatePParede` varchar(1) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

DROP TABLE IF EXISTS `tempoteste`;


CREATE TABLE `tempoteste` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `CadUser` varchar(80) DEFAULT NULL,
  `grupo` varchar(1) DEFAULT NULL,
  `TesteTempoVisualizar` varchar(1) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

DROP TABLE IF EXISTS `teste`;


CREATE TABLE `teste` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `CadUser` varchar(80) DEFAULT NULL,
  `grupo` varchar(1) DEFAULT NULL,
  `TesteVisualizar` varchar(1) DEFAULT NULL,
  `TesteInfo` varchar(1) DEFAULT 'S',
  `TesteMensagem` varchar(1) DEFAULT 'S',
  `TesteBloquear` varchar(1) DEFAULT 'S',
  `TesteEditar` varchar(1) DEFAULT 'S',
  `TesteExcluir` varchar(1) DEFAULT 'S',
  `TesteAdicionar` varchar(1) DEFAULT 'S',
  `TesteLogin` varchar(1) DEFAULT 'S',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

DROP TABLE IF EXISTS `user`;


CREATE TABLE `user` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `CadUser` varchar(80) DEFAULT NULL,
  `grupo` varchar(1) DEFAULT NULL,
  `UserVisualizar` varchar(1) DEFAULT NULL,
  `UserInfo` varchar(1) DEFAULT 'S',
  `UserMensagem` varchar(1) DEFAULT 'S',
  `UserBloquear` varchar(1) DEFAULT 'S',
  `UserEditar` varchar(1) DEFAULT 'S',
  `UserExcluir` varchar(1) DEFAULT 'S',
  `UserAdicionar` varchar(1) DEFAULT 'S',
  `UserLogin` varchar(1) DEFAULT 'S',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

USE painel_geral;

INSERT INTO site_config (NomePainel, LegendaPainel, TemaPainel) VALUES ('CSPainel','Gerenciador de Painel','theme-default');

INSERT INTO captcha (status) VALUES ('N');

INSERT INTO versao (versao) VALUES ('2.8');

USE painel_user;

INSERT INTO admin (CadUser, usuario, senha, nome, sobrenome, email, foto, celular, data_nascimento, data_cadastro, obs, MensagemInterna, bloqueado, inativo) VALUES ('admin','admin','admin123','Administrador','CSP','admin@local.test','','','','2026-01-01','','','N','N');

USE painel_acessos;

INSERT INTO admin (CadUser,grupo,AdminVisualizar) VALUES ('admin','N','S');
INSERT INTO servidorcsp (CadUser,grupo,ServidorcspVisualizar) VALUES ('admin','N','S');
INSERT INTO perfil (CadUser,grupo,PerfilVisualizar) VALUES ('admin','N','S');
INSERT INTO imagemperfil (CadUser,grupo,ImagemperfilVisualizar) VALUES ('admin','N','S');
INSERT INTO email_adicionar (CadUser,grupo,EmailadicionarVisualizar) VALUES ('admin','N','S');
INSERT INTO email_modelo (CadUser,grupo,EmailModeloVisualizar) VALUES ('admin','N','S');
INSERT INTO template (CadUser,grupo,TemplateTema,TemplateInfo,TemplatePParede) VALUES ('admin','N','S','S','S');
INSERT INTO rev (CadUser,grupo,RevVisualizar) VALUES ('admin','N','S');
INSERT INTO user (CadUser,grupo,UserVisualizar) VALUES ('admin','N','S');
INSERT INTO teste (CadUser,grupo,TesteVisualizar) VALUES ('admin','N','S');
INSERT INTO sms_adicionar (CadUser,grupo,SMSadicionarVisualizar) VALUES ('admin','N','S');
INSERT INTO sms_modelo (CadUser,grupo,SMSModeloVisualizar) VALUES ('admin','N','S');
INSERT INTO tempoteste (CadUser,grupo,TesteTempoVisualizar) VALUES ('admin','N','S');
INSERT INTO opcoes (CadUser,grupo,OpcoesExportar,OpcoesImportar,OpcoesVencimento,OpcoesRelatorio,OpcoesGrupoAcesso,OpcoesMascaraURL,OpcoesLiberarComputador,OpcoesCircular,OpcoesBackup,OpcoesEmailTemporario) VALUES ('admin','N','S','S','S','S','S','S','S','S','S','S');
INSERT INTO status (CadUser,grupo,StatusOnline,StatusDesconectado,StatusFalhado,StatusLogs,StatusReshare) VALUES ('admin','N','S','S','S','S','S');
INSERT INTO pagamentos (CadUser,grupo,PagamentoPagSeguro,PagamentoPayPal,PagamentoMercadoPago,PagamentoContaBancaria) VALUES ('admin','N','S','S','S','S');

-- ============================================================
-- Tabelas usadas pelo codigo e ausentes do dump original
-- ============================================================
USE `painel_geral`;
CREATE TABLE IF NOT EXISTS `arquivo_backup` (id INT AUTO_INCREMENT PRIMARY KEY, data VARCHAR(30), local VARCHAR(255), size VARCHAR(30), tipo VARCHAR(30)) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
CREATE TABLE IF NOT EXISTS `backup` (id INT AUTO_INCREMENT PRIMARY KEY, status VARCHAR(1) DEFAULT 'N', tempo VARCHAR(20), horario VARCHAR(30), email VARCHAR(120)) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
CREATE TABLE IF NOT EXISTS `backup_automatizado` (id INT AUTO_INCREMENT PRIMARY KEY, status VARCHAR(1) DEFAULT 'N', tempo VARCHAR(20), horario VARCHAR(30), server VARCHAR(120)) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
CREATE TABLE IF NOT EXISTS `bancoemail` (id INT AUTO_INCREMENT PRIMARY KEY, CadUser VARCHAR(80), email VARCHAR(120), KEY idx_caduser (CadUser)) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
CREATE TABLE IF NOT EXISTS `comprar` (id INT AUTO_INCREMENT PRIMARY KEY, CadUser VARCHAR(80), comprador VARCHAR(120), dias VARCHAR(20), valor VARCHAR(30), perfil VARCHAR(120), conexao VARCHAR(1), PrePago VARCHAR(1), Quantidade VARCHAR(20), referencia VARCHAR(120), KEY idx_caduser (CadUser)) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
CREATE TABLE IF NOT EXISTS `config_suporte` (id INT AUTO_INCREMENT PRIMARY KEY, CadUser VARCHAR(80), SuportePaginacao VARCHAR(10), KEY idx_caduser (CadUser)) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
CREATE TABLE IF NOT EXISTS `contabancaria` (id INT AUTO_INCREMENT PRIMARY KEY, CadUser VARCHAR(80), banco VARCHAR(120), tipo VARCHAR(60), agencia VARCHAR(40), operacao VARCHAR(20), conta VARCHAR(40), favorecido VARCHAR(120), bloqueado VARCHAR(1) DEFAULT 'N', KEY idx_caduser (CadUser)) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
CREATE TABLE IF NOT EXISTS `contamercadopago` (id INT AUTO_INCREMENT PRIMARY KEY, CadUser VARCHAR(80), clientid VARCHAR(255), clientsecret VARCHAR(255), bloqueado VARCHAR(1) DEFAULT 'N', KEY idx_caduser (CadUser)) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
CREATE TABLE IF NOT EXISTS `contapagseguro` (id INT AUTO_INCREMENT PRIMARY KEY, CadUser VARCHAR(80), email VARCHAR(120), token VARCHAR(255), bloqueado VARCHAR(1) DEFAULT 'N', KEY idx_caduser (CadUser)) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
CREATE TABLE IF NOT EXISTS `contapaypal` (id INT AUTO_INCREMENT PRIMARY KEY, CadUser VARCHAR(80), email VARCHAR(120), senha VARCHAR(255), bloqueado VARCHAR(1) DEFAULT 'N', KEY idx_caduser (CadUser)) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
CREATE TABLE IF NOT EXISTS `cupom` (id INT AUTO_INCREMENT PRIMARY KEY, CadUser VARCHAR(80), CriadoEm VARCHAR(30), Cupom VARCHAR(60), dias VARCHAR(20), perfil VARCHAR(120), UserDescontar VARCHAR(80), UserDescontarEm VARCHAR(30), KEY idx_caduser (CadUser)) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
CREATE TABLE IF NOT EXISTS `email_preferencias` (id INT AUTO_INCREMENT PRIMARY KEY, CadUser VARCHAR(80), DadosDeAcesso VARCHAR(1) DEFAULT 'S', DadosDeAcessoTeste VARCHAR(1) DEFAULT 'S', Renovacao VARCHAR(1) DEFAULT 'S', Vencimento VARCHAR(1) DEFAULT 'S', KEY idx_caduser (CadUser)) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
CREATE TABLE IF NOT EXISTS `email_teste` (id INT AUTO_INCREMENT PRIMARY KEY, CadUser VARCHAR(80), email VARCHAR(120), KEY idx_caduser (CadUser)) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
CREATE TABLE IF NOT EXISTS `emailtemporario` (id INT AUTO_INCREMENT PRIMARY KEY, email VARCHAR(120)) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
CREATE TABLE IF NOT EXISTS `grupodeacesso` (id INT AUTO_INCREMENT PRIMARY KEY, CadUser VARCHAR(80), nome VARCHAR(120), bloqueado VARCHAR(1) DEFAULT 'N', KEY idx_caduser (CadUser)) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
CREATE TABLE IF NOT EXISTS `mascaraurl` (id INT AUTO_INCREMENT PRIMARY KEY, CadUser VARCHAR(80), perfil VARCHAR(120), nome VARCHAR(120), url VARCHAR(255), porta VARCHAR(20), bloqueado VARCHAR(1) DEFAULT 'N', KEY idx_caduser (CadUser)) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
CREATE TABLE IF NOT EXISTS `mercadopago` (id INT AUTO_INCREMENT PRIMARY KEY, CadUser VARCHAR(80), comprador VARCHAR(120), data VARCHAR(30), item_number VARCHAR(60), payment_status VARCHAR(40), Referencia VARCHAR(120), StatusTransacao VARCHAR(60), KEY idx_caduser (CadUser)) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
CREATE TABLE IF NOT EXISTS `pagseguro` (id INT AUTO_INCREMENT PRIMARY KEY, CadUser VARCHAR(80), comprador VARCHAR(120), data VARCHAR(30), Referencia VARCHAR(120), StatusTransacao VARCHAR(60), TipoPagamento VARCHAR(60), KEY idx_caduser (CadUser)) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
CREATE TABLE IF NOT EXISTS `painel` (id INT AUTO_INCREMENT PRIMARY KEY, nome VARCHAR(120), url VARCHAR(255), porta VARCHAR(20), usuario VARCHAR(120), senha VARCHAR(255), protocolo VARCHAR(20), block VARCHAR(1) DEFAULT 'N') ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
CREATE TABLE IF NOT EXISTS `painel_config` (id INT AUTO_INCREMENT PRIMARY KEY, deskeys VARCHAR(255), ip VARCHAR(60), iplock VARCHAR(1) DEFAULT 'N', senha VARCHAR(255)) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
CREATE TABLE IF NOT EXISTS `paypal` (id INT AUTO_INCREMENT PRIMARY KEY, CadUser VARCHAR(80), comprador VARCHAR(120), data VARCHAR(30), item_number VARCHAR(60), payment_status VARCHAR(40), Referencia VARCHAR(120), StatusTransacao VARCHAR(60), KEY idx_caduser (CadUser)) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
CREATE TABLE IF NOT EXISTS `planos` (id INT AUTO_INCREMENT PRIMARY KEY, CadUser VARCHAR(80), nomeplano VARCHAR(120), tipoperfil VARCHAR(60), tipoplano VARCHAR(60), dias VARCHAR(20), valor VARCHAR(30), perfil VARCHAR(120), quantidade VARCHAR(20), KEY idx_caduser (CadUser)) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
CREATE TABLE IF NOT EXISTS `server` (id INT AUTO_INCREMENT PRIMARY KEY, nome VARCHAR(120), ip VARCHAR(255), porta VARCHAR(255), user VARCHAR(255), senha VARCHAR(255)) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
CREATE TABLE IF NOT EXISTS `sms` (id INT AUTO_INCREMENT PRIMARY KEY, CadUser VARCHAR(80), user VARCHAR(120), senha VARCHAR(255), bloqueado VARCHAR(1) DEFAULT 'N', KEY idx_caduser (CadUser)) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
CREATE TABLE IF NOT EXISTS `sms_preferencias` (id INT AUTO_INCREMENT PRIMARY KEY, CadUser VARCHAR(80), DadosDeAcesso VARCHAR(1) DEFAULT 'S', DadosDeAcessoTeste VARCHAR(1) DEFAULT 'S', Renovacao VARCHAR(1) DEFAULT 'S', Vencimento VARCHAR(1) DEFAULT 'S', KEY idx_caduser (CadUser)) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
CREATE TABLE IF NOT EXISTS `status_servidor` (id INT AUTO_INCREMENT PRIMARY KEY, status VARCHAR(1) DEFAULT 'N', celular VARCHAR(40), email VARCHAR(120)) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
CREATE TABLE IF NOT EXISTS `suporteresp` (id INT AUTO_INCREMENT PRIMARY KEY, UserEmissor VARCHAR(80), anexo VARCHAR(255), data VARCHAR(30), id_suporte INT, mensagem TEXT, KEY idx_suporte (id_suporte)) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
CREATE TABLE IF NOT EXISTS `tempovencimento` (id INT AUTO_INCREMENT PRIMARY KEY, tempo VARCHAR(20), bloqueado VARCHAR(1) DEFAULT 'N') ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
CREATE TABLE IF NOT EXISTS `email_modelo` (id INT AUTO_INCREMENT PRIMARY KEY, CadUser VARCHAR(80), tipo VARCHAR(60), assunto VARCHAR(200), mensagem TEXT, bloqueado VARCHAR(1) DEFAULT 'N', KEY idx_caduser (CadUser)) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
CREATE TABLE IF NOT EXISTS `sms_modelo` (id INT AUTO_INCREMENT PRIMARY KEY, CadUser VARCHAR(80), tipo VARCHAR(60), assunto VARCHAR(200), mensagem TEXT, bloqueado VARCHAR(1) DEFAULT 'N', KEY idx_caduser (CadUser)) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
CREATE TABLE IF NOT EXISTS `tempoteste` (id INT AUTO_INCREMENT PRIMARY KEY, tempo VARCHAR(20), bloqueado VARCHAR(1) DEFAULT 'N') ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- ============================================================
-- Dados iniciais
-- ============================================================
USE `painel_geral`;
INSERT INTO `painel_config` (`id`,`deskeys`,`ip`,`iplock`,`senha`) SELECT 1,'','','N','' FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM `painel_config`);
INSERT INTO `status_servidor` (`id`,`status`,`celular`,`email`) SELECT 1,'N','','' FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM `status_servidor`);
INSERT INTO `config_suporte` (`id`,`CadUser`,`SuportePaginacao`) SELECT 1,'admin','10' FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM `config_suporte`);
INSERT INTO `email_preferencias` (`id`,`CadUser`,`DadosDeAcesso`,`DadosDeAcessoTeste`,`Renovacao`,`Vencimento`) SELECT 1,'admin','S','S','S','S' FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM `email_preferencias`);
INSERT INTO `sms_preferencias` (`id`,`CadUser`,`DadosDeAcesso`,`DadosDeAcessoTeste`,`Renovacao`,`Vencimento`) SELECT 1,'admin','S','S','S','S' FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM `sms_preferencias`);
INSERT INTO `tempovencimento` (`id`,`tempo`,`bloqueado`) SELECT 1,'30','N' FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM `tempovencimento`);
INSERT INTO `grupodeacesso` (`id`,`CadUser`,`nome`,`bloqueado`) SELECT 1,'admin','Padrao','N' FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM `grupodeacesso`);
INSERT INTO `backup` (`id`,`status`,`tempo`,`horario`,`email`) SELECT 1,'N','24','0','' FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM `backup`);
INSERT INTO `backup_automatizado` (`id`,`status`,`tempo`,`horario`,`server`) SELECT 1,'N','24','0','' FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM `backup_automatizado`);
INSERT INTO `painel` (`id`,`nome`,`url`,`porta`,`usuario`,`senha`,`protocolo`,`block`) SELECT 1,'Painel Principal','127.0.0.1','80','admin','','http','N' FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM `painel`);

-- Perfis de acesso (usados em usuario/rev/teste e nas mascaras de URL)
INSERT INTO `perfil` (`id`,`nome`,`valorcsp`,`bloqueado`,`imagem`,`url`,`porta`,`painel`,`tipo`) SELECT 1,'Padrao','1','N',1,NULL,NULL,NULL,'Padrao' FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM `perfil` WHERE `nome`='Padrao');
INSERT INTO `perfil` (`id`,`nome`,`valorcsp`,`bloqueado`,`imagem`,`url`,`porta`,`painel`,`tipo`) SELECT 2,'Premium','2','N',1,NULL,NULL,NULL,'Premium' FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM `perfil` WHERE `nome`='Premium');
INSERT INTO `perfil_icone` (`id`,`img`,`nome`) SELECT 1,'default.png','Padrao' FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM `perfil_icone` WHERE `img`='default.png');
INSERT INTO `perfil_icone` (`id`,`img`,`nome`) SELECT 2,'premium.png','Premium' FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM `perfil_icone` WHERE `img`='premium.png');

-- Modelos de e-mail e SMS (texto base; editaveis no painel)
INSERT INTO `email_modelo` (`CadUser`,`tipo`,`assunto`,`mensagem`,`bloqueado`) SELECT 'admin','DadosDeAcesso','Seus dados de acesso','Ola, seguem os dados de acesso ao painel.','N' FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM `email_modelo` WHERE `tipo`='DadosDeAcesso');
INSERT INTO `email_modelo` (`CadUser`,`tipo`,`assunto`,`mensagem`,`bloqueado`) SELECT 'admin','Renovacao','Renovacao efetuada','Ola, sua renovacao foi efetuada com sucesso.','N' FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM `email_modelo` WHERE `tipo`='Renovacao');
INSERT INTO `email_modelo` (`CadUser`,`tipo`,`assunto`,`mensagem`,`bloqueado`) SELECT 'admin','Vencimento','Aviso de vencimento','Ola, seu acesso esta proximo do vencimento.','N' FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM `email_modelo` WHERE `tipo`='Vencimento');
INSERT INTO `sms_modelo` (`CadUser`,`tipo`,`assunto`,`mensagem`,`bloqueado`) SELECT 'admin','DadosDeAcesso','Dados de acesso','Ola, seguem os dados de acesso ao painel.','N' FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM `sms_modelo` WHERE `tipo`='DadosDeAcesso');
INSERT INTO `sms_modelo` (`CadUser`,`tipo`,`assunto`,`mensagem`,`bloqueado`) SELECT 'admin','Renovacao','Renovacao efetuada','Ola, sua renovacao foi efetuada com sucesso.','N' FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM `sms_modelo` WHERE `tipo`='Renovacao');
INSERT INTO `sms_modelo` (`CadUser`,`tipo`,`assunto`,`mensagem`,`bloqueado`) SELECT 'admin','Vencimento','Aviso de vencimento','Ola, seu acesso esta proximo do vencimento.','N' FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM `sms_modelo` WHERE `tipo`='Vencimento');

-- Tempos de teste padrao
INSERT INTO `tempoteste` (`tempo`,`bloqueado`) SELECT '1','N' FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM `tempoteste` WHERE `tempo`='1');
INSERT INTO `tempoteste` (`tempo`,`bloqueado`) SELECT '3','N' FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM `tempoteste` WHERE `tempo`='3');
INSERT INTO `tempoteste` (`tempo`,`bloqueado`) SELECT '7','N' FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM `tempoteste` WHERE `tempo`='7');

-- Admin inicial: usuario admin / senha admin123 (o login compara a senha em texto puro)
USE `painel_user`;
INSERT INTO `admin` (`CadUser`,`usuario`,`senha`,`nome`,`sobrenome`,`email`,`foto`,`celular`,`data_nascimento`,`data_cadastro`,`obs`,`MensagemInterna`,`bloqueado`,`inativo`,`perfil`) SELECT 'admin','admin','admin123','Administrador','CSP','admin@localhost','','','','2026-01-01','','','N','N','' FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM `admin` WHERE `usuario`='admin');

USE `painel_acessos`;
INSERT INTO `admin` (`CadUser`,`grupo`,`AdminVisualizar`) SELECT 'admin','N','S' FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM `admin` WHERE `CadUser`='admin');
INSERT INTO `user` (`CadUser`,`grupo`,`UserVisualizar`) SELECT 'admin','N','S' FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM `user` WHERE `CadUser`='admin');
INSERT INTO `rev` (`CadUser`,`grupo`,`RevVisualizar`) SELECT 'admin','N','S' FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM `rev` WHERE `CadUser`='admin');
INSERT INTO `teste` (`CadUser`,`grupo`,`TesteVisualizar`) SELECT 'admin','N','S' FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM `teste` WHERE `CadUser`='admin');
INSERT INTO `perfil` (`CadUser`,`grupo`,`PerfilVisualizar`) SELECT 'admin','N','S' FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM `perfil` WHERE `CadUser`='admin');
INSERT INTO `servidorcsp` (`CadUser`,`grupo`,`ServidorcspVisualizar`) SELECT 'admin','N','S' FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM `servidorcsp` WHERE `CadUser`='admin');
INSERT INTO `opcoes` (`CadUser`,`grupo`,`OpcoesExportar`,`OpcoesImportar`,`OpcoesVencimento`,`OpcoesRelatorio`,`OpcoesGrupoAcesso`,`OpcoesMascaraURL`,`OpcoesLiberarComputador`,`OpcoesCircular`,`OpcoesBackup`,`OpcoesEmailTemporario`,`OpcoesStatusServer`) SELECT 'admin','N','S','S','S','S','S','S','S','S','S','S','S' FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM `opcoes` WHERE `CadUser`='admin');

SET FOREIGN_KEY_CHECKS=1;
-- fim
ALTER TABLE `admin` ADD COLUMN IF NOT EXISTS `PagamentoContaBancaria` varchar(1) DEFAULT 'S';
ALTER TABLE `admin` ADD COLUMN IF NOT EXISTS `PagamentoMercadoPago` varchar(1) DEFAULT 'S';
ALTER TABLE `admin` ADD COLUMN IF NOT EXISTS `PagamentoPagSeguro` varchar(1) DEFAULT 'S';
ALTER TABLE `admin` ADD COLUMN IF NOT EXISTS `PagamentoPayPal` varchar(1) DEFAULT 'S';
ALTER TABLE `email_adicionar` ADD COLUMN IF NOT EXISTS `EmailadicionarAdicionar` varchar(1) DEFAULT 'S';
ALTER TABLE `email_adicionar` ADD COLUMN IF NOT EXISTS `EmailadicionarBloquear` varchar(1) DEFAULT 'S';
ALTER TABLE `email_adicionar` ADD COLUMN IF NOT EXISTS `EmailadicionarEditar` varchar(1) DEFAULT 'S';
ALTER TABLE `email_adicionar` ADD COLUMN IF NOT EXISTS `EmailadicionarExcluir` varchar(1) DEFAULT 'S';
ALTER TABLE `email_modelo` ADD COLUMN IF NOT EXISTS `EmailModeloAdicionar` varchar(1) DEFAULT 'S';
ALTER TABLE `email_modelo` ADD COLUMN IF NOT EXISTS `EmailModeloBloquear` varchar(1) DEFAULT 'S';
ALTER TABLE `email_modelo` ADD COLUMN IF NOT EXISTS `EmailModeloEditar` varchar(1) DEFAULT 'S';
ALTER TABLE `email_modelo` ADD COLUMN IF NOT EXISTS `EmailModeloExcluir` varchar(1) DEFAULT 'S';
ALTER TABLE `email_modelo` ADD COLUMN IF NOT EXISTS `EmailModeloPreferencias` varchar(1) DEFAULT 'S';
ALTER TABLE `imagemperfil` ADD COLUMN IF NOT EXISTS `ImagemperfilAdicionar` varchar(1) DEFAULT 'S';
ALTER TABLE `imagemperfil` ADD COLUMN IF NOT EXISTS `ImagemperfilExcluir` varchar(1) DEFAULT 'S';
ALTER TABLE `opcoes` ADD COLUMN IF NOT EXISTS `OpcoesCupom` varchar(1) DEFAULT 'S';
ALTER TABLE `opcoes` ADD COLUMN IF NOT EXISTS `OpcoesDesenvolvedor` varchar(1) DEFAULT 'S';
ALTER TABLE `opcoes` ADD COLUMN IF NOT EXISTS `OpcoesEmailTeste` varchar(1) DEFAULT 'S';
ALTER TABLE `perfil` ADD COLUMN IF NOT EXISTS `PerfilAdicionar` varchar(1) DEFAULT 'S';
ALTER TABLE `perfil` ADD COLUMN IF NOT EXISTS `PerfilBloquear` varchar(1) DEFAULT 'S';
ALTER TABLE `perfil` ADD COLUMN IF NOT EXISTS `PerfilEditar` varchar(1) DEFAULT 'S';
ALTER TABLE `perfil` ADD COLUMN IF NOT EXISTS `PerfilExcluir` varchar(1) DEFAULT 'S';
ALTER TABLE `rev` ADD COLUMN IF NOT EXISTS `UserVisualizar` varchar(1) DEFAULT 'S';
ALTER TABLE `sms_adicionar` ADD COLUMN IF NOT EXISTS `SMSadicionarAdicionar` varchar(1) DEFAULT 'S';
ALTER TABLE `sms_adicionar` ADD COLUMN IF NOT EXISTS `SMSadicionarBloquear` varchar(1) DEFAULT 'S';
ALTER TABLE `sms_adicionar` ADD COLUMN IF NOT EXISTS `SMSadicionarEditar` varchar(1) DEFAULT 'S';
ALTER TABLE `sms_adicionar` ADD COLUMN IF NOT EXISTS `SMSadicionarExcluir` varchar(1) DEFAULT 'S';
ALTER TABLE `sms_modelo` ADD COLUMN IF NOT EXISTS `SMSModeloAdicionar` varchar(1) DEFAULT 'S';
ALTER TABLE `sms_modelo` ADD COLUMN IF NOT EXISTS `SMSModeloBloquear` varchar(1) DEFAULT 'S';
ALTER TABLE `sms_modelo` ADD COLUMN IF NOT EXISTS `SMSModeloEditar` varchar(1) DEFAULT 'S';
ALTER TABLE `sms_modelo` ADD COLUMN IF NOT EXISTS `SMSModeloExcluir` varchar(1) DEFAULT 'S';
ALTER TABLE `sms_modelo` ADD COLUMN IF NOT EXISTS `SMSModeloPreferencias` varchar(1) DEFAULT 'S';
ALTER TABLE `tempoteste` ADD COLUMN IF NOT EXISTS `TesteTempoAdicionar` varchar(1) DEFAULT 'S';
ALTER TABLE `tempoteste` ADD COLUMN IF NOT EXISTS `TesteTempoBloquear` varchar(1) DEFAULT 'S';
ALTER TABLE `tempoteste` ADD COLUMN IF NOT EXISTS `TesteTempoEditar` varchar(1) DEFAULT 'S';
ALTER TABLE `tempoteste` ADD COLUMN IF NOT EXISTS `TesteTempoExcluir` varchar(1) DEFAULT 'S';
ALTER TABLE `user` ADD COLUMN IF NOT EXISTS `TesteVisualizar` varchar(1) DEFAULT 'S';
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
