# Painel 5.0 — Tema 3D

Instalador automático do Painel 5.0 (tema 3D) para Ubuntu.
Apache + PHP 8 + MariaDB, com banco de dados completo e backup automático.

> **Repositório PÚBLICO** — instalação em 1 comando, sem token.

## Instalação em 1 comando (sem token, sem nada manual)

```bash
curl -fsSL https://raw.githubusercontent.com/rodrigosystem1800-code/painel5.0/main/instalar.sh | sudo bash
```

O `instalar.sh` baixa tudo sozinho do GitHub (scripts, banco e pacote do painel),
descompacta em `/tmp/painel` e chama o `banco/install.sh`, que instala
Apache + PHP 8 + MariaDB, cria as 3 bases, importa o dump e configura o painel.

## Atualizar um painel já instalado (sem tocar no banco)

```bash
curl -fsSL https://raw.githubusercontent.com/rodrigosystem1800-code/painel5.0/main/atualizar.sh | sudo bash
```

O `atualizar.sh` baixa o `painel5.0-tema3d.zip` do GitHub, faz backup de todos os
arquivos que serão substituídos em `/var/www/html/painel_backups/atualizacao-<data>/`
e copia os arquivos novos para `/var/www/html/painel`.

- **Não** reinstala o banco, **não** importa SQL, **não** apaga arquivos que não existem no pacote
- **Não** toca em `DadosServidor.php`, `conexao.php` nem `config-captcha.php`
- Variáveis opcionais: `APP_DIR=/var/www/html/painel`, `ZIP_LOCAL=/tmp/painel5.0-tema3d.zip`, `REPO_BRANCH=main`
- Para voltar atrás: `sudo cp -a /var/www/html/painel_backups/atualizacao-<data>/. /var/www/html/painel/`

## Instalação pelo PuTTY (pacote local, funciona sempre)

1. Baixe o `painel5.0-instalador.zip` e envie para o servidor:

```bash
pscp painel5.0-instalador.zip root@SEU-IP:/tmp/
```

2. No servidor (PuTTY):

```bash
sudo apt-get install -y unzip
cd /tmp && sudo unzip -o painel5.0-instalador.zip -d /tmp/painel
sudo bash /tmp/painel/instalar.sh
```

## Acesso

- URL: `http://SEU-IP/login.php`
- Usuário: `admin`
- Senha: `admin123` (troque no primeiro acesso)

## Depois de instalar

```bash
sudo bash /tmp/painel/banco/backup.sh --install-cron
sudo bash /tmp/painel/banco/https.sh seu.dominio.com seu@email.com
```

## Conteúdo do repositório

| Arquivo | Descrição |
|---|---|
| `instalar.sh` | Instalador automático (pacote local ou GitHub) |
| `atualizar.sh` | Atualizador de painel já instalado (sem tocar no banco) |
| `painel5.0-tema3d.zip` | Pacote do painel (código PHP) |
| `painel5.0-instalador.zip` | Pacote único para envio via PuTTY |
| `banco/install.sh` | Instalador do servidor (Apache, PHP, MariaDB) |
| `banco/backup.sh` | Backup automático |
| `banco/https.sh` | Certificado HTTPS (Let's Encrypt) |
| `banco/painel28_completo.sql` | Banco de dados completo (64 tabelas) |
| `banco/LEIA-ME.txt` | Instruções |
| `tutorial_instalacao_painel28.pdf` | Tutorial (só comandos) |
| `tutorial_instalacao_painel28.docx` | Tutorial editável |

## Contato

RSTV — 74999738273

## Notas da versão v26

- Área interna clara (#EEF2F7) com cards brancos e sombra 3D suave
- Sidebar escura em degradê azul-marinho/roxo com "CSPAINEL" em laranja
- Topbar escura translúcida com cápsula "Administrador" em laranja
- Item ativo do menu lateral destacado em roxo
- Login: fundo #090D1A, cena 3D isométrica, cartão glassmorphism
- Somente visual: rotas, menu, botões, SQL, auth e RPA não foram alterados

## Notas da versão v29 — correção da tela do CSP e da listagem de grupos

Causa: o dump do banco não trazia algumas colunas que o código PHP consulta.

- `painel_acessos.servidorcsp` não tinha `ServidorcspAdicionar`, `ServidorcspConfig`,
  `ServidorcspInfo`, `ServidorcspBloquear`, `ServidorcspEditar`, `ServidorcspExcluir`
  → a tela do CSP ficava em branco (erro `Unknown column 'ServidorcspAdicionar'`).
- `painel_user.admin` não tinha `data_premio`, `conexao`, `xml`, `grupo`, `PrePago`
  (e `rev`/`teste`/`usuario` também estavam sem algumas)
  → a listagem de grupos dava erro 500 no DataTables (`Unknown column 'data_premio'`).

Correção: `banco/fix_colunas_v29.sql` — só faz `ADD COLUMN IF NOT EXISTS`
(não apaga nem altera dados; pode rodar várias vezes). O `atualizar.sh` aplica
esse arquivo automaticamente, e o `painel28_completo.sql` já vem com as colunas.

Depois de atualizar, a tela do CSP mostra as configurações e o botão
"Adicionar" cadastra um CSP normalmente.

## Notas da versão v30 — correção do XML não gerado

Causa: o XML (`xml.php`) só lista usuários com `xml = 'S'`, e quem marca isso é o
`EnviarVerificarXmL.php`, chamado pelo `crontab.php`. Dois defeitos impediam o XML:

- `EnviarVerificarXmL.php` fazia `bindParam(':usuario', ...)` numa consulta que não
  tem `:usuario` → erro 500 (`Invalid parameter number`) e o script morria antes de
  marcar qualquer usuário.
- `LeituraTxt()`/`CriarTxt()` abriam `xml.txt` sem verificar se o arquivo existe →
  erro fatal (`fgets(): Argument #1 must be of type resource, bool given`) na
  primeira execução, quando `xml.txt` ainda não existe.
- O `crontab.php` nunca era agendado no cron (nem na instalação nem na atualização),
  então o XML nunca era atualizado.

Correção: `functions.php` (LeituraTxt/CriarTxt tolerantes a arquivo ausente),
`EnviarVerificarXmL.php` (bindParam removido), e o `atualizar.sh` / `banco/install.sh`
agora criam `/etc/cron.d/painel28-xml` chamando `crontab.php` a cada minuto.

## Notas da versão v32 — botão "Gerar XML agora" na tela do CSP

Na tela do CSP (index.php?p=csp) agora existe o botão **Gerar XML agora**
(verde, ao lado de "Configurações"). Ele chama `EnviarGerarXML.php`, que:

- percorre todos os usuários e testes e aplica a mesma regra do
  `EnviarVerificarXmL.php` (bloqueado, vencido, árvore de bloqueio) para marcar
  `xml = 'S'` / `'N'`;
- zera o cursor do `xml.txt` para o cron recomeçar do início;
- devolve a mensagem "XML gerado com sucesso! N usuário(s) no XML (M atualizar)."

O botão só aparece para quem tem a permissão `ServidorcspConfig = 'S'`
(a mesma de "Configurações"), e o `EnviarGerarXML.php` também confere essa
permissão no servidor — sem ela, redireciona para o login/index.

Arquivos alterados: `csp.php` (botão + função JS), `EnviarGerarXML.php` (novo),
`idioma/br.php`, `idioma/en.php`, `idioma/es.php` (textos GerarXML/XMLGeradoOk/XMLGeradoErro).
