# Laboratório de Força Bruta com Medusa e Kali Linux

Este repositório documenta um laboratório prático de segurança ofensiva, construído inteiramente em ambiente controlado e isolado (rede host-only, sem acesso à internet ou a qualquer sistema de terceiros), com o objetivo de estudar e demonstrar ataques de força bruta a serviços de rede comuns.

O laboratório usa **Kali Linux** como máquina atacante e a ferramenta **Medusa** para simular ataques de adivinhação de credenciais contra três alvos intencionalmente vulneráveis: um serviço **FTP** e um **SMB** rodando no **Metasploitable2**, e um formulário de login web no **DVWA** (Damn Vulnerable Web Application).

Cada cenário foi executado, documentado e analisado, incluindo os comandos utilizados, as wordlists empregadas, as evidências de acesso obtidas e as recomendações de mitigação correspondentes. O projeto foi desenvolvido como desafio prático de conclusão de um curso de cibersegurança da [DIO](https://www.dio.me/).

## Estrutura do repositório

```
├── docs/
│   ├── 01-configuracao-ambiente.md        # Montagem das VMs e da rede host-only
│   ├── 02-ataque-ftp.md                   # Força bruta em FTP (Metasploitable2)
│   ├── 03-ataque-dvwa-web.md              # Automação de login no DVWA
│   ├── 04-ataque-smb-password-spraying.md # Enumeração e password spraying em SMB
│   ├── 05-mitigacoes-e-boas-praticas.md   # Recomendações de defesa
│   └── 06-reflexoes-finais.md             # Aprendizados e próximos passos
├── wordlists/
│   ├── usuarios.txt
│   └── senhas.txt
├── scripts/
│   ├── enum_smb_usuarios.sh
│   ├── ataque_ftp_medusa.sh
│   ├── ataque_dvwa_medusa.sh
│   └── ataque_smb_spray_medusa.sh
└── images/
    └── (capturas de tela das execuções)
```

## Aviso importante

Todo o conteúdo deste repositório foi produzido **exclusivamente em ambiente de laboratório isolado**, utilizando máquinas virtuais criadas para fins educacionais (Metasploitable2 e DVWA), sem qualquer interação com sistemas, redes ou serviços de terceiros. O material tem fins estritamente didáticos, servindo para o estudo de técnicas ofensivas e, principalmente, das medidas de defesa correspondentes.

## Tecnologias e ferramentas

- Kali Linux
- Medusa
- Metasploitable2
- DVWA (Damn Vulnerable Web Application)
- Nmap
- VirtualBox (rede interna / host-only)
