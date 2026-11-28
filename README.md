#  GhostStory Terminal (GSY)

**GhostStory Terminal** é um projeto independente de terminal personalizado, escrito em **Bash**. A proposta é reunir a experiência de um shell real com uma interface temática, animações em caracteres, atalhos e ferramentas simples para consultar informações do computador.

O projeto foi criado por **MKA**, desenvolvedor indie. A ideia é experimentar e deixar o uso do terminal mais visual e divertido, sem deixar de executar comandos Bash de verdade.

> **Atenção:** o GhostStory não é um sistema operacional, não é um emulador de terminal isolado e não é um ambiente seguro (*sandbox*). Os comandos são executados com as permissões do usuário que iniciou o programa.

**PARA TERMUX!!!!!!* Instale o dos2unix, bash, awk, ps e o tput (sem esses comandos pode acabar tanto erro!!!! qualquer problema consute uma IA {claude, gemini ou chatgpt}]
---

## ✨ Recursos

### Terminal Bash

- Executa comandos Bash do ambiente em que foi iniciado.
- Suporta pipes, redirecionamentos, variáveis e estruturas como `for` e `while`.
- Usa Readline para edição da linha de comando e navegação pelo histórico.
- Mantém o histórico da sessão em `~/.ghostterm_history`.
- Inclui atalhos para navegação e listagem de arquivos.

### Informações do sistema

O comando `dados` apresenta um painel com informações como:

- Usuário e nome do computador;
- Sistema e versão do kernel;
- Modelo do processador e quantidade de núcleos, quando disponíveis;
- Tempo desde a inicialização (*uptime*);
- Versão do Bash e informações do terminal;
- Quantidade aproximada de processos e comandos disponíveis;
- Data, horário e diretório atual;
- Informações de memória e uso dos sistemas de arquivos.

### Monitoramento

O comando `sysmon` exibe uma atualização periódica com indicadores de CPU, memória, tempo ligado, processos e carga do sistema.

### Efeitos e animações

O projeto também inclui recursos visuais feitos com sequências ANSI e caracteres:

- Chuva de caracteres no estilo *Matrix*;
- Relógio digital em ASCII;
- Fantasma atravessando o terminal;
- Céu estrelado;
- Fogos de artifício;
- Caveira e banner em ASCII;
- Paleta de 216 cores;
- Barras, contadores e animações de carregamento.

A sequência de inicialização é uma apresentação visual. As mensagens de boot e a animação chamada “Memory Test” não são testes reais de BIOS, kernel ou memória física.

---

## 💻 Compatibilidade

O material do projeto indica estes ambientes como alvos:

- **Linux**
- **Cygwin** (Windows)
- **Termux** (Android)

A compatibilidade pode variar conforme a distribuição, a versão do Bash e os utilitários instalados. Algumas funções consultam arquivos e dados comuns em ambientes Linux, como `/proc/meminfo`, `/proc/stat` e `/proc/uptime`; por isso, nem todos os indicadores necessariamente estarão disponíveis em todos os ambientes.

### Requisitos

- Bash **4 ou superior**;
- Um terminal com suporte a sequências ANSI e cores;
- Utilitários de sistema compatíveis, como `awk`, `cut`, `date`, `df`, `grep`, `head`, `sed`, `sleep`, `ps` e `wc`.

Alguns recursos usam também `tput`, `nproc`, `seq`, `fmt` ou `column`. A disponibilidade desses comandos depende do ambiente.

---

## 📥 Instalação e execução

### 1. Baixe o projeto

Clone o repositório:

```bash
git clone https://github.com/ghoststorymka/gsy.git
cd gsy
```

Também é possível baixar o projeto como ZIP pelo GitHub e abrir a pasta no terminal.

### 2. Gere o terminal

Na versão distribuída no pacote original, o arquivo **`gys - comando inicial.txt`** contém os comandos de instalação. Execute-o com Bash:

```bash
bash "gys - comando inicial.txt"
```

Esse arquivo cria `ghostterm.sh`, concede permissão de execução e ajusta os finais de linha.

### 3. Inicie o GhostStory

```bash
./ghostterm.sh
```

Para abrir diretamente, sem a animação de introdução:

```bash
./ghostterm.sh --rapido
```

> Se o repositório for reorganizado e o script `ghostterm.sh` já estiver incluído diretamente, não é necessário executar o arquivo gerador novamente.

