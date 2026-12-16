# AI CLI Launcher

Lançador interativo para CLIs de IA com flags pré-configuradas. Nunca mais esqueça aquele comando gigante.

## Instalação

```bash
curl -fsSL https://raw.githubusercontent.com/Hiper-nexus/ai-launcher/main/install.sh | bash
```

Compatível com o Bash padrão do macOS (`3.2`) e com Linux moderno. Não precisa instalar Bash via Homebrew.

Ou manualmente:

```bash
curl -fsSL https://raw.githubusercontent.com/Hiper-nexus/ai-launcher/main/ai -o ~/.local/bin/ai
chmod +x ~/.local/bin/ai
```

### Windows

O launcher roda sobre o **Git Bash** (Git for Windows), que já traz Bash 5.x. No Git Bash, a instalação manual acima funciona igual. Depois crie o atalho para chamar `ai` do PowerShell e do CMD:

```bat
@echo off
"C:\Program Files\Git\bin\bash.exe" "%USERPROFILE%\.local\bin\ai" %*
```

Salve como `%USERPROFILE%\.local\bin\ai.cmd` e garanta que essa pasta está no `PATH` do usuário.

> **Não clone o repositório com `core.autocrlf=true`** (o padrão do Git for Windows) sem o `.gitattributes` deste repo. Com CRLF o Bash não reconhece o terminador de heredoc, e o `ai` usa dezenas deles.

