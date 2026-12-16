#!/usr/bin/env bash

# ai vn: Venice no chat (OpenAI-compatible) e no Codex (Responses API).
# Trava o provider por -c, a key fora do argv, o filtro do catálogo e o body
# do chat compartilhado com a Abliteration.

set -euo pipefail

ROOT=$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)
TMP_DIR=$(mktemp -d)
MOCK_PID=""
trap '[[ -n "$MOCK_PID" ]] && kill "$MOCK_PID" 2>/dev/null; rm -rf "$TMP_DIR"' EXIT
unset AI_VN_MODEL AI_VN_HOST AI_VN_EFFORT VENICE_API_KEY AI_AB_MODEL AI_AB_THINKING ABLITERATION_API_KEY

export HOME="${TMP_DIR}/home" CAPTURE="${TMP_DIR}/codex"
FAKE_BIN="${TMP_DIR}/bin"
CONF="${HOME}/.local/share/ai-launcher/providers.conf"
mkdir -p "$FAKE_BIN" "$(dirname "$CONF")"
cat > "${FAKE_BIN}/codex" <<'CODEX'
#!/usr/bin/env bash
printf 'KEY=%s\nARGS=%s\n' "${VENICE_API_KEY:-}" "$*" > "$CAPTURE"
CODEX
chmod +x "${FAKE_BIN}/codex"
export PATH="${FAKE_BIN}:$PATH"

fail() { echo "FAIL: $*" >&2; exit 1; }
ok()   { echo "  ok: $*"; }
has()  { grep -qF -- "$1" "$2" || fail "faltou '$1' em: $(cat "$2")"; }
cd "$ROOT"

echo "── 1. sem key: erro claro, Codex não abre"
./ai vn codex </dev/null >/dev/null 2>&1 && fail "abriu sem key"
[[ ! -e "$CAPTURE" ]] || fail "codex foi chamado sem key"
ok "sem key"

echo "── 2. Codex: provider na sessão, key só no env"
./ai vn key chave-teste >/dev/null
has "venice=chave-teste" "$CONF"
./ai vn codex "oi mundo" </dev/null >/dev/null
has "KEY=chave-teste" "$CAPTURE"
has "-m obliteratus-kimi-k3-1-pro" "$CAPTURE"
has "model_provider=venice" "$CAPTURE"
has "model_providers.venice.base_url=https://api.venice.ai/api/v1" "$CAPTURE"
has "model_providers.venice.wire_api=responses" "$CAPTURE"
has "model_context_window=1000000" "$CAPTURE"
has "oi mundo" "$CAPTURE"
grep '^ARGS=' "$CAPTURE" | grep -q chave-teste && fail "key vazou no argv"
./ai venice codex -m venice-uncensored </dev/null >/dev/null
has "model_context_window=128000" "$CAPTURE"
ok "codex"

echo "── 3. chat e catálogo contra um servidor falso"
cat > "${TMP_DIR}/mock.py" <<'PY'
import http.server, json, sys
class H(http.server.BaseHTTPRequestHandler):
    def log_message(self, *a): pass
    def out(self, b):
        self.send_response(200); self.end_headers(); self.wfile.write(b)
    def do_GET(self):
        ids = ["kimi-k3", "e2ee-x-uncensored", "velho-uncensored", "novo-abliterated"]
        self.out(json.dumps({"data": [{"id": i, "created": n, "context_length": 1000000,
            "model_spec": {"name": i, "pricing": {"input": {"usd": 1}, "output": {"usd": 5}}}}
            for n, i in enumerate(ids)]}).encode())
    def do_POST(self):
        body = self.rfile.read(int(self.headers["Content-Length"])).decode()
        open(sys.argv[1] + "/body", "w").write(body)
        self.out(b'data: {"choices":[{"delta":{"content":"resposta-ok"}}]}\n\ndata: [DONE]\n\n')
s = http.server.HTTPServer(("127.0.0.1", 0), H)
open(sys.argv[1] + "/port", "w").write(str(s.server_port)); s.serve_forever()
PY
# No Windows o python3 do PATH pode ser só o atalho da Microsoft Store.
PYBIN=python3; "$PYBIN" -c '' 2>/dev/null || PYBIN=python
"$PYBIN" "${TMP_DIR}/mock.py" "$TMP_DIR" & MOCK_PID=$!
for _ in $(seq 50); do [[ -s "${TMP_DIR}/port" ]] && break; sleep 0.1; done
URL="http://127.0.0.1:$(cat "${TMP_DIR}/port")"

AI_VN_HOST="$URL" ./ai vn ls > "${TMP_DIR}/ls" </dev/null
[[ "$(awk '{print $1}' "${TMP_DIR}/ls" | xargs)" == "novo-abliterated velho-uncensored" ]] ||
    fail "catálogo errado: $(cat "${TMP_DIR}/ls")"
AI_VN_HOST="$URL" ./ai vn "oi" > "${TMP_DIR}/chat" </dev/null
has "resposta-ok" "${TMP_DIR}/chat"
has '"model": "obliteratus-kimi-k3-1-pro"' "${TMP_DIR}/body"
grep -q max_tokens "${TMP_DIR}/body" && fail "max_tokens cortaria o raciocínio na Venice"
ABLITERATION_API_KEY=ak_x AI_AB_HOST="$URL" ./ai ab "oi" > "${TMP_DIR}/chat" </dev/null
has '"model": "abliterated-model-large-v2"' "${TMP_DIR}/body"
has '"max_tokens": 8192, "thinking": false' "${TMP_DIR}/body"
ok "ls, vn e ab"

echo "PASS: venice-dispatch"
