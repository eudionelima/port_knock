# port_knock.sh

Script em Shell para realizar *port knocking* em uma sequência pré-definida de portas.

## Sobre

O `port_knock.sh` envia pacotes em sequência para um conjunto específico de portas de um host, técnica conhecida como *port knocking*, utilizada para "destravar" acesso a um serviço que normalmente permanece oculto/fechado até que a sequência correta seja recebida.

## Uso

```bash
chmod +x port_knock.sh
./port_knock.sh <host>
```

**Exemplo:**

```bash
./port_knock.sh 192.168.0.1
```

## Sequência de Portas

```
13 → 37 → 30000 → 3000
```

O script envia os "toques" nessa ordem específica para o host alvo.

## Requisitos

- Shell compatível (bash)
- [`hping3`](https://github.com/antirez/hping) instalado

```bash
sudo apt install hping3
```

## Aviso

Esta ferramenta deve ser utilizada **apenas em ambientes e sistemas para os quais você possui autorização explícita** para realizar testes. O uso não autorizado contra sistemas de terceiros pode violar leis locais e internacionais.

## 📄 Licença

MIT
