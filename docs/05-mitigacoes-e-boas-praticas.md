# Recomendações de Mitigação

Com os três cenários executados (FTP, formulário web e SMB), este documento reúne as medidas de defesa que, na prática, teriam tornado cada um desses ataques significativamente mais difícil — ou inviável dentro de um tempo razoável.

## Mitigações gerais (válidas para qualquer serviço autenticado)

- **Política de senhas forte**: tamanho mínimo, complexidade e proibição de senhas óbvias (igual ao usuário, sequências, "password123" etc.). No laboratório, a senha `msfadmin` para o usuário `msfadmin` é exatamente o tipo de padrão que uma política mínima de senha já bloquearia.
- **Autenticação multifator (MFA)**: mesmo que uma senha seja descoberta por força bruta, um segundo fator inviabiliza o acesso.
- **Bloqueio progressivo de conta (account lockout)**: bloquear ou atrasar (`exponential backoff`) tentativas após um número pequeno de falhas, por conta.
- **Rate limiting por origem (IP/ASN)**: limitar quantas tentativas de autenticação uma mesma origem pode fazer em um intervalo de tempo, independentemente de qual conta está sendo testada — mitigação direta para password spraying.
- **Monitoramento e alertas**: logs de autenticação centralizados (SIEM) com alertas para padrões como "múltiplas falhas de login em contas diferentes vindas do mesmo IP" ou "volume anômalo de tentativas em curto período".
- **Desativar serviços e contas desnecessários**: um `vsftpd` desatualizado ou uma conta de serviço sem uso (`klog`, `sys`, no caso do Metasploitable2) aumenta a superfície de ataque sem necessidade.

## Mitigações específicas por serviço

### FTP
- Preferir **SFTP/FTPS** (com criptografia) em vez de FTP puro, que trafega credenciais em texto claro;
- Desabilitar login anônimo, se não for necessário;
- Manter a versão do serviço atualizada (o `vsftpd 2.3.4` usado no laboratório é uma versão antiga, mantida propositalmente desatualizada para fins didáticos).

### Formulário web (DVWA)
- Implementar **CAPTCHA** após algumas tentativas falhas;
- Usar **tokens CSRF** nos formulários (o próprio DVWA demonstra isso nos níveis de segurança mais altos);
- Padronizar mensagens de erro para não revelar se o problema foi o usuário ou a senha (evita que um atacante enumere usuários válidos pela resposta do sistema);
- Registrar e limitar tentativas de login por IP e por conta.

### SMB
- Desabilitar **sessões nulas** (null sessions), que permitiram a enumeração de usuários sem autenticação;
- Restringir SMB a redes internas confiáveis, nunca expondo as portas 139/445 diretamente à internet;
- Aplicar políticas de bloqueio de conta que considerem também o volume de tentativas por origem, não apenas por conta isolada, já que o password spraying foi desenhado para contornar bloqueios tradicionais;
- Manter o Samba atualizado (versões antigas, como a usada no Metasploitable2, possuem vulnerabilidades adicionais já corrigidas em versões recentes).

## Tabela-resumo

| Ataque simulado | Vulnerabilidade explorada | Principal mitigação |
|---|---|---|
| Força bruta FTP | Senha fraca, sem bloqueio de tentativas | Política de senha + bloqueio de conta + FTPS |
| Automação de login web (DVWA) | Sem CAPTCHA, sem rate limit | CAPTCHA + rate limiting + MFA |
| Password spraying SMB | Sessão nula + senhas padrão | Desabilitar null session + rate limiting por IP + MFA |
