# Painel 5.0 — Tema 3D

Instalador automático do Painel 5.0 (tema 3D / Dark Glass) para Ubuntu.
Apache + PHP 8 + MariaDB, com banco de dados completo e backup automático.

> **Repositório PRIVADO** — só o proprietário tem acesso.

## Instalação em 1 comando (sem token, sem nada manual)

```bash
curl -fsSL https://raw.githubusercontent.com/rodrigosystem1800-code/painel5.0/main/instalar.sh | sudo bash
```

O `instalar.sh` baixa o pacote sozinho, descompacta em `/tmp/painel` e chama o
`banco/install.sh`, que instala Apache + PHP 8 + MariaDB, cria as 3 bases,
importa o dump e configura o painel.

> O repositório é privado, então esse comando só funciona com um token do GitHub
> (veja abaixo). Sem token, use o pacote pelo PuTTY.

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

## Instalação por 1 comando (repositório privado, precisa de token)

Crie um token em GitHub → Settings → Developer settings → Personal access tokens
(escopo `repo`), e rode:

```bash
curl -fsSL -H "Authorization: token SEU_TOKEN" \
  https://raw.githubusercontent.com/rodrigosystem1800-code/painel5.0/main/instalar.sh | sudo bash
```

Ou, com o token em variável:

```bash
export GH_TOKEN=SEU_TOKEN
curl -fsSL -H "Authorization: token $GH_TOKEN" \
  https://raw.githubusercontent.com/rodrigosystem1800-code/painel5.0/main/instalar.sh | sudo bash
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
