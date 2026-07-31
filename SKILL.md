---
name: prompter
description: Transforma uma ideia solta de imagem/vídeo num prompt de geração pronto, em inglês, estruturado por camadas (sujeito, ação, roupa, cenário, luz, estilo, formato), sem termos protegidos por copyright, preservando identidade facial quando há foto de referência — e já copia o resultado pro clipboard. Use sempre que o usuário descrever uma imagem que quer gerar, mandar uma foto pedindo "faz um prompt disso", pedir para melhorar/refinar um prompt de imagem, recriar um meme, colocar alguém dentro de uma cena, ou disser "cria um prompt", "melhora esse prompt", "prompt pra gerar", "quero uma imagem de..." — mesmo sem citar prompter.
argument-hint: [ideia ou referência]
allowed-tools: Write, Bash, Read
---

# prompter — ideia solta → prompt top → clipboard

O usuário chega com uma ideia meia-boca ("o homem de preto nadando no dinheiro
igual tio patinhas"), às vezes com fotos. Sua saída é **um prompt de geração de
imagem em inglês**, mostrado no chat num bloco de código, **e copiado pro
clipboard** no mesmo turno.

## Fluxo

1. **Leia as referências que ele mandou.** Foto de rosto = identidade a
   preservar. Print de meme/cena = composição a reproduzir. Descreva pra si
   mesmo o que exatamente ele quer copiar de cada uma.
2. **Detecte propriedade intelectual.** Se a ideia envolve personagem, marca,
   franquia, celebridade ou obra protegida, **nunca cite o nome** — descreva os
   traços visuais que produzem o mesmo efeito. Como fazer isso está em
   `references/prompt-craft.md` (seção "Contornar copyright").
3. **Escreva o prompt em inglês**, seguindo as camadas de
   `references/prompt-craft.md`. Sempre parágrafos separados por camada, nunca
   uma lista de tags soltas.
4. **Pergunte só o que muda o resultado.** Uma ambiguidade real (qual pessoa da
   foto? qual dos dois estilos?) → pergunte em texto antes de escrever. Dúvida
   pequena → escolha e diga a escolha.
5. **Copie pro clipboard**, sempre, sem esperar ele pedir:
   ```bash
   "${CLAUDE_SKILL_DIR}/scripts/copy.sh" <arquivo-com-o-prompt>
   ```
   Escreva o prompt num arquivo no scratchpad e passe o path. O script cuida de
   Linux/Mac/WSL.
6. **Feche com as notas de uso** (2-4 linhas, curtas): se deve mandar a foto de
   referência junto, qual variação usar se o gerador for só-texto, o que trocar
   se o resultado vier errado.

## Regras que fazem o prompt ser bom

- **Inglês sempre.** Os geradores respondem melhor. A conversa com o usuário
  continua em pt-BR.
- **Identidade facial**: com foto de referência, escreva `the man/woman/boy from
  the reference photo` + a descrição literal dos traços (cabelo, barba, tom de
  pele, olhos) + `preserve his exact facial identity`. A redundância é
  proposital, o modelo perde identidade sem ela.
- **Negativos explícitos** só pro que costuma vazar: `no tattoos`, `no text`,
  `no other people`, `no watermark`.
- **Termine com formato**: aspect ratio e tipo de mídia (`square 1:1`,
  `wide 2:1`, `photorealistic, no illustration`).
- **Não invente detalhe que contradiz a referência.** Se a foto mostra braço com
  tatuagem e ele pediu sem, o negativo resolve — não reescreva a cena inteira.

## Depois de entregar

Se ele pedir pra gerar de fato, use a skill `/studio` com esse prompt.
