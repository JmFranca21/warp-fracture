"""Lista os avisos do analisador de GDScript (os que o editor mostra na aba Depurador > Erros ao rodar o
jogo) para todos os scripts de scripts/, pelo servidor de linguagem do próprio Godot.
uso: godot --headless --editor --path . --lsp-port 6011 &   (espere ~30 s)
     python tools/diagnostico_gdscript.py . 6011
"""
import json, socket, sys, time, os, pathlib
root = sys.argv[1]; port = int(sys.argv[2])
s = socket.create_connection(("127.0.0.1", port))
s.settimeout(0.5)
buf = b""
def send(obj):
    data = json.dumps(obj).encode()
    s.sendall(b"Content-Length: %d\r\n\r\n" % len(data) + data)
def read_all(timeout):
    global buf
    msgs = []; end = time.time() + timeout
    while time.time() < end:
        try:
            chunk = s.recv(65536)
            if not chunk: break
            buf += chunk
        except socket.timeout:
            pass
        while b"\r\n\r\n" in buf:
            head, rest = buf.split(b"\r\n\r\n", 1)
            n = int([l for l in head.decode().split("\r\n") if l.lower().startswith("content-length")][0].split(":")[1])
            if len(rest) < n: break
            msgs.append(json.loads(rest[:n])); buf = rest[n:]
    return msgs
uri = pathlib.Path(root).as_uri()
send({"jsonrpc": "2.0", "id": 1, "method": "initialize", "params": {"processId": os.getpid(), "rootUri": uri, "capabilities": {}}})
read_all(3)
send({"jsonrpc": "2.0", "method": "initialized", "params": {}})
diags = {}
files = sorted(pathlib.Path(root, "scripts").rglob("*.gd"))
for f in files:
    send({"jsonrpc": "2.0", "method": "textDocument/didOpen", "params": {"textDocument": {"uri": f.as_uri(), "languageId": "gdscript", "version": 1, "text": f.read_text()}}})
    for m in read_all(0.6):
        if m.get("method") == "textDocument/publishDiagnostics":
            diags[m["params"]["uri"]] = m["params"]["diagnostics"]
for m in read_all(3):
    if m.get("method") == "textDocument/publishDiagnostics":
        diags[m["params"]["uri"]] = m["params"]["diagnostics"]
n = 0
for u, ds in sorted(diags.items()):
    for d in ds:
        n += 1
        print("%s:%d  [%s] %s" % (u.split("/scripts/")[-1], d["range"]["start"]["line"] + 1, d.get("code", d.get("severity")), d["message"]))
print("TOTAL", n, "em", len(files), "scripts")
