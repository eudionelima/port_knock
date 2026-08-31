
---

## 6. port_knock.sh

```bash
#!/bin/bash
# Desenvolvido por: Dione Lima
# GitHub: github.com/eudionelima

if [ $# -ne 1 ]; then
    echo "[!] Uso: $0 <host>"
    exit 1
fi

host="$1"
portas=(13 37 30000 3000)

echo "[*] Port knocking em $host"
echo "[*] Sequência: ${portas[*]}"
echo ""

for porta in "${portas[@]}"; do
    echo "[+] Porta $porta..."
    if command -v hping3 >/dev/null 2>&1; then
        hping3 -S -c 1 "$host" -p "$porta" 2>/dev/null
    else
        echo "[!] hping3 não instalado"
        exit 1
    fi
    sleep 0.5
done

echo ""
echo "[*] Concluído"
