# Configuração do Ambiente de Laboratório

Antes de qualquer teste, o primeiro passo (e talvez o mais importante) foi montar um ambiente totalmente isolado. Um laboratório de força bruta não tem nenhuma utilidade didática se as máquinas puderem "vazar" tráfego para fora da rede local ou se o alvo não for uma máquina criada propositalmente para ser vulnerável.

## Máquinas virtuais utilizadas

| Máquina | Papel | Observações |
|---|---|---|
| Kali Linux | Atacante | Já vem com Medusa, Nmap e demais ferramentas de pentest instaladas |
| Metasploitable2 | Alvo (FTP e SMB) | Distribuição Linux propositalmente vulnerável, mantida pelo projeto Metasploit |
| DVWA (rodando sobre o próprio Metasploitable2 ou em VM separada com Apache/PHP/MySQL) | Alvo (formulário web) | Aplicação web propositalmente vulnerável, com nível de segurança ajustável |

## Por que rede host-only (interna)?

No VirtualBox, uma rede **host-only** (ou "rede interna", dependendo da configuração escolhida) garante que:

- As VMs conversam entre si e, opcionalmente, com o host, mas **não têm saída para a internet**;
- Não existe risco de um comando de força bruta ser disparado, por engano, contra um IP público;
- O laboratório fica reprodutível e seguro para repetir quantas vezes for necessário.

### Passos realizados

1. Criação de uma rede interna no VirtualBox (`Gerenciador de Redes Host-only` ou, alternativamente, uma `Rede Interna` chamada, por exemplo, `labnet`).
2. Configuração da placa de rede de cada VM (Kali e Metasploitable2) para usar essa rede interna como adaptador 1.
3. Definição de IPs estáticos (ou verificação via DHCP interno) para cada máquina, por exemplo:
   - Kali Linux: `192.168.56.10`
   - Metasploitable2: `192.168.56.20`
4. Teste de conectividade entre as máquinas:

```bash
# A partir do Kali
ping -c 4 192.168.56.20
```

5. Varredura inicial com Nmap para confirmar quais serviços o alvo expõe:

```bash
nmap -sV -p- 192.168.56.20
```

Essa varredura já antecipa grande parte do planejamento do ataque: ela revela que o Metasploitable2 expõe, entre outros, FTP (porta 21), SMB (portas 139/445) e um servidor web (porta 80), onde o DVWA pode ser acessado.

**Reflexão:** rodar o Nmap antes de qualquer tentativa de força bruta reforça uma lição central de segurança ofensiva: reconhecimento vem antes de ataque. Atacar um serviço sem saber se ele está realmente ativo, qual versão roda e quais credenciais podem fazer sentido é, na prática, desperdiçar tempo e gerar ruído desnecessário (em um ambiente real, esse ruído vira alerta em um SIEM).

## Subindo o DVWA

Caso o DVWA não esteja incluso na imagem do Metasploitable2 usada, ele pode ser subido via Docker, diretamente no Kali ou em uma terceira VM da mesma rede interna:

```bash
docker run --rm -it -p 80:80 vulnerables/web-dvwa
```

Após o primeiro acesso (`http://192.168.56.20/setup.php`), é necessário clicar em **Create / Reset Database** e, no login padrão (`admin` / `password`), ajustar o nível de segurança em **DVWA Security** para `low`, que é o nível usado nos testes deste repositório (níveis mais altos adicionam tokens CSRF e captchas, que exigiriam adaptações no script de automação).

## Checklist do ambiente antes de iniciar os testes

- [x] VMs na mesma rede host-only/interna
- [x] Sem rota para a internet a partir da rede de laboratório
- [x] IPs dos alvos confirmados via `ping` e `nmap`
- [x] Serviços-alvo (FTP, SMB, DVWA) ativos e acessíveis
- [x] Nível de segurança do DVWA definido como `low`