O que muda no Windows está descrito em [Windows: o que é diferente](#windows-o-que-é-diferente).

## Uso

```bash
ai              # Menu interativo com status de cada CLI
ai c            # Claude Code direto
ai glm          # GLM 5.3 (Z.ai) via Claude Code — /model oferece o 5.3 Flash
ai gf           # sessão inteira no GLM 5.3 Flash (aliases: glm-flash, zf, flash)
ai ds           # DeepSeek V4.1 Flash (GA, model ID: deepseek-flash) via Claude Code
ai ds-pro       # DeepSeek V4-Pro (GA) via Claude Code
ai ds-v41       # DeepSeek V4.1 Flash — alias do ai ds
ai step         # Step Plan step-5-preview (StepFun, janela de 1M) via Claude Code
ai longcat      # LongCat-2.5 (Meituan, janela de 1M) via Claude Code (alias: lc; menu: 6)
ai lc2          # LongCat-2.0 em toda a sessão (alias: longcat-2)
ai mercury      # Mercury 3 (Inception, difusão, janela de 1M) via Claude Code + ponte LiteLLM local (aliases: merc, inception; menu: 7)
ai hy4          # Hy4 (Tencent Hunyuan, janela de 1M, com visão) via Claude Code (aliases: hy, hunyuan, tencent; menu: 8)
ai mint         # Macaron V1 (macaron-v1-coding-venti) via Claude Code (aliases: macaron, venti, mac, mv; menu: 5)
ai mint-codex   # Codex via Macaron V1 (provider responses; alias: mcx)
ai x            # Codex direto (1M por padrão no provider oficial)
ai sol          # Codex GPT-5.6 Sol com janela de 1M de contexto (aliases: x-1m, x1m)
ai fugu         # Codex via Sakana Fugu Ultra V2.0
ai claude-fugu  # Claude Code via endpoint Anthropic-compatible da Sakana
ai fugu -c model_reasoning_effort=xhigh  # Ultra V2.0 com raciocínio profundo
ai fugu-ultra   # Fugu Ultra V2.0
ai fugu-max     # Fugu Max V1.0
ai fugu-ultra -c model_reasoning_effort=max  # máximo disponível no Ultra V2.0
ai fugu-ultra-v2.0  # Fugu Ultra V2.0 explícito
ai fugu-ultra-v1.0  # Fugu Ultra V1.0
ai fugu-ultra-v1.1  # Fugu Ultra V1.1
ai g            # Gemini direto
ai k            # Kimi Code direto
ai cu           # Cursor Agent direto
ai dv           # Devin CLI (Cognition) — modo dangerous (auto-aprova tudo)
ai dv "prompt"  # Devin one-shot (modo print)
ai omp          # omp (oh-my-pi) direto — 60+ providers num só agente
ai omp models   # Providers/modelos que o omp enxerga hoje
ai mi           # MiMoCode (Xiaomi MiMo) — CLI própria, não é o Claude
ai mi "prompt"  # MiMoCode one-shot via 'mimo run'
ai mi -m xiaomi/mimo-v2.6-pro   # série V2.6 (1M de contexto)
ai mcode        # MiniMax Code — CLI própria da MiniMax (aliases: mmc, minimax; menu: 22)
ai mcode "prompt"  # MiniMax Code one-shot via 'mcode exec --permission full'
ai ol           # Ollama Cloud (roda em ollama.com, não na sua máquina)
ai ab           # GLM-5.3 sem censura (Abliteration.ai) — chat ou one-shot
ai vn           # Venice: Obliteratus Kimi K3.1 Pro sem censura — chat, one-shot ou Codex (`ai vn codex`)
ai c "prompt"   # Claude com prompt
ai conta        # Menu de contas Claude (troca sem logout, macOS)
ai conta save trabalho   # Salva a conta logada atual como "trabalho"
ai c --conta pessoal     # Troca para a conta "pessoal" e já lança o Claude
ai --history    # Ver histórico de uso
ai --config     # Editar flags
ai --help       # Ajuda
```

## CLIs suportadas

| CLI | Atalho | Flag padrão |
|-----|--------|-------------|
| Claude Code | `ai c` | `--dangerously-skip-permissions` |
| GLM/Z.ai | `ai glm` | Claude Code via provider `glm` — **GLM 5.3** nos slots sonnet/opus e **GLM 5.3 Flash** no haiku (troque no `/model` sem sair da sessão). Os modelCodes carregam o sufixo `[1m]` (mecanismo do próprio Claude Code para janela de 1M em modelos não reconhecidos — o client faz strip antes de chamar a API) |
| GLM Flash | `ai gf`, `ai glm-flash` | Mesmo provider `glm` — **GLM 5.3 Flash** (também 1M) em **todos** os slots |
| Muse Spark (Meta AI) | `ai ms` | CLI própria (REPL/one-shot) via `api.meta.ai`; `ai ms claude` abre no Claude Code (yolo); `ai ms model` escolhe o modelo para os dois caminhos |
| Codex | `ai x` | `--dangerously-bypass-approvals-and-sandbox` + `-c model_context_window=1000000 -c model_auto_compact_token_limit=900000` (1M por padrão no provider oficial; override com `-c` na linha ou `AI_CODEX_CONTEXT_WINDOW=""`) |
| Codex Sol 1M | `ai sol` | idem + `-m gpt-5.6-sol -c model_context_window=1000000 -c model_auto_compact_token_limit=900000` |
| Sakana Fugu | `ai fugu`, `ai fugu-ultra`, `ai fugu-max`, `ai fugu-ultra-v1.x`, `ai claude-fugu` | Ultra V2.0 por padrão no perfil Codex `fugu` ou no endpoint Anthropic-compatible |
| Macaron V1 (Mind Lab) | `ai mint`, `ai macaron`, `ai venti`, `ai mint-codex` (menu: 5) | Modelo **hospedado** (não é CLI de agente) — roda dentro do Claude Code (`ANTHROPIC_BASE_URL=https://mint.macaron.im`) ou do Codex (`wire_api=responses`). Default `macaron-v1-coding-venti`; troque com `AI_MACARON_MODEL=`. Key: `ai p add macaron` |
| Inception Mercury | `ai mercury`, `ai merc`, `ai inception` (menu: 7) | Modelo **hospedado** de difusão, sem CLI própria e sem endpoint Anthropic — roda no Claude Code por uma ponte LiteLLM local (`127.0.0.1:4417`, token próprio). Key: `ai mercury key` |
| Tencent Hy4 | `ai hy4`, `ai hy`, `ai hunyuan`, `ai tencent` (menu: 8) | Modelo **hospedado** da Tencent Hunyuan, com endpoint Anthropic no Token Plan internacional: roda direto no Claude Code, sem ponte. Key: `pbpaste \| ai hy4 key` |
| Gemini | `ai g` | `--yolo` |
| Kimi Code | `ai k` | `--auto` (never-ask; o `--yolo` do kimi ainda pede yes em ação arriscada/plano) |
| Grok (xAI) | `ai gr` | `--always-approve --permission-mode bypassPermissions` |
| Qoder | `ai q` | `--dangerously-skip-permissions` |
| Cursor Agent | `ai cu` | `--yolo --sandbox disabled --approve-mcps --trust` |
| omp (oh-my-pi) | `ai omp`, `ai o` | `--yolo` — agente único com 60+ providers; `-m` troca de modelo |
| MiMoCode (Xiaomi MiMo) | `ai mi`, `ai mimo` | CLI **própria** (binário `mimo`, fork do OpenCode) — não é o Claude com outro modelo. `--dangerously-skip-permissions`; one-shot via `mimo run`; modelos V2.6 (pro / ultraspeed / flash) e V2.5 |
| MiniMax Code | `ai mcode`, `ai mmc`, `ai minimax` (menu: 22) | CLI **própria** da MiniMax (binário `mcode`, open-source) — não é o Claude com o MiniMax-M3. TUI sem flag de yolo; one-shot via `mcode exec --permission full` |
| Antigravity | `ai a` | _(nenhuma)_ |
| Ollama Cloud | `ai ol` | roda em `ollama.com`, modelo `minimax-m3` |
| HF Endpoint (dedicado) | `ai hf` | seu modelo uncensored, servido por vLLM na Hugging Face |
| Featherless | `ai fl` | catálogo uncensored via API (21 mil+ modelos, plano pago) |
| Abliteration.ai | `ai ab` | GLM-5.3 hospedado, abliterated (sem censura) — chat, one-shot ou Claude Code (`ai ab claude`) |
| Venice.ai | `ai vn` | Modelos sem censura (default: Obliteratus Kimi K3.1 Pro) — chat, one-shot ou Codex (`ai vn codex`) |
| Qwen (Alibaba) | `ai qw` | Qwen Code 1.0 + `qwen4-max-preview` (Token Plan) — CLI própria **ou** dentro do Claude Code |
| Prime Agent | `ai prime`, `ai pa` | sessão persistente (sem one-shot); subcomandos e `--resume` passam direto |
| Devin CLI | `ai dv`, `ai devin` | `--permission-mode dangerous --respect-workspace-trust false` |

## omp (oh-my-pi)

Agente de terminal com harness próprio (LSP, DAP, subagents, plan mode, hashline
edits) e **60+ providers num binário só** — em vez de uma CLI por provider, você
troca de modelo com `/model` dentro da sessão ou com `-m` na linha de comando.

```bash
ai omp                       # REPL no modo yolo
ai o                         # atalho curto
ai omp "refatora esse hook"  # one-shot (modo print)
ai omp -m glm-5.2 "tarefa"   # outro modelo (fuzzy: "opus", "glm-5.2", "zai/glm-5.2")
ai omp --via glm "tarefa"    # prende num provider (glm→zai, qwen→alibaba-token-plan…)
ai omp -c                    # continua a última sessão
ai omp models                # providers/modelos disponíveis agora
ai omp usage                 # uso e limites de cada conta autenticada
```

Instalação (uma vez por máquina):

```bash
brew install can1357/tap/omp     # ou: curl -fsSL https://omp.sh/install | sh
brew upgrade can1357/tap/omp     # atualizar
```

### Máquina nova: `ai omp tune`

```bash
ai omp tune          # afinação + credenciais
ai omp tune --dry    # mostra o que faria, sem gravar
ai omp tune config   # só as settings
ai omp tune env      # só as keys
```

Duas metades com destinos diferentes:

- **Afinação** — vive neste repo (array `OMP_TUNE` no script). O `config.yml` do
  omp só tem roles de modelo e flags de comportamento, nenhum segredo, então
  versionar é seguro e a mesma afinação roda em qualquer máquina.
- **Credenciais** — saem do `providers.conf` local (chmod 600) para
  `~/.omp/agent/.env`, também 600. Nunca passam pelo git.

É idempotente, preserva variáveis que você escreveu à mão no `.env`, e uma chave
que não exista na versão instalada do omp é reportada e pulada em vez de abortar
o resto. `ai omp setup` continua abrindo o wizard do próprio omp.

O que a afinação liga, e por quê:

| chave | por quê |
|---|---|
| `lsp.diagnosticsOnEdit` | por padrão o LSP só reporta em `write`; o agente **edita** muito mais do que cria arquivo |
| `checkpoint.enabled` | expõe `checkpoint`/`rewind` — undo de turno |
| `features.unexpectedStopDetection` | reprompta quando ele diz "vou continuar" e para |
| `retry.fallbackChains` | com vários providers ligados, um 429 cai na cadeia em vez de parar |
| `task.isolation.mode: auto` | subagents editam em paralelo em clone CoW, sem conflito |
| `task.enableLsp` | subagent escrevia código sem diagnostics |
| `bashInterceptor.enabled` | bloqueia `cat`/`sed -i` e força as ferramentas próprias |
| `memory.backend: mnemopi` | pipeline no role `smol`; o backend `local` usa o `default` (caro) |
| `bash.patterns` | 14 regras `deny` — o modo yolo do omp ignora o aviso de comando crítico |

### Roteamento de modelo por folga de cota

`modelRoles` é a tabela de roteamento: o omp troca de modelo **sozinho, no meio da
missão**, conforme a função. Cada role tem uma frequência de chamada diferente, e é
isso — não só capacidade bruta — que decide onde cada modelo entra:

| role | quando dispara | frequência | critério |
|---|---|---|---|
| `default` | turno normal | alta | o mais forte, na assinatura mais folgada |
| `slow` | raciocínio profundo | baixa | o mais forte, sem teto de effort |
| `plan` | plan mode | 1x por missão | cabe um modelo forte de cota escassa |
| `smol` | fan-out de subagent, memória, títulos | **muito alta** | cota ociosa; effort baixo |
| `advisor` | revisão de cada turno | alta | bom revisor, conta pouco usada |
| `commit` | mensagem de commit | baixa | o mais barato que existir |
| `vision` | imagens | baixa | precisa aceitar imagem |

Rode `ai omp usage` antes de decidir: ele mostra o percentual consumido de cada conta.
Um role de frequência alta apontado para a assinatura mais gasta é o erro clássico —
e o inverso (cota diária ociosa absorvendo o fan-out) é dinheiro achado no chão.

`retry.fallbackChains` cobre o resto: quando o primário bate limite, o turno **termina**
no próximo da cadeia em vez de morrer no 429.

### Providers por API key

O omp lê `~/.omp/agent/.env` (chmod 600) antes de qualquer lookup de provider.
As keys que o launcher já guarda em `providers.conf` mapeiam assim:

| Slot no launcher | Variável no `.env` do omp | Provider no omp |
|------------------|---------------------------|-----------------|
| `glm` | `ZAI_API_KEY` | `zai` (GLM Coding Plan) |
| `sakana` | `SAKANA_API_KEY` | `sakana` (Fugu) |
| `deepseek` | `DEEPSEEK_API_KEY` | `deepseek` |
| `qwen` | `ALIBABA_TOKEN_PLAN_API_KEY` | `alibaba-token-plan` |
| `muse-spark` | `META_API_KEY` | `meta` (Muse Spark) |

Precedência: env já exportado > `<cwd>/.env` > `~/.omp/agent/.env` > `~/.omp/.env` > `~/.env`.

### Providers por OAuth

**Normalmente você não precisa fazer nada.** O omp lê as credenciais que as
outras CLIs já gravaram no disco (`~/.codex`, `~/.cursor`, `~/.antigravity`,
`~/.kimi`, `~/.grok`), então Codex, Cursor, Antigravity, Kimi e SuperGrok
aparecem em `ai omp usage` sem um único login. Confira antes de logar de novo.

Se algum não aparecer, entre com `/login <provider>` **dentro** da sessão do omp
(abre o browser). Cada provider é independente:

| CLI equivalente | Comando no omp |
|-----------------|----------------|
| Claude Code | `/login anthropic` |
| Codex (ChatGPT) | `/login openai-codex` |
| Gemini | `/login google-gemini-cli` |
| Antigravity | `/login google-antigravity` |
| Kimi Code | `/login kimi-code` |
| Grok / SuperGrok | `/login xai-oauth` |
| Cursor | `/login cursor` |
| GitHub Copilot | `/login github-copilot` |
| Qwen Portal | `/login qwen-portal` |

Anthropic aceita **várias contas**: rode `/login anthropic` uma vez por conta e o
omp faz rodízio com backoff por credencial (`ai omp usage` mostra o saldo de cada uma).

## Ollama

Por padrão o `ai ol` usa o **Ollama Cloud**: a inferência acontece nos servidores da Ollama, não na sua máquina. Não precisa de GPU, de daemon local nem do binário `ollama` — só de uma API key e do `python3`.

```bash
ai ol key                    # salva a API key (https://ollama.com/settings/keys)
ai ol                        # chat interativo no modelo padrão (minimax-m3)
ai ol "resume esse stack trace"   # one-shot
ai ol -m glm-5.2             # escolhe outro modelo cloud na hora
ai ol ls                     # lista os modelos servidos pelo cloud
ai ol local qwen3.5:9b       # roda na sua GPU (exige o binário ollama)
ai ol login                  # login por browser, habilita o REPL nativo 'ollama run'
```

No REPL: `/limpar` zera o contexto, `/sair` encerra.

Defaults por env var: `AI_OLLAMA_CLOUD_MODEL` (cloud) e `AI_OLLAMA_LOCAL_MODEL` (local). A key fica em `providers.conf` com `chmod 600`; `OLLAMA_API_KEY` no ambiente tem prioridade.

**Cloud x local — o que roda onde:** o Ollama Cloud serve apenas os modelos oficiais da library marcados com a tag `cloud` (18 no momento: `minimax-m3`, `glm-5.2`, `kimi-k3`, `qwen3.5:397b`, `gpt-oss:120b`, `deepseek-v4-pro`…). Modelos de comunidade — os que ficam num namespace de usuário, como `AI-TAVS/Qwen3.6-27B-Uncensored` — são **apenas artefatos de download**: a Ollama não roda inferência deles, e pedi-los na API do cloud devolve `404 model not found`. Para esses, use `ai ol local` (ou hospede o GGUF você mesmo num serviço de GPU).

## HF Endpoint (modelo dedicado uncensored)

`ai hf` fala com um **Inference Endpoint dedicado** seu na Hugging Face, servido por vLLM (API compatível com OpenAI). Diferente do Ollama Cloud (catálogo fixo, tudo alinhado), aqui **você escolhe qualquer peso do Hub** — inclusive modelos abliterated/uncensored — e o endpoint é só seu, sem fila compartilhada.

```bash
ai hf endpoint <url>         # salva a URL do endpoint (1x por máquina)
ai hf key                    # salva o token HF (1x por máquina)
ai hf                        # chat interativo (REPL)
ai hf "auditar esse binário" # one-shot
ai hf codex                  # abre o Codex usando este modelo
ai hf status                 # estado do endpoint / réplicas
ai hf menu                   # painel com o resumo de uso
```

**Modelo atual:** `thisnick/Llama-3.3-70B-Instruct-abliterated-FP8-Dynamic` — 70B sem censura, arquitetura Llama (100% suportada no vLLM), FP8, **não-thinking** (responde direto, sem despejar raciocínio). Bom em análise/engenharia reversa (identifica XOR, hashes, desofusca e reescreve código legível) e não recusa tarefas legítimas de RE que modelos alinhados recusariam.

**Via principal — `ai hf` (chat/RE):** cole o código ofuscado ou o dump do binário e receba a reconstrução legível. Rápido (~4-5s), sem censura, contexto de 32K.

**Limitações descobertas em produção (HF Inference Endpoints + vLLM):**
- **Multi-GPU não funciona** — deploys com `tensor-parallel` (x2, x4) falham em `make_async_mp_client`. Só **single-GPU (x1, 96 GB)** sobe. Isso limita o modelo ao que cabe em 96 GB e o contexto a ~32K com um 70B.
- **`ai hf codex` não funciona com o 70B** — o prompt de sistema do Codex (skills + tools + MCP) sozinho passa de 32K, estourando o contexto. O comando existe (`wire_api="responses"`, provider efêmero via `-c`, URL nunca gravada em disco), mas exigiria um modelo menor pra sobrar contexto — ao custo de inteligência. Para RE, **prefira o `ai hf` puro**.

**Segurança:** este repositório é público, então a URL do endpoint **não** fica hardcoded no script — ela é infra privada. Configure-a por máquina com `ai hf endpoint <url>` (fica em `providers.conf`, `chmod 600`) ou via `export AI_HF_ENDPOINT_URL=<url>`. Só o nome do modelo (público no Hub) vem como default. Em **outro Mac**: `ai hf endpoint <url>` + `ai hf key`. Ordem de busca do token: env (`HF_TOKEN`) → `providers.conf` → `~/.cache/huggingface/token` (de um `huggingface-cli login` anterior). Ordem da URL: env (`AI_HF_ENDPOINT_URL`) → `providers.conf`.

O endpoint usa **scale-to-zero**: dorme quando ocioso e acorda na primeira chamada (cold start ~1-2 min, tratado automaticamente pelo cliente).

**Respostas diretas:** o modelo é *thinking* e por padrão o cliente manda `enable_thinking: false` — resposta objetiva, sem despejar o raciocínio. Para religar o raciocínio (útil em problemas difíceis): `AI_HF_THINKING=1 ai hf`. Quando ligado, o raciocínio é exibido mas **não** entra no histórico do REPL (cada turno reenvia só a resposta final).

## Featherless (catálogo uncensored via API)

`ai fl` fala com o [Featherless](https://featherless.ai) — 21 mil+ modelos abliterated/uncensored do HuggingFace via API OpenAI-compatible, plano pago mensal, **não loga** nada. Contexto 32K.

```bash
ai fl key                    # salva a API key (1x por máquina)
ai fl "desofusca esse código: <cola>"   # RE one-shot
ai fl                        # chat contínuo
ai fl -m zetasepic/Qwen2.5-72B-Instruct-abliterated   # troca de modelo
ai fl ls coder               # lista modelos coder do plano
```

Modelo default: `huihui-ai/Qwen2.5-Coder-32B-Instruct-abliterated` (o melhor testado pra engenharia reversa — reconhece algoritmos de hash pelo nome, desofusca e reescreve legível, não recusa). Ajuste com `AI_FL_MODEL`. O cliente passa `User-Agent` de browser (o Featherless fica atrás de Cloudflare) e faz retry automático quando o modelo está lotado (`capacity_exhausted`, pois é compartilhado).

**HF vs Featherless:** o HF (`ai hf`) é dedicado e pay-per-hour (mais barato para uso esporádico, contexto até 128K na H200); o Featherless é flat mensal, compartilhado, com muito mais variedade de modelos. Ambos 32K por padrão. Para RE pontual, qualquer um serve; escolha por custo de uso.

## Abliteration.ai (GLM-5.3 hospedado, sem censura)

`ai ab` fala com o [Abliteration.ai](https://abliteration.ai) — o **GLM-5.3 com a direção de recusa removida nos pesos** (abliteration), servido atrás de uma API OpenAI-compatible. Diferente do HF/Featherless (modelos menores, 32K), aqui é um modelo frontier hospedado: billing por token, sem retenção de prompts.

```bash
ai ab key                    # salva a key ak_... (https://abliteration.ai, 1x por máquina)
ai ab                        # chat interativo no GLM-5.3 uncensored
ai ab "audita esse dump"     # one-shot
ai ab ls                     # catálogo vivo, do mais novo ao mais antigo
ai ab -m abliterated-model-large-flash-v2   # 1M, aceita imagem, 1/3 do preço
ai ab claude                 # Claude Code INTEIRO em cima do GLM-5.3 sem censura
```

**Modo Claude (`ai ab claude`)** — mesmo esquema do `ai glm`: o Claude Code vira só o harness e todo o raciocínio roda no GLM-5.3 abliterated, via endpoint Anthropic-compatible da abliteration.ai (`ANTHROPIC_BASE_URL`/`ANTHROPIC_AUTH_TOKEN` exportados só na sessão, nada gravado em `~/.claude`). O slot haiku (tarefas de fundo) usa o `abliterated-model-large-flash-v2`, mais barato — ajuste com `AI_AB_HAIKU_MODEL`. A compactação automática segue a recomendação oficial de 240K para o contexto de 256K (`AI_AB_AUTOCOMPACT_WINDOW`). Setup manual/documentação: [docs.abliteration.ai/integrations/claude-code](https://docs.abliteration.ai/integrations/claude-code).

Modelos: `abliterated-model-large-v2` (GLM-5.3, default), `abliterated-model-large-flash-v2` (dezembro de 2026: 1M, imagem, mais barato) e os anteriores, listados por `ai ab ls`. Thinking desligado por padrão; `AI_AB_THINKING=1` religa (no large-v2 o raciocínio não desliga, roda em low). Ajustes: `AI_AB_MODEL`, `AI_AB_HOST`. A key fica no `providers.conf` (chmod 600, slot `abliteration`); `ABLITERATION_API_KEY` no ambiente tem prioridade.

## Venice.ai (modelos sem censura)

`ai vn` fala com a [Venice](https://venice.ai). O default é o `obliteratus-kimi-k3-1-pro` (Kimi K3.1 Pro sem recusas, 1M de contexto, imagem e tool use). Útil para pesquisa de segurança e pentest autorizado.

```bash
ai vn key                    # salva a key (1x por máquina)
ai vn                        # chat interativo
ai vn "explique este CVE"    # one-shot
ai vn codex                  # agente: Codex inteiro no modelo da Venice
ai vn codex -m glm-5-3-flash-uncensored
ai vn ls                     # só os modelos sem censura, do mais novo ao mais antigo
```

O agente é o Codex porque a Venice não tem endpoint Anthropic-compatible (só `/chat/completions` e `/responses`). O provider vai por `-c`, só na sessão: nada é gravado em `~/.codex`. **O launcher abre o Codex sem sandbox nem aprovações**, como no item Codex do menu. Ajustes: `AI_VN_MODEL`, `AI_VN_EFFORT`, `AI_VN_HOST`. Key no `providers.conf` (slot `venice`); `VENICE_API_KEY` no ambiente tem prioridade.

No menu, 33 (Abliteration) e 35 (Venice) listam o catálogo vivo para escolher o modelo e o modo.

## LongCat (Meituan) — dentro do Claude Code

`ai longcat` abre o Claude Code com a sessão inteira no **LongCat-2.5**, o modelo agêntico da Meituan (release geral de novembro de 2026, substituindo o 2.5-Preview de setembro), servido pela [LongCat API Platform](https://longcat.ai/platform/docs/) num endpoint Anthropic-compatible. Funciona igual ao `ai glm`: o Claude Code é só o harness (ferramentas, skills, MCP) e o raciocínio roda no LongCat. Janela de 1M, até 256K de output, raciocínio e tool use.

```bash
ai longcat key               # salva a key ak_... (https://longcat.ai/platform/api_keys, 1x por máquina)
ai longcat ping              # testa key e endpoint e lista os modelos da conta
ai longcat                   # Claude Code no LongCat-2.5 (alias: lc)
ai longcat "explique o repo" # one-shot
ai lc2                       # sessão inteira no LongCat-2.0
```

No menu, a opção **6** (logo abaixo do Macaron, no grupo CLAUDE CODE) abre um painel com as duas variantes, o teste de conexão e a troca de key; digitar `longcat` no prompt do menu também funciona.

Detalhes testados direto contra a API em 25/09/2026 e 02/11/2026, e que o launcher já resolve:

- a key só é aceita como `Authorization: Bearer` (`ANTHROPIC_AUTH_TOKEN`). Via `x-api-key` volta 401, então um `ANTHROPIC_API_KEY` herdado do shell é removido;
- o sufixo `[1m]` é rejeitado no endpoint, mas o Claude Code o remove antes de chamar a API. Ele fica só no client, para o `/context` e o auto-compact enxergarem 1M em vez de ~200k;
- o id do modelo diferencia maiúsculas de minúsculas (`LongCat-2.5`);
- todos os slots (Sonnet, Opus, Haiku, subagentes) usam o 2.5. O slot Fable aponta para o 2.0, que fica disponível pelo `/model`. `CLAUDE_CODE_MAX_OUTPUT_TOKENS=262144` é o teto real do 2.5 (300000 volta 400; o 2.0 fica em 131072).

Ajustes: `AI_LONGCAT_MODEL`, `AI_LONGCAT_V2_MODEL`, `AI_LONGCAT_BASE_URL` (ex.: `https://api.longcat.chat/anthropic`, o domínio da China, que também responde). A key fica no `providers.conf` (chmod 600, slot `longcat`), fora do repositório.

## Inception Mercury — dentro do Claude Code

`ai mercury` abre o Claude Code com a sessão inteira no **Mercury 3**, o modelo de **difusão** da [Inception](https://docs.inceptionlabs.ai/): ele gera os tokens em paralelo em vez de um por vez, então responde muito rápido. Janela de 1M, até 131K de output, tool use (inclusive em paralelo). Conta nova ganha 100M tokens grátis.

```bash
ai mercury key                # salva a key sk_... (https://platform.inceptionlabs.ai/dashboard/api-keys, 1x por máquina)
ai mercury ping               # testa key e API, sobe a ponte e confere /v1/messages com texto e tool use
ai mercury                    # Claude Code no Mercury 3 (aliases: merc, inception, mercury-3)
ai mercury "explique o repo"  # one-shot
ai c --via mercury            # mesmo destino pelo --via
ai mercury stop               # derruba a ponte local
```

No menu, a opção **7** (logo abaixo do LongCat, no grupo CLAUDE CODE) abre um painel com o lançamento, o teste de conexão, a troca de key e o stop da ponte; digitar `mercury` no prompt do menu também funciona.

**Por que tem uma ponte.** A Inception não tem CLI de código própria e a API dela só fala OpenAI `/v1/chat/completions` (testado em 19/10/2026: `/v1/messages` e `/v1/responses` dão 404). O Codex atual também não serve: ele recusa provider de chat (`wire_api = "chat" is no longer supported`). Então o launcher segue a [integração oficial](https://docs.inceptionlabs.ai/integrations/claude-code): Claude Code → LiteLLM local (traduz Anthropic Messages ↔ Chat Completions) → Mercury 3.

- **Instalação automática na 1ª vez:** LiteLLM `1.99.0` (a versão que a Inception testou) num venv isolado em `~/.local/share/ai-launcher/mercury/venv` (~430 MB, via `uv` se houver; senão Python 3.11+). Nada vai para o Python do sistema.
- **Só local e com token:** a ponte escuta em `127.0.0.1:4417` e exige um token gerado na máquina (`bridge.token`, chmod 600). O Claude Code recebe esse token; a key da Inception fica só no processo da ponte. Antes de mandar o token, o launcher confere (via `lsof`) que quem escuta na porta é o processo que ele subiu: se outra conta ocupar a porta durante o boot, nada é enviado.
- **Fica no ar entre sessões** (a 2ª abre na hora). Se a key, a porta ou a config mudarem, a ponte velha cai e sobe outra sozinha. Porta ocupada por outro serviço dá erro, não é confundida com a ponte.
- **Sem cooldown:** com um modelo só, o LiteLLM bloquearia o modelo por 5s depois de qualquer erro (429 em sequência). O launcher desliga isso.
- O aviso `[claude-code:unrecognized_model]` é esperado com modelo que não é Claude; as chamadas vão para o Mercury normalmente.

**Imagens.** O Mercury só lê texto: [a tabela de modelos](https://docs.inceptionlabs.ai/get-started/models) lista só "Text" para Mercury 3, 2.5 e 2, e a API devolve `400 Image inputs are not supported for this model` para qualquer imagem. Não existe flag para isso, nem no Claude Code nem na API. Para não perder o recurso, a ponte tem um hook que troca cada imagem (colada no prompt ou devolvida pelo `Read`) por uma descrição em texto feita por um modelo com visão das keys que você já tem, e o Mercury trabalha em cima dela:

- **Quem descreve:** o primeiro com key, nesta ordem: DeepSeek V4.1 Flash, Macaron Venti, LongCat 2.5, Muse Spark. No teste de 19/10/2026 (imagem metade verde, metade azul) os quatro acertaram; o Flash levou 2s. GLM 5.3 e DeepSeek V4-Pro não leem imagem (um inventou uma paisagem, o outro disse que não via) e ficam de fora.
- **Cache:** o Claude Code reenvia o histórico a cada turno; cada imagem é descrita uma vez só.
- **Privacidade:** a imagem vai para o provider do descritor. `AI_MERCURY_VISION=off` desliga; aí a imagem vira um aviso em texto e o Mercury diz que não conseguiu ver. Escolha outro com `AI_MERCURY_VISION=macaron` (ou `longcat`, `muse-spark`).
- Em nenhum caso a sessão trava com o erro 400: se o descritor falhar, a imagem vira aviso e o pedido segue.

Ajustes: `AI_MERCURY_EFFORT` (`instant`/`low`/`medium`/`high`; o default do Mercury 3 é `low`), `AI_MERCURY_VISION`, `AI_MERCURY_PORT`, `AI_MERCURY_MODEL`. Log da ponte em `~/.local/share/ai-launcher/mercury/proxy.log`. A key fica no `providers.conf` (chmod 600, slot `inception`) ou em `INCEPTION_API_KEY`, fora do repositório.

## Tencent Hy4 — dentro do Claude Code

`ai hy4` abre o Claude Code com a sessão inteira no **Hy4**, o modelo da Tencent Hunyuan lançado em 04/11/2026 (sucessor do `hy4-preview`), servido pelo Token Plan internacional da [TokenHub](https://www.tencentcloud.com/document/product/1300). Funciona igual ao `ai glm`: o Claude Code é só o harness (ferramentas, skills, MCP) e o raciocínio roda no Hy4. Janela de 1M, input de até 960K, 64K de output, raciocínio, tool use e visão.

```bash
pbpaste | ai hy4 key      # salva a key sk-tp-... copiada (1x por máquina; assim ela não aparece no ps)
ai hy4 ping               # testa key e endpoint com uma chamada real
ai hy4                    # Claude Code no Hy4 (aliases: hy, hunyuan, tencent)
ai hy4 "explique o repo"  # one-shot
```

No menu, a opção **8** (logo abaixo do Mercury, no grupo CLAUDE CODE) abre um painel com o lançamento, o teste de conexão e a troca de key; digitar `hy4` no prompt do menu também funciona.

Detalhes testados direto contra a API em 04/11/2026, e que o launcher já resolve:

- a key `sk-tp-...` do Token Plan só faz inferência no caminho `/plan` do host internacional (`tokenhub-intl.tencentcloudmaas.com`). No `/v1/messages` comum das três regiões, e no Token Plan da China (`api.lkeap.cloud.tencent.com`), ela volta 401;
- o sufixo `[1m]` é recusado no endpoint (403), mas o Claude Code o remove antes de chamar a API. Ele fica só no client, para o `/context` e o auto-compact enxergarem 1M em vez de ~200k;
- o auto-compact fica em 960000, o input máximo da doc: compactar em 1M estouraria o limite da API;
- `CLAUDE_CODE_MAX_OUTPUT_TOKENS=64000` é o teto da doc. A API aceitou `max_tokens` de até 128000 sem erro, mas isso não é contrato;
- `/v1/models` e `count_tokens` dão 404 em `/plan`, por isso o `ai hy4 ping` faz uma chamada real em vez de listar modelos;
- o launcher **não** define `ENABLE_TOOL_SEARCH=false`, ao contrário do que a doc da Tencent pede. O endpoint aceita o carregamento sob demanda das ferramentas, e o `false` manda todas elas em cada pedido: na mesma tarefa, o input sem cache foi de 224K para 47K tokens, o que pesa na cota do plano;
- o aviso `[claude-code:unrecognized_model]` é esperado com modelo que não é Claude; as chamadas vão para o Hy4 normalmente.

Conferido com o Claude Code de verdade: `Read`, `Write`, `Bash`, subagente, leitura de imagem pelo `Read` e ferramenta MCP carregada pelo `ToolSearch`.

Ajustes: `AI_HY4_MODEL` (ex.: `hy4-preview[1m]`, que a key do plano também acessa) e `AI_HY4_BASE_URL` (a doc da Tencent indica `https://tokenhub-intl.tencentcloudmaas.com` para key comum da TokenHub, sem `sk-tp-`). A key fica no `providers.conf` (chmod 600, slot `hy4`), fora do repositório.

## Qwen (Alibaba Model Studio / Token Plan — duas opções)

O Qwen direto pela API da Alibaba, com o modelo `qwen4-max-preview` por padrão. Requer uma key do [Model Studio](https://modelstudio.console.alibabacloud.com) (Token Plan: `sk-sp-…`) — salve com `ai qw key`. Duas formas de usar o mesmo modelo:

```bash
ai qw            # Opção 1: Qwen Code 1.0 (a CLI própria do Qwen, binário nativo)
ai qw claude     # Opção 2: Claude Code usando o Qwen como backend
```

- **Opção 1 (`ai qw`)** — usa o [Qwen Code 1.0](https://qwen.ai/qwencode) (core do Qoder, open source). Instale com o script oficial, **não** pelo npm:

  ```bash
  curl -fsSL 'https://qwen-code.oss-accelerate.aliyuncs.com/install.sh' | bash
  npm uninstall -g @qwen-code/qwen-code   # remove o 0.x, que ficaria antes no PATH
  ```

  No Windows, no **PowerShell** (x64 e ARM64; depois reabra o terminal):

  ```powershell
  irm https://qwen-code.oss-accelerate.aliyuncs.com/install.ps1 | iex
  ```

  O 1.0 não lê mais `OPENAI_*`: só enxerga providers do `~/.qwen/settings.json`. Por isso o `ai qw` (e o `ai qw key`) grava ali o provider `alibaba-token-plan` (endpoint de `qwen_base_url()`, modelos `qwen4-max-preview`, `qwen3.8-max`, `qwen3.8-flash`, `qwen3.7-plus`, `auto`), preservando o resto do arquivo. Com isso o `qwen` puro — no terminal ou no T3 — também já sai autenticado. A key vai **literal** no arquivo (chmod 600; no Windows, ACL só do dono), porque o 1.0.0-preview não resolve `${VAR}` no `apiKey`. Config: `AI_QWEN_BASE_URL`, `AI_QWEN_MODEL` (default `qwen4-max-preview`). Com o 0.x no PATH o launcher recusa e mostra o comando de instalação.

  **DeepSeek no Qwen Code 1.0:** o provider do Token Plan inclui `deepseek-v4-pro`, `deepseek-v4-pro-0813`, `deepseek-v4.1-flash` e `deepseek-v4.1-flash-1017`, todos testados com resposta real em 2026-11-11 (o id genérico `deepseek-v4-flash` dá 403 no plano). Use `qwen -m alibaba-token-plan/deepseek-v4.1-flash` ou o `/model`. Para atualizar a lista numa máquina: `ai qw sync`.

  **Todos os modelos no T3:** em modo ACP, o Qwen 1.0 (até o `1.0.0-preview.1`) só anuncia e só aceita o `model.name` do `settings.json`. O `-m` e o `--settings` são ignorados. Por isso o provider do T3 roda o Qwen pelo `mcp/qwen-acp-proxy.py`, instalado em `~/.local/share/ai-launcher/mcp/`. O proxy:
  - mostra ao T3 todos os modelos dos `providers` do `settings.json`;
  - roda um `qwen --acp` por modelo. Cada processo usa uma pasta própria em `~/.local/share/ai-launcher/qwen-acp/<modelo>/`, com um `settings.json` (chmod 600) que tem aquele modelo como padrão e é o único da lista. O resto da pasta é link para a `~/.qwen`, então sessões, memória, skills e MCP continuam os mesmos;
  - na troca de modelo, retoma a sessão no processo do modelo novo, com o histórico, e reaplica o modo (ex.: yolo).

  Em 2026-11-12, os 8 modelos responderam pelo proxy com o modelo certo, trocando no meio da mesma conversa. Os modelos embutidos do provider (ex.: `qwen3.8-max`) ficam fora da lista: ao retomar uma sessão, o Qwen sempre volta para eles, então a troca não funcionaria.

  Os providers separados das versões anteriores ("DeepSeek V4 Pro (Qwen Code)" e "DeepSeek V4.1 Flash (Qwen Code)") são desativados pelo `ai qw t3`. As pastas `~/.qwen-deepseek-*` que eles usavam podem ser apagadas.

  **No T3 Code:** `ai qw t3` liga o 1.0 no T3 da máquina. Ele faz três coisas:
  - desativa o agente "Qwen Code" do ACP Registry, que baixa sozinho o npm 0.x para `~/.t3/tools/qwen-code`;
  - deixa um provider local "Qwen Code 1.0" rodando `python3 qwen-acp-proxy.py <qwen> --acp`, com caminhos absolutos. Sem Python, roda o `qwen --acp` direto, só com o modelo padrão;
  - põe o `qwen4-max-preview` no topo.

  O T3 relê o `settings.json` sozinho. Máquina nova, do zero:

  ```bash
  ai qw key    # cola a key do Token Plan
  ai qw t3     # liga no T3
  ```
- **Opção 2 (`ai qw claude`)** — usa o endpoint **Anthropic-compatible** (`/apps/anthropic`), o mesmo mecanismo do GLM. O Coding Plan tem URL fixa; o pay-as-you-go (Model Studio) inclui seu **WorkspaceId** na URL e serve o Max — configure com `ai qw claude-url <url>`.

A key vai só pro `providers.conf` local (chmod 600, slot `dashscope`), nunca pro repo.

> **Cursor Agent** — instale com `curl https://cursor.com/install -fsS | bash`. O instalador
> cria dois symlinks: `~/.local/bin/agent` (primário) e `~/.local/bin/cursor-agent` (legado),
> **sobrescrevendo** um `agent` pré-existente — o Grok Build usa esse mesmo nome. O launcher
> invoca `cursor-agent` justamente para não depender do nome disputado; se você usa o Grok
> por `agent`, restaure com `ln -sf ~/.grok/bin/agent ~/.local/bin/agent` após instalar.

## MiMoCode (Xiaomi MiMo — CLI própria)

O MiMo/MiMoCode é a CLI **própria** da Xiaomi MiMo (binário `mimo`, fork do OpenCode) — **não é o Claude Code com outro modelo**. Tem harness próprio: TUI de sessão, memória persistente, subagentes, compose workflows, dream/distill. Por isso o launcher abre o `mimo` direto (como `opencode`/`muse`), e não como um provider do Claude (`glm`/`deepseek`).

```bash
ai mi                      # TUI do MiMoCode (--dangerously-skip-permissions)
ai mi "corrige este teste" # one-shot: mimo run <yolo> "prompt"
ai mi providers            # login/credenciais (alias: auth; Xiaomi MiMo OAuth)
ai mi models               # lista modelos da Xiaomi
ai mi -m xiaomi/mimo-v2.6-pro               # V2.6 flagship (1M)
ai mi -m xiaomi/mimo-v2.6-pro-ultraspeed    # V2.6 Pro ~10x mais rápido
ai mi -m xiaomi/mimo-v2.6-flash             # V2.6 Flash (MoE 309B/15B)
ai mi -c                   # continua a última sessão
```

**Série V2.6** (lançada 21–22/09/2026) — três modelos, janela 1M (compacta em 944K):

| Modelo | Papel |
|--------|-------|
| `xiaomi/mimo-v2.6-pro` | flagship 1T+ multimodal + execução de agentes |
| `xiaomi/mimo-v2.6-pro-ultraspeed` | mesmo checkpoint do Pro, ~10x mais rápido no decode |
| `xiaomi/mimo-v2.6-flash` | MoE 309B total / 15B ativos, open-weight, rápido e barato |

O catálogo nativo do `mimo` ainda lista V2.5. Para plugar o V2.6 por cima do login Xiaomi, registre no `~/.config/mimocode/mimocode.jsonc`:

```jsonc
{
  "$schema": "https://mimo.xiaomi.com/mimocode/config.json",
  "model": "xiaomi/mimo-v2.6-pro",
  "provider": {
    "xiaomi": {
      "models": {
        "mimo-v2.6-pro": {
          "name": "MiMo-V2.6-Pro",
          "limit": { "context": 1048576, "output": 131072 },
          "reasoning": true, "tool_call": true,
          "modalities": { "input": ["text", "image", "video", "audio"], "output": ["text"] }
        },
        "mimo-v2.6-pro-ultraspeed": {
          "name": "MiMo-V2.6-Pro-UltraSpeed",
          "limit": { "context": 1048576, "output": 131072 },
          "reasoning": true, "tool_call": true,
          "modalities": { "input": ["text", "image", "video", "audio"], "output": ["text"] }
        },
        "mimo-v2.6-flash": {
          "name": "MiMo-V2.6-Flash",
          "limit": { "context": 1048576, "output": 131072 },
          "reasoning": true, "tool_call": true,
          "modalities": { "input": ["text", "image", "video", "audio"], "output": ["text"] }
        }
      }
    }
  }
}
```

Valide com `mimo models xiaomi` — os seis (V2.5 + V2.6) devem listar.

**Análise CLI própria vs Claude:** o MiMo **não roda dentro do Claude**. O interop que existe é opcional: `mimo` consegue importar a auth do Claude Code e há uma skill `claude-code` quando a CLI do Claude está instalada — mas o agente, as tools e a TUI são do MiMoCode.

**One-shot:** `ai mi "prompt"` vira `mimo run --dangerously-skip-permissions "prompt"` (o `run` aceita as flags de yolo). Subcomandos (`providers`/`auth`, `models`, `mcp`, `agent`, `upgrade`, `run`, …) e flags informativas passam **verbatim**.

Instalação: `npm install -g @mimo-ai/cli` (binário `mimo`; se o npm bloquear o postinstall: `npm install -g --allow-scripts=@mimo-ai/cli @mimo-ai/cli`). Docs: [mimo.xiaomi.com/coder](https://mimo.xiaomi.com/coder).

## MiniMax Code (CLI própria da MiniMax)

O MiniMax Code é o agente de terminal **próprio** da MiniMax (binário `mcode`, pacote `@minimax-ai/code`, MIT, open-source desde 09/2026). Assim como o MiMo, **não é o Claude Code com outro modelo**: agente, tools e TUI são dele. Fica no menu **22**, logo abaixo do MiMo Code.

```bash
ai mcode                          # TUI do MiniMax Code
ai mcode "corrige este teste"     # one-shot: mcode exec --permission full "…"
ai mcode -m <provider/model> "…"  # modelo só para esta execução
ai mcode -c                       # continua a última sessão do workspace
ai mcode login --region global    # login na conta MiniMax (Token Plan)
ai mcode provider set-minimax-key # ou use uma API key da MiniMax
ai mcode exec review              # review das mudanças locais
ai mcode update                   # atualiza o mcode
ai mcode menu                     # painel (o mesmo do item 22 do menu)
```

**Painel (menu 22):** abrir a TUI, continuar a última sessão, tarefa única, review das mudanças locais, login, salvar API key, listar providers e atualizar o `mcode` — sem decorar subcomando.

**Permissões:** a TUI não tem flag de yolo — a política se escolhe lá dentro. O `--permission smart|full|off` só existe no `exec`, então as `MCODE_FLAGS` (default `--permission full`) valem apenas pro one-shot. Subcomandos (`init`, `exec`, `acp`, `login`, `logout`, `update`, `provider`, `plugin`) e flags informativas passam **verbatim**.

Instalação (Node 22.19+): `npm install -g @minimax-ai/code@latest --allow-scripts=@minimax-ai/code,better-sqlite3` ou `curl -fsSL https://filecdn.minimax.chat/public/install.sh | bash`. Repositório: [MiniMax-AI/minimax-code](https://github.com/MiniMax-AI/minimax-code).

## Prime Agent (sessão persistente)

`ai prime` (ou `ai pa`) abre o **Prime Agent** — agente de terminal com **sessão
persistente**: o contexto continua rodando em segundo plano e você anexa ou retoma
quando quiser. Não aceita prompt one-shot; login e prompts acontecem **dentro** da TUI.

```bash
ai prime                      # abre a TUI de sessão persistente
ai prime agents               # lista sessões e agentes
ai prime attach <agent>       # anexa numa sessão em andamento
ai prime --resume <path|id>   # retoma uma sessão salva
ai prime status               # estado do serviço/agentes
ai prime doctor --fix         # diagnostica e repara o serviço
ai prime update               # atualiza o Prime Agent
ai prime shutdown             # encerra o serviço
ai prime schedule             # agenda tarefas recorrentes
```

Login e configuração acontecem **dentro** da TUI com `/login` (abre o browser).

Instalação (uma vez por máquina):

```bash
curl -fsSL https://app.primeintellect.ai/prime-agent/install.sh | sh
```

> Subcomandos (`agents`, `attach`, `status`, `doctor`, `update`, `shutdown`,
> `schedule`) e flags informativas (`--resume`, `--version`, `--help`) passam
> **diretos** para o CLI. Sem subcomando, o launcher abre a TUI.

## Devin CLI (Cognition)

`ai dv` (ou `ai devin`) abre o **Devin CLI** — agente da Cognition que roda tanto
no terminal quanto na nuvem. Sem prompt ele abre a TUI; com prompt ele roda em
modo print (one-shot).

```bash
ai dv                          # TUI do Devin, modo dangerous
ai dv "corrige esse teste"     # one-shot (modo print)
ai dv models                   # modelos disponíveis na sua conta
ai dv doctor                   # diagnostica a config local
ai dv auth login               # autentica (ou faça login dentro da TUI)
ai dv update                   # atualiza o binário
ai dv cloud list               # recursos do Devin Cloud
```

Instalação (uma vez por máquina):

```bash
curl -fsSL https://cli.devin.ai/install.sh | bash
```

O binário vai para `~/.local/bin/devin` (versões ficam em
`~/.local/share/devin/cli/_versions/`, com um symlink `current`). O
auto-update nativo é `ai dv update`.

**Flags padrão:** `--permission-mode dangerous --respect-workspace-trust false`

- `--permission-mode dangerous` é o yolo do Devin: o default é `auto`, que só
  auto-aprova ferramentas de leitura — sem isso ele pediria aprovação a cada
  escrita. Os degraus são `auto` → `accept-edits` → `smart` → `dangerous`.
- `--respect-workspace-trust false` existe porque o modo print (`-p`) **não
  consegue** exibir o prompt de confiança do diretório e falha num repo ainda
  não confiado. Como o launcher já é yolo por padrão e entra no seu próprio
  repo, a checagem é pulada. Remova essa flag de `DEVIN_FLAGS` em `ai` se
  quiser o prompt de trust do Devin.

> Subcomandos (`auth`, `mcp`, `models`, `doctor`, `rules`, `skills`, `plugins`,
> `cloud`, `desktop`, `list`, `ls`, `rm`, `ssh`, `forward`, `update`, `version`,
> `migrate`, `sandbox`, `setup`, `uninstall`, `acp`, `help`) e flags informativas
> (`--version`, `--help`) passam **diretos** para o CLI, sem as flags de yolo.

> `--via <provider>` é recusado: o Devin tem login e catálogo de modelos
> próprios (`ai dv auth login`, `ai dv models`).

### Flags antes do prompt

Estas flags são reconhecidas **antes** do prompt e viram flags de verdade —
não texto do prompt:

```bash
ai dv -c "continua de onde paramos"    # retoma a última sessão (-r <id> também)
ai dv --model opus "tarefa pesada"     # troca o modelo
ai dv --permission-mode accept-edits "revisa isso"
ai dv --sandbox "roda os testes"
```

`--model` e `--permission-mode` **substituem** o default do launcher em vez de
somar: o clap do Devin recusa a flag repetida (`cannot be used multiple times`),
então `ai dv --permission-mode auto` roda em `auto` de verdade — o `dangerous`
sai do caminho.

Qualquer flag com `-` que o launcher não conheça **aborta** em vez de virar
prompt, para você não pedir o modo mais seguro e receber o mais perigoso sem
aviso. Se o seu prompt é que começa com `-`, separe com `--`:

```bash
ai dv -- "-c é um parâmetro do meu script?"
```

Tudo que sobra vira o prompt e é enviado como `-p -- "<texto>"`. O `--` é
necessário porque o `-p` do Devin tem valor **opcional** e o clap não consome
como valor um token que começa com hífen — sem ele, um prompt com `-` morre em
`error: unexpected argument`.

## Codex Security (scanner da OpenAI)

Não é um agente interativo como as CLIs acima — é um scanner de vulnerabilidades com
subcomandos próprios, então tem um atalho separado que **repassa argumentos verbatim**:

```bash
ai sec                             # = codex-security scan .  (repo atual)
ai sec login                       # autentica (ChatGPT ou OPENAI_API_KEY)
ai sec scan . --diff origin/main   # escaneia só o diff contra uma base
ai sec scan . --mode deep          # scan profundo
ai sec scans list                  # lista scans salvos
ai sec patch                       # aplica correção de findings
ai sec export --format sarif       # exporta findings (CSV/JSON/SARIF)
```

Instalação: `npm install -g @openai/codex-security` (requer Node 22+ e Python 3.10+).

O runtime do plugin exige **Python 3.10+**, mas o `python3` do macOS costuma ser 3.9. Nos
comandos `scan`/`bulk-scan` o launcher detecta isso e injeta `--python` apontando para o
primeiro interpretador compatível do PATH (`python3.14` → `python3.10`). Se você passar
`--python` explicitamente, o seu vence — nada é duplicado. Outros subcomandos não recebem
a flag, que só existe no scan.

## Codex GPT-5.6 Sol (janela de 1M)

O Codex limita o contexto por padrão (ajustado pela OpenAI para custo/desempenho), mas o `gpt-5.6-sol` documenta janela de 1.050.000 tokens. O `ai sol` ativa 1M **só na sessão lançada**, sem tocar no `~/.codex/config.toml`:

```bash
ai sol                   # Codex com gpt-5.6-sol + contexto de 1M
ai sol "tarefa gigante"  # one-shot com prompt
ai sol --conta trabalho  # troca de conta Codex e já lança
```

Equivale a `codex -m gpt-5.6-sol -c model_context_window=1000000 -c model_auto_compact_token_limit=900000` — a compactação automática do histórico começa em 900k, deixando folga antes do teto. Ajustes por env: `AI_CODEX_SOL_MODEL`, `AI_CODEX_SOL_CONTEXT_WINDOW`, `AI_CODEX_SOL_AUTOCOMPACT_LIMIT`.

O `ai x` (Codex padrão, provider oficial) também já sai com 1M por padrão — mesma receita, sem fixar modelo: `-c model_context_window=1000000 -c model_auto_compact_token_limit=900000`. Override por sessão com `ai x -c model_context_window=...`, ou desligue via `AI_CODEX_CONTEXT_WINDOW="" AI_CODEX_AUTOCOMPACT_LIMIT=""`. Providers alternativos (`ai x --via ...`) não recebem essas flags, pois a janela é específica de cada modelo.

Para tornar 1M o **padrão permanente** do Codex (aí sim editando config), adicione no topo do `~/.codex/config.toml`, antes de qualquer `[seção]`:

```toml
model = "gpt-5.6-sol"
model_context_window = 1000000
model_auto_compact_token_limit = 900000
```

## Contas Claude (multi-conta sem logout)

Troque entre várias contas Claude (pessoal, trabalho, backup) sem o ciclo logout → browser → login.

Onde as credenciais OAuth ficam guardadas depende da plataforma:

| | Cofre | Slot ativo |
|---|---|---|
| **macOS** | Keychain (nunca em texto plano) | item `Claude Code-credentials` no Keychain |
| **Windows** | arquivo em `~/.local/share/ai-launcher/accounts/`, ACL restrita ao dono | `~/.claude/.credentials.json` |

No Windows não existe cofre equivalente utilizável por linha de comando — o `cmdkey` guarda credencial mas não devolve o segredo em claro. A proteção é a ACL, que é a mesma que o próprio Claude Code usa lá: ele grava `~/.claude/.credentials.json` em texto puro (e, de fábrica, legível por outras contas da máquina).

```bash
ai conta add pessoal     # cadastra conta NOVA: login guiado, com rollback automático
ai conta save trabalho   # salva a conta logada atual como "trabalho"
ai conta ls              # lista contas — ● marca a ativa
ai conta status          # uso de cada conta (janela 5h / 7 dias) + horário de reset
ai conta use pessoal     # ativa a conta "pessoal" na hora
ai conta rm backup       # remove um backup salvo
ai c --conta trabalho    # troca de conta e já lança o Claude
ai conta                 # menu interativo (também é a opção 40 do menu principal)
```

**Auto-switch**: com 2+ contas salvas, `ai c` verifica a janela de 5h antes de lançar — se a conta ativa esgotou, troca automaticamente para outra com quota (fail-open: problema de rede nunca bloqueia o launch). Desligar: `AI_CONTA_AUTO_SWITCH=false`. Trocar mais cedo: `AI_CONTA_AUTO_THRESHOLD=95`.

### Contas Codex (mesmos recursos)

O Codex CLI tem o conjunto espelhado, com o prefixo `x`:

```bash
ai xconta add pessoal    # cadastra conta Codex nova (login guiado)
ai xconta ls             # lista contas Codex
ai xconta status         # uso de cada conta (janela 5h / semanal do ChatGPT)
ai xconta use trabalho   # ativa a conta Codex "trabalho"
ai x --conta pessoal     # troca e já lança o Codex
```

A sessão do Codex fica em `~/.codex/auth.json` (modo arquivo — exige `cli_auth_credentials_store = "file"` no `~/.codex/config.toml`). Tokens salvos são **renovados automaticamente** ao consultar o uso, mantendo as sessões vivas. Auto-switch funciona igual ao do Claude.

### Notas técnicas

- **Cache de uso** (`usage-cache.json`, TTL 120s): o endpoint de uso tem rate limit; o launcher reusa leituras recentes para `status` e auto-switch ficarem rápidos e não serem bloqueados. Ajuste: `AI_USAGE_CACHE_TTL=60`.
- **Conta ativa do Claude**: o launcher nunca renova o token OAuth da conta ativa (o Claude Code é o dono e o rotaciona) — apenas os backups inativos são renovados, evitando conflito. Por isso `ai conta add` não usa `logout` (que revogaria o backup recém-salvo).
- **Paridade com o Claude Switcher (Symbioose)**: troca Claude + Codex, estado separado por provider, uso ao vivo, auto-switch por provider, backups no Keychain. O que fica de fora é o ícone persistente na barra de menu (isso é um app nativo; aqui o equivalente é `ai conta status` sob demanda).

Como funciona: o Claude Code guarda a credencial ativa no Keychain (`Claude Code-credentials`) e os metadados em `~/.claude.json`. O launcher fotografa a conta ativa antes de cada troca (refresh tokens rotacionam) e restaura a escolhida no slot ativo, atualizando o `oauthAccount` com escrita atômica e backup `.bak-ai-launcher`.

Avisos:

- Sessões `claude` já abertas continuam na conta anterior até serem reiniciadas.
- Se uma conta ficar semanas sem uso, o refresh token pode expirar no servidor — refaça `/login` nela e `ai conta save` de novo.
- Mecanismo não-oficial (mesma técnica de apps como o Claude Switcher): se a Anthropic mudar o formato do Keychain, ajuste o script.

## Roteamento por linguagem natural (Jev / TypeSafe)

Escolhe a CLI a partir de uma frase, em vez de você lembrar do alias.

```bash
ai ask "refatorar um repo grande sem gastar muito"   # → deepseek, e já lança
ai ask --force "..."        # ignora o threshold de confiança
ai "revisar PR grande"      # frase solta também roteia (só com key configurada)
ai jev key                  # salva a API key do TypeSafe
ai jev status               # key, modelo e confiança mínima
```

Como funciona: o pedido é um `choice` — "qual destas 24 CLIs serve para esta
frase?" — enviado ao [Jev](https://docs.typesafe.ai), o modelo System One da
TypeSafe. Ele não gera texto: devolve a opção escolhida, a distribuição de
probabilidade e um `confidence`.

Três propriedades que valem saber:

- **O pior caso é o comportamento antigo.** Se o Jev não responder, devolver
  `nenhum`, ou vier com confiança abaixo de `AI_JEV_MIN_CONFIDENCE` (default
  `0.55`), o launcher não lança nada e você segue no fluxo de sempre. O
  fallback implícito só existe se houver key configurada — sem key, `ai ocde`
  continua sendo "opção desconhecida".
- **Argumento que começa com `-` nunca vira chamada de rede**, para typo de
  flag não gastar requisição.
- **É barato**: input a $0,042/1M e output grátis. Uma rota manda ~600 tokens
  de estado, ou seja ~$0,000025 por chamada.

Configuração:

| Variável | Default | Para quê |
|---|---|---|
| `TYPESAFE_API_KEY` | — | key (ou use `ai jev key`, que grava em `providers.conf`) |
| `AI_JEV_MIN_CONFIDENCE` | `0.55` | abaixo disso não lança |
| `AI_JEV_MODEL` | `jev-latest` | fixe uma versão se calibrou threshold nela |
| `AI_JEV_HOST` | `https://api.typesafe.ai` | endpoint |

O threshold default é um chute conservador. O certo é calibrar com uso real —
a documentação da TypeSafe é explícita que confidence resume a distribuição da
resposta, não autoriza agir. Use `ai ask --force` para ver a decisão crua e
ajustar `AI_JEV_MIN_CONFIDENCE`.

### Jev como servidor MCP (para usar fora do `ai`)

O `ai ask` vive no launcher — se você abrir o Cursor ou o Gemini direto, ele não
existe lá. O `mcp/jev-server.py` resolve isso: expõe o mesmo roteamento como uma
tool MCP, e aí **qualquer CLI que fale MCP** ganha a capacidade.

```bash
python3 /caminho/para/ai-launcher/mcp/jev-server.py    # o cliente MCP sobe isso
```

Sem dependências (só a stdlib — o repo já exige python3) e com **uma única
tool**, de propósito: cada tool de MCP é carregada no contexto a cada turno.
Uma tool custa ~300 tokens por sessão; oito custariam ~4 mil.

> ⚠️ **Isto adiciona ~300 tokens de contexto por sessão em CADA CLI onde for
> configurado.** Configure só onde você de fato usa a CLI fora do `ai`.

O servidor **lê o criteria de destinos do próprio script `ai`** em runtime
(`AI_LAUNCHER_PATH`, default `~/.local/bin/ai`). Não existe segunda lista para
sair de sincronia: mexeu no `ai`, o MCP acompanha. Se o launcher sumir ou for
antigo demais, ele falha com mensagem explícita em vez de rotear com lista vazia.

### A key NÃO vai no config da CLI

O servidor resolve a key em duas etapas: `TYPESAFE_API_KEY` no ambiente (útil
para testar) e, se não houver, o slot `typesafe` do `providers.conf` do launcher
(`chmod 600`). Grave a sua uma única vez:

```bash
ai jev key
```

Isso importa porque configurar o Jev em cinco CLIs com a key inline criaria
**cinco cópias em texto plano** do mesmo segredo. Já existe um lugar para ela,
com permissão restrita — o mesmo problema que o launcher resolveu para os
outros providers. Sem key nenhuma no config, funciona inclusive quando a CLI é
aberta por uma GUI que não herda o ambiente do shell (Cursor, por exemplo).

Config por CLI — **nada de `env` com a key**:

**Claude Code**

```bash
claude mcp add jev -s user -- python3 /caminho/para/ai-launcher/mcp/jev-server.py
```

**Cursor** — em `~/.cursor/mcp.json`; **Gemini CLI** — em `~/.gemini/settings.json`;
**Qoder** — em `~/.qoder/settings.json`. Os três usam a mesma forma:

```json
{ "mcpServers": { "jev": {
    "command": "python3",
    "args": ["/caminho/para/ai-launcher/mcp/jev-server.py"] } } }
```

**opencode** — em `~/.config/opencode/opencode.json`, com `command` como array:

```json
{ "mcp": { "jev": {
    "type": "local",
    "command": ["python3", "/caminho/para/ai-launcher/mcp/jev-server.py"],
    "enabled": true } } }
```

**Codex** — em `~/.codex/config.toml`:

```toml
[mcp_servers.jev]
command = "python3"
args = ["/caminho/para/ai-launcher/mcp/jev-server.py"]
```

## T3 Code: providers funcionando (`ai t3`)

```bash
ai t3        # saúde de cada provider do T3 nesta máquina
ai t3 fix    # conserta agentes do ACP Registry quebrados usando o CLI local
```

O T3 baixa agentes do ACP Registry por conta própria, e às vezes eles quebram:

- uma versão nova que nunca foi "preparada" (aconteceu com o Devin);
- um pacote npm sem o módulo nativo do Node da máquina (o MiniMax 0.2.7 sem
  `better-sqlite3`).

O `ai t3 fix` resolve isso quando o CLI do agente está instalado na máquina
(Devin, MiniMax, Kimi, CodeBuddy, MiMo). Ele primeiro testa se o CLI
responde ACP (`initialize` + `session/new`, o mesmo teste do T3). Se
responder, aponta a entrada do Registry para o CLI local e mantém o mesmo id,
nome e ícone, então threads e preferências continuam valendo. O que depende de
você, como um login expirado, ele lista com a dica do que fazer. Na primeira
mudança, guarda `settings.json.bak-t3fix`.

Nas máquinas que têm a key do Gemini Decision, o `install.sh` roda
`ai gd setup`, `ai qw sync` e `ai t3 fix` a cada atualização. Então basta
`git pull && ./install.sh`.

## Gemini Decision (`ai gd`) — decisões calibradas para os agentes do T3

O Gemini Decision 1 (`gemini-decision-1`, Google, lançado em 2026-11-11) não é
um agente de código e não gera texto. Ele responde perguntas **fechadas** com
probabilidade calibrada em cerca de 200 ms: sim/não (`noul`), uma opção de uma
lista (`choice`) ou uma nota numa rubrica (`score`). A entrada pode ser texto,
imagem, PDF, áudio ou vídeo, com até 1000 perguntas por chamada. O preço é
US$ 0,10 por 1M tokens de entrada, e a saída não é cobrada.

Ele chega aos agentes como o servidor MCP `gemini_decision`
(`mcp/gemini-decision-server.py`, só stdlib), com quatro tools:

| Tool | Para quê |
|------|----------|
| `route` | Escolhe provedor, modelo e esforço para delegar uma tarefa, lendo o catálogo real do T3 da máquina (`~/.t3/caches`). Classifica a complexidade e usa o tier certo: leves (GLM Flash, Haiku, Luna, Gemini Flash) para o simples, intermediários (Sonnet) para o cotidiano e os de topo só para o complexo. Faz rodízio entre provedores, para nenhuma LLM ficar parada. Deixa de fora as variantes Fast e Highspeed, os modelos sem censura e os provedores desligados ou com erro. Os modelos que nenhuma regra reconhece são classificados pelo próprio Gemini Decision, com cache. |
| `ui_check` | Confere screenshots contra critérios de aceite. Já vem com checagens de texto cortado, imagem quebrada, erro visível, overflow e tela vazia. Com `reference` (mock aprovado), também mede a fidelidade ao design. |
| `rank` | Ordena candidatos pelo quanto atendem a um requisito: componentes do BoardUI, do shadcnuikit ou do projeto antes de criar do zero, arquivos a ler, abordagens. |
| `decide` | Perguntas livres sobre um log, um diff, o PDF de uma spec ou o vídeo de um fluxo. |

```bash
ai gd key      # 1x por máquina: key de https://aistudio.google.com/api-keys
ai gd setup    # registra nas CLIs desta máquina (é o que o T3 roda)
ai gd test     # chamada real: latência e tokens
ai gd          # status: key, CLIs com o MCP, instruções, uso de hoje
ai gd remove   # desfaz o setup (a key fica)
ai gd ui home-1440.png home-375.png -c "O CTA principal aparece sem rolar" --ref mock.png
ai gd ask "O vídeo mostra o checkout concluindo sem erro?" fluxo.webm
ai gd call route '{"task":"renomear userName em src/","units":3}'
```

`ai gd setup` registra o servidor em todas as CLIs instaladas que o T3 roda:

- Claude Code, inclusive os perfis `~/.claude_*` e o `homePath` dos providers
  `claudeAgent` do T3. O registro passa por `claude mcp add-json`.
- Codex, inclusive `~/.codex-*` e o `homePath` dos providers `codex` do T3.
- Gemini CLI, Antigravity, Qwen Code, Kimi, Cursor, MiniMax Code, Devin,
  CodeBuddy, Muse e opencode.
- Os arquivos que providers do T3 recebem por `--mcp-config` (o Qwen ACP do
  t1, por exemplo).

Ele também põe, nas regras globais que já existirem (`CLAUDE.md`, `AGENTS.md`,
`GEMINI.md`…), um bloco que manda os agentes usarem as tools **em toda
missão**: `ui_check` antes de entregar UI, `rank` antes de criar componente,
`decide` em erro ou log, e a exigência de `ui_check` ao delegar UI.

O setup pode rodar de novo à vontade, porque não duplica nada. Ele não cria
config para CLI que não está instalada. Na primeira edição de cada arquivo,
guarda o original em `<arquivo>.bak-gd`. O `config.toml` do Codex é validado
antes de ser gravado. `ai gd remove` desfaz tudo e mantém a key.

Alguns agentes ACP não têm config global de MCP: o GLM ACP agent, o MiMo e o
harness do DeepSeek. Eles só recebem os MCPs que o próprio T3 envia na sessão.
Para esses, cadastre o servidor uma vez nas conexões MCP da interface do T3,
com o comando `python3` e o argumento
`~/.local/share/ai-launcher/mcp/gemini-decision-server.py`.

Garantias (travadas em `tests/gemini-decision.test.sh`):

- **A key fica só no `providers.conf`**, no slot `gemini-decision` com chmod
  600. O servidor lê de lá, e nenhum config de CLI recebe a key.
- **Texto com cara de credencial é recusado antes da rede.** Isso cobre
  `AIza…`, `sk-…`, `ghp_…`, JWT, chave privada e similares.
- **Só mídia sai como arquivo, e só de pastas permitidas.** O arquivo precisa
  ser imagem, PDF, áudio ou vídeo, e o servidor confere o conteúdo, não só a
  extensão. Ele também precisa estar no projeto, numa pasta temporária, no
  Desktop ou em Downloads; symlinks são resolvidos antes dessa checagem.
  `GEMINI_DECISION_ALLOWED_DIRS` substitui essa lista.
- **O registro de uso guarda só números:** data, tool, tokens, ms e número de
  perguntas. Fica em `~/.local/share/ai-launcher/gemini-decision-usage.jsonl`,
  sem conteúdo.

> Na camada gratuita da API, o Google pode usar o conteúdo enviado para
> melhorar produtos. Mande screenshots com dados de teste. Para dados reais de
> cliente, use uma key com faturamento ativo.

## Agente de browser com Jev (`ai jb`)

O `ai ask` usa o Jev para **escolher** uma CLI. Este usa o Jev para **decidir
cada passo dentro de um navegador**: qual elemento clicar, qual operação, qual
valor, e done/blocked/erro/irreversível — tudo numa requisição só. Quem clica é
o Playwright; o Jev decide o que clicar.

```bash
ai jb              # sobe o Chrome isolado e abre o inspetor em http://127.0.0.1:8766
```

É a integração do [browser-use/jev-ultrafast](https://github.com/browser-use/jev-ultrafast)
(MIT, projeto de terceiros). **O launcher não instala nada** — ele só orquestra
o que já está no disco e, se não estiver, imprime as instruções de instalação.

### Por que um Chrome separado

O `ai jb` sobe um Chrome **com perfil descartável** em vez de usar o seu
navegador do dia a dia. Isso é deliberado: habilitar depuração remota no seu
Chrome normal expõe todas as sessões logadas — email, GitHub, banco — a
qualquer processo que alcance aquela porta. Um perfil novo não tem login
nenhum, então o agente não tem o que vazar.

#### A cadeia de confiança do CDP (e três erros que ela corrige)

A primeira versão **autenticava o browser pela resposta dele**: perguntava na
porta "você é o Chrome?" e acreditava na string. Qualquer processo local
escreve `Browser: Chrome` — passava. O conserto não é validar melhor a
resposta, é **não perguntar para quem não se conhece**. A confiança vem de
fatos que o atacante não fabrica:

1. **Nós lançamos o processo, com `--remote-debugging-port=0`** (o Chrome
   sorteia a porta), e ele diz na **própria stderr** qual URL está servindo.
   Não há como injetar no stderr de um filho que você mesmo criou.
2. **Quem escuta aquela porta tem que ser um processo com o NOSSO
   `--user-data-dir` no argv, do usuário atual.** Identidade verificada no
   processo, não em texto que ele devolve.
3. **O perfil fica sob `$HOME`, não em `/tmp`.** `/tmp` é compartilhado e
   previsível: outro usuário local podia plantar um symlink e o Chrome
   escreveria o perfil inteiro no alvo do link. É recusado se for symlink ou
   se não pertencer a você. (Essa era exatamente a classe de bug que o cache
   de versões deste launcher já tinha tido.)

Sem o item 2, um processo que chegasse primeiro devolvia a URL dele e o agente
passava a dirigir um browser de terceiro — lendo conteúdo de página forjado.

| Variável | Default | Para quê |
|---|---|---|
| `AI_JEV_BROWSER_DIR` | `~/dev/jev-ultrafast` | onde o projeto está clonado |
| `AI_JEV_BROWSER_PROFILE` | `~/.cache/jev-chrome-profile` | perfil descartável |

### Limitações (do próprio projeto, é MVP)

Shadow roots, iframes, canvas, uploads, abas em pop-up e scroll aninhado ficam
de fora. Escolher `DONE` **não verifica** o resultado — precisa de conferência
independente. E numa página lenta (Wikipedia, por exemplo) a recuperação de
`StalePage` pode estourar em vez de retentar.

## Features

- Menu interativo com versão e status de instalação
- Não exige `*_API_KEY`; o launcher delega autenticação para cada CLI
- Histórico de uso
- Passagem de prompt direto via linha de comando
- Flags configuráveis no topo do script
- Contas Claude múltiplas com troca sem logout (Keychain, macOS)
- Providers alternativos (GLM/Z.ai, Muse Spark, Sakana Fugu, OpenRouter, DeepSeek, Step Plan/StepFun, LongCat/Meituan, Inception Mercury, Tencent Hy4, Ollama, LM Studio, LiteLLM)
- Roteamento por linguagem natural via Jev/TypeSafe (`ai ask`)
- Picker de repos conhecidos quando lançado fora de um repo git
- Funciona em Linux e no macOS padrão

## Pré-requisitos

Instale as CLIs que quiser usar:

```bash
npm install -g @anthropic-ai/claude-code   # Claude
npm install -g @openai/codex               # Codex
npm install -g @google/gemini-cli           # Gemini
curl -fsSL https://code.kimi.com/kimi-code/install.sh | bash  # Kimi Code
curl -fsSL https://antigravity.google/cli/install.sh | bash  # Antigravity
curl -fsSL https://app.primeintellect.ai/prime-agent/install.sh | sh  # Prime Agent
curl -fsSL https://cli.devin.ai/install.sh | bash                     # Devin CLI
```

No Windows os comandos são outros — nenhum `brew`, e os instaladores `curl | bash` resolvem binário de Linux. Rode no **PowerShell**:

```powershell
irm https://antigravity.google/cli/install.ps1 | iex            # Antigravity
irm https://static.devin.ai/cli/setup.ps1 | iex                 # Devin CLI
irm 'https://cursor.com/install?win32=true' | iex               # Cursor Agent
irm https://dev.meta.ai/install.ps1 | iex                       # Muse Code (nativo)
irm https://qwen-code.oss-accelerate.aliyuncs.com/install.ps1 | iex  # Qwen Code 1.0
winget install Ollama.Ollama                                    # Ollama
```

E no npm (igual nas três plataformas):

```bash
npm install -g @moonshot-ai/kimi-code        # Kimi Code
npm install -g @xai-official/grok            # Grok
npm install -g @qoder-ai/qodercli            # Qoder
npm install -g @vegamo/deepcode-cli          # Deep Code
npm install -g @oh-my-pi/pi-coding-agent     # omp (oh-my-pi)
npm install -g opencode-ai                   # opencode
npm install -g @mimo-ai/cli                  # MiMoCode (binário `mimo`)
npm install -g @minimax-ai/code              # MiniMax Code (binário `mcode`)
```

Não precisa decorar: quando uma CLI falta, o launcher imprime o comando certo **para a plataforma em que você está** (`cli_install_hint`).

Duas CLIs não têm build nativo Windows:

- **Prime Agent** — o release não publica binário Windows, mas o `.tgz` do mesmo release é Node puro: `npm install -g <tarball do release>` (veja [releases](https://github.com/PrimeIntellect-ai/prime-agent/releases)).

Muse Code tinha essa limitação até 09/2026 e agora é nativo (x64 e ARM64, sem admin) — está no bloco PowerShell acima.

Depois, autentique cada ferramenta usando o fluxo nativo dela (`claude`, `codex` e `gemini`). O launcher não valida nem exige variáveis como `ANTHROPIC_API_KEY`, `OPENAI_API_KEY` ou `GEMINI_API_KEY`.

## Sakana Fugu no Codex

O launcher instala o perfil Fugu do Codex e usa a API compatível com Responses da Sakana.

Modelos suportados:

| Model ID | Reasoning | Descrição |
|---|---|---|
| `fugu-ultra-v2.0` | `high`, `xhigh`, `max` | Modelo padrão do launcher. `ai fugu` e `ai fugu-ultra` usam esta versão. |
| `fugu-max-v1.0` | `high`, `xhigh`, `max` | Opção de melhor custo-benefício, disponível como `ai fugu-max`. |
| `fugu-ultra-v1.0` | `high`, `xhigh` | Fugu Ultra V1.0, também conhecido como `fugu-ultra-20260615`. |
| `fugu-ultra-v1.1` | `high`, `xhigh`, `max` | Fugu Ultra V1.1 mantido para compatibilidade. |

```bash
ai p add sakana                 # salva a SAKANA_API_KEY e instala o perfil
ai fugu                         # abre Codex com Fugu Ultra V2.0
ai claude-fugu                  # abre Claude Code via Sakana
ai fugu -c model_reasoning_effort=xhigh  # usa raciocínio profundo no Ultra V2.0
ai fugu-ultra "tarefa pesada"   # alias -> fugu-ultra-v2.0
ai fugu-ultra -c model_reasoning_effort=max "tarefa máxima"
ai fugu-max "tarefa econômica"  # abre Fugu Max V1.0
ai fugu-ultra-v2.0 "pesada"     # abre Fugu Ultra V2.0 explicitamente
ai fugu-ultra-v1.0 "compat"     # abre Fugu Ultra V1.0
ai fugu-ultra-v1.1 "pesada"     # abre Fugu Ultra V1.1
ai fugu-ultra-20260615 "compat" # alias histórico -> fugu-ultra-v1.0
ai x --via sakana               # equivalente via Codex
ai x --via fugu-ultra           # alias -> Fugu Ultra V2.0
ai x --via fugu-max             # Codex via Fugu Max V1.0
ai x --via fugu-ultra-v1.0      # Codex via Fugu Ultra V1.0
codex-fugu                      # wrapper direto criado em ~/.local/bin
```

Arquivos criados pelo setup:

- `${CODEX_HOME:-~/.codex}/fugu.json`
- `${CODEX_HOME:-~/.codex}/fugu.config.toml`
- `${HOME}/.local/bin/codex-fugu`
- bloco `[model_providers.sakana]` em `${CODEX_HOME:-~/.codex}/config.toml`

## Rota de provider presa em config global

Dois arquivos **fora** do launcher conseguem prender toda sessão num provider,
e vencem qualquer coisa que o menu escolha:

| Arquivo | O que sequestra |
|---|---|
| `~/.claude/settings.json` | bloco `env` — o Claude Code o aplica por conta própria, **depois** de herdar o ambiente do processo pai |
| `${CODEX_HOME:-~/.codex}/config.toml` | `model` e `model_provider` no topo do arquivo, que são o default global |

O sintoma é silencioso e não parece um bug de rota: o item "Claude Code" do menu
abre outro provider, o "Codex" abre outro provider, e como o pin é global ele
pega junto os itens que roteiam por env (GLM, Muse, DeepSeek). A CLI certa sobe,
falando com o endpoint errado — sem nenhum aviso.

Quem roteia provider aqui é o launcher, a cada lançamento. Então essas chaves não
podem morar em config global: ao abrir Claude ou Codex pelo caminho oficial, elas
são removidas. O que não é rota de provider fica intacto — `permissions`, `model`,
`hooks`, `IS_SANDBOX`, os `mcp_servers` do Codex e o resto do `config.toml`. A
primeira remoção deixa `~/.claude/settings.json.ai-launcher.bak` (modo 600, porque
carrega token).

Só mexe no que é do launcher: um `model_provider` de terceiros no `config.toml`
não é tocado. Para desligar a limpeza do `settings.json`, use
`AI_KEEP_CLAUDE_SETTINGS_ENV=1` — mas aí o pin volta a vencer o menu.

## Windows: o que é diferente

O launcher nasceu para macOS/Linux. No Git Bash, quatro suposições POSIX falham
— e falhavam **em silêncio**, que é o pior modo: o comando retorna 0 e o efeito
não acontece. A camada de plataforma (`ai_os`, `secure_file`, `ai_python`,
`win_bin_path`, `secret_*`) existe para isso.

**Permissão de arquivo.** `chmod 600` no NTFS é decorativo: o Git Bash aceita,
devolve 0, e o `stat` continua 644 com a ACL herdada valendo. Numa máquina real
isso deixava o `providers.conf` — o arquivo com todas as API keys — acessível a
grupos que herdavam a pasta. `secure_file()` fecha a ACL com
`icacls /inheritance:r` além do `chmod`.

**Python.** `command -v python3` é verdadeiro mesmo sem Python instalado: o App
Execution Alias da Microsoft Store fica no `PATH` e só falha ao executar (exit
49). Os guards por presença aprovavam e o erro estourava depois, dentro do
heredoc. `ai_python()` testa execução e aceita `python`/`py`, que é como o
Python real costuma se chamar no Windows.

**Detecção de CLI.** `command -v` só resolve executável POSIX e `.exe`. CLI cujo
instalador cria apenas wrapper `.cmd`/`.ps1` — `cursor-agent` é o caso — ficava
marcada como ausente no menu mesmo instalada e funcionando. As instaladas por
npm escapavam por acidente, porque o npm cria os três nomes.

A coluna de versão não acompanha: ler a versão de um `.cmd` exigiria
`cmd.exe`/`powershell.exe`, e programa de console do Windows escreve direto no
handle do console, fora do alcance da redireção que o preload paralelo usa —
isso embaralha o menu inteiro. A CLI aparece instalada, só sem número de versão.
É uma troca deliberada; não "conserte" chamando `cmd.exe` ali.

**Cofre de credenciais.** Ver [Contas Claude](#contas-claude-multi-conta-sem-logout).

### Rodando os testes

```bash
bash tests/platform-windows.test.sh
bash tests/secret-store.test.sh
```

`tests/helpers/platform.sh` extrai a camada do próprio `ai` em vez de duplicá-la
— o launcher é distribuído como arquivo único e não pode sourcear um `lib/`. Use
`assert_secret_file` em vez de comparar `stat`: no NTFS o modo POSIX não diz nada
sobre quem consegue ler o arquivo.

## Personalização

Rode `ai --config` ou edite `~/.local/bin/ai` — as flags ficam no topo do arquivo.

## Licença

MIT
