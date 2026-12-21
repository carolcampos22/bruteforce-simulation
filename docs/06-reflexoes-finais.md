# Reflexões Finais e Jornada de Aprendizado

## O que esse laboratório me ensinou

Antes deste desafio, "força bruta" era, para mim, um conceito abstrato: "testar várias senhas até acertar". Colocar a mão na massa — montando a rede host-only, confirmando que o Metasploitable2 e o DVWA realmente respondiam, ajustando a sintaxe do Medusa até os três cenários funcionarem — mudou bastante essa percepção. Na prática, ficou claro que força bruta não é uma técnica única, e sim uma família de abordagens que muda de acordo com o serviço:

- Contra **FTP**, o ataque é direto: um usuário, muitas senhas.
- Contra um **formulário web**, é preciso primeiro entender a aplicação (campos, mensagens de erro, tokens) antes mesmo de pensar em automação.
- Contra **SMB**, a técnica mais eficiente nem é "testar muitas senhas", e sim inverter a lógica com password spraying, o que só foi possível depois de uma etapa de enumeração de usuários.

Essa progressão (FTP → Web → SMB) também me mostrou, na prática, como **reconhecimento (enumeração) e exploração caminham juntos**: a lista de usuários obtida via `enum4linux` no cenário de SMB, por exemplo, reaproveita exatamente o princípio de que informação coletada em uma etapa alimenta a etapa seguinte — algo que descrições teóricas de pentest mencionam, mas que só fez sentido de verdade ao repetir o processo.

## Dificuldades encontradas

- Ajustar a sintaxe exata do módulo `web-form` do Medusa para o formulário do DVWA exigiu várias tentativas, já que pequenas diferenças na string de "falha de login" quebram o ataque silenciosamente (o Medusa simplesmente reporta tudo como falha).
- Entender a diferença entre `-p` e `-P` no Medusa foi o que realmente destravou o cenário de password spraying — sem isso, eu estaria, sem perceber, fazendo um ataque tradicional de força bruta, não um spraying.
- Configurar a rede host-only corretamente (e confirmar, via `ping` e `nmap`, que realmente não havia rota para fora do laboratório) foi um passo que exigiu atenção redobrada, mas que considero essencial para fazer esse tipo de exercício com responsabilidade.

## Próximos passos

Como continuidade natural deste estudo, pretendo:

- Repetir os cenários de SMB e DVWA com os níveis de segurança do DVWA elevados (`medium`/`high`), lidando com tokens CSRF e CAPTCHA na automação;
- Explorar o uso do Hydra como ferramenta alternativa ao Medusa, comparando sintaxe e desempenho nos mesmos cenários;
- Estudar como um SIEM (ex.: Wazuh) detectaria, na prática, os padrões de tentativa gerados por este laboratório, fechando o ciclo entre ataque e defesa.

## Considerações finais

Este projeto reforçou, acima de tudo, a importância de estudar segurança ofensiva **sempre vinculada à defesa correspondente**: cada ataque simulado aqui tem, do outro lado, uma lista clara de más configurações que o tornaram possível — e é justamente aí que mora o valor didático do exercício.