---

## ⌨️ Comandos do GhostStory

Digite `help` para exibir a ajuda dentro do terminal.

| Comando | Descrição |
| --- | --- |
| `help` | Exibe a lista de recursos do GhostStory. |
| `dados` | Mostra o painel de informações do sistema. |
| `sysmon` | Inicia o monitor por 15 atualizações. |
| `sysmon 30` | Executa o monitor por 30 atualizações, aproximadamente 30 segundos. |
| `cmds` | Lista e conta os comandos encontrados no ambiente Bash. |
| `cmds grep` | Filtra a lista de comandos pelo texto informado. |
| `matrix` | Mostra a animação de chuva de caracteres por 8 segundos. |
| `matrix 10` | Mostra a animação por 10 segundos. |
| `relogio` | Exibe o relógio digital por 10 segundos. |
| `relogio 20` | Exibe o relógio por 20 segundos. |
| `fantasma` | Anima um fantasma atravessando a tela. |
| `estrelas` | Exibe a animação de céu estrelado. |
| `fogos` | Exibe a animação de fogos de artifício. |
| `caveira` | Desenha uma caveira em ASCII. |
| `banner` | Mostra o banner do GhostStory. |
| `cores` | Exibe a paleta de 216 cores. |
| `exit`, `logout` ou `sair` | Encerra a sessão do GhostStory. |

### Atalhos incluídos

| Atalho | Ação |
| --- | --- |
| `ll` | Lista arquivos em formato detalhado, incluindo ocultos. |
| `la` | Lista arquivos, incluindo ocultos. |
| `..` | Volta um diretório. |
| `...` | Volta dois diretórios. |

Também há aliases para colorir a saída de `ls` e `grep`.

---

## 📊 Sobre os indicadores

Os painéis consultam informações do ambiente, mas alguns cálculos são simplificados:

- O uso de memória é estimado a partir de `MemTotal` e `MemFree`; não representa necessariamente a memória disponível ao sistema.
- A lista de processos depende do comportamento do comando `ps` disponível no ambiente.
- O contador de comandos lista nomes encontrados pelo Bash; não representa a quantidade de comandos executados.
- As barras da sequência de introdução são animações visuais, não medições de atividade real.

Por isso, use os valores como informações básicas e ilustrativas, não como ferramenta profissional de diagnóstico ou monitoramento.

---

## ⚠️ Segurança e limitações conhecidas

O GhostStory executa a linha digitada usando `eval`. Isso permite que comandos e recursos do Bash funcionem, mas também significa que uma instrução digitada pode alterar arquivos, configurações ou o próprio sistema, conforme as permissões do usuário.

O código possui uma verificação simples que identifica alguns comandos potencialmente perigosos e pede a confirmação `SIM`. **Essa verificação não é uma proteção completa:** ela não reconhece todas as formas de executar operações destrutivas e não substitui um ambiente isolado.

- Não execute comandos que você não entende.
- Não cole instruções de fontes desconhecidas.
- Não execute o terminal como administrador ou `root` sem necessidade.
- Faça cópias de segurança dos arquivos importantes.

Algumas funções podem apresentar diferenças ou falhas dependendo do sistema, do tamanho do terminal e dos utilitários instalados. O monitor de processos, em particular, usa opções de `ps` que podem não existir em todas as implementações.

---

## 🛠️ Desenvolvimento e contribuições

O projeto está em desenvolvimento. Relatos de bugs e sugestões podem ser enviados pela área de [Issues do GitHub](https://github.com/ghoststorymka/gsy/issues).

Ao relatar um problema, informe:

1. O sistema e o ambiente utilizados (Linux, Cygwin ou Termux);
2. A versão do Bash;
3. O comando executado;
4. A mensagem de erro e, se possível, os passos para reproduzir o problema.

O projeto também menciona a ideia de desenvolver futuramente uma versão HTML como terminal secundário para navegador. **Essa versão web não faz parte do código incluído neste pacote.**

---

## 👨‍💻 Autor

**MKA** — desenvolvedor indie.

Projeto: [GhostStory Terminal](https://github.com/ghoststorymka/gsy)

---

## 📄 Licença

O pacote analisado não contém um arquivo de licença. Até que uma licença seja adicionada pelo autor, não presuma que o código está liberado para reutilização, modificação ou redistribuição.
