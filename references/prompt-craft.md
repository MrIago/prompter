# Anatomia de um prompt de imagem que funciona

## As camadas (nessa ordem, um parágrafo cada)

1. **Meio + estilo geral** — o que é isso? `Photorealistic sports photography`,
   `Vintage American comic book illustration, 1950s style`, `A meme image`.
   Definir o meio logo no começo ancora tudo o que vem depois.
2. **Sujeito e identidade** — quem, com que cara. Aqui mora a preservação de
   rosto (ver abaixo).
3. **Ação e pose** — o que está acontecendo, em movimento. Verbos concretos:
   `diving head-first, mid-air, arms stretched forward like a swimmer`.
4. **Roupa e objetos** — cores e peças nomeadas. Se tem algo na mão, diga o que
   é e como está sendo segurado.
5. **Cenário e fundo** — onde, com que profundidade. Diga explicitamente o que
   NÃO deve aparecer no fundo.
6. **Luz e câmera** — `hard stadium floodlight from the front-left`,
   `shot on 200mm telephoto, f/2.8, high shutter speed`. Vocabulário de fotógrafo
   entrega realismo melhor que a palavra "realistic".
7. **Composição** — onde cada coisa fica no quadro: `character diagonal across
   the frame from upper left to lower right, gold filling the bottom half`.
8. **Formato e negativos** — aspect ratio + o que excluir.

## Preservar identidade facial

Com foto de referência, três coisas juntas:

```
the man from the reference photo — preserve his exact facial identity:
same face shape, short dark wavy hair, full dark beard and mustache,
olive skin, same eyes and nose
```

O ponteiro (`from the reference photo`), a descrição literal dos traços, e a
ordem explícita de preservar. Só o ponteiro não basta — muitos geradores tratam
a referência como inspiração de estilo e trocam o rosto.

Com **duas** imagens de referência (uma de rosto, uma de cena), feche o prompt
com a instrução de composição:

```
keep the composition and pose of image 2, replace the front subject's face
with the person in image 1
```

Se o gerador aceita só texto, ofereça a variação sem ponteiro: descrição
demográfica pura (`a young man in his late twenties, short dark wavy hair, full
dark beard, olive skin, big warm smile`).

## Contornar copyright

Nunca cite personagem, franquia, estúdio, marca ou celebridade. Descreva os
**traços visuais** que produzem o mesmo reconhecimento:

| Em vez de | Escreva |
|---|---|
| Tio Patinhas | `bright red long tailcoat, black bow tie, white gloves, black top hat, tiny round eyeglasses` + `giant indoor vault filled with gold coins` |
| estilo Disney/Pixar | `flat cel-shaded colors, bold black ink outlines, halftone dot texture` |
| um clube de futebol específico | a paleta e o detalhe do uniforme: `cream/beige jersey with black diagonal cross detail on the chest` |
| uma celebridade | traços físicos + contexto, ou a foto de referência do próprio usuário |
| nota de 100 dólares (repro exata é ilegal) | os elementos gráficos: `aged off-white paper, fine green engraving, ornate scrollwork borders, large 100 numerals in four corners` |

O teste: se você apagar todos os nomes próprios do prompt e ele ainda descreve a
imagem sem ambiguidade, está certo.

## Vocabulário que puxa qualidade

- **Realismo**: `realistic skin texture`, `natural sweat sheen`, `shallow depth
  of field`, `out-of-focus bokeh`, `professional press photo look`,
  `no illustration, no cartoon, no CGI`.
- **Quadrinho/retrô**: `screentone shading`, `slight print misregistration`,
  `aged paper grain`, `saturated primary colors`, `thick outlines`.
- **Meme/gráfico**: `clean cutout edges`, `soft drop shadow`, `flat lighting`,
  `crisp meme graphic, high resolution`.
- **Texto na imagem**: os geradores erram letra. Peça pouco texto, em caixa
  alta, e escreva exatamente entre aspas: `bold condensed uppercase text in two
  stacked lines: "#FORMA" / "LUQUINHAS"`.

## Erros comuns

- Prompt em português → resultado pior, quase sempre.
- Lista de tags separadas por vírgula sem estrutura → o modelo perde a cena.
- Negativo genérico gigante (`no bad hands, no deformed...`) → ruído. Só negue o
  que realmente costuma vazar naquela cena.
- Detalhe demais em coisa que não importa (a cor do rodapé) → gasta atenção que
  faltaria no rosto.
- Esquecer o aspect ratio → o gerador escolhe e a composição planejada quebra.
