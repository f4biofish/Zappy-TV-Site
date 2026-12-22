# Zappy TV: site de divulgação e download

Site estático do Zappy TV, publicado pelo GitHub Pages a partir da branch `main` (pasta raiz).
Endereço: **https://zappytv.app.br** (domínio no registro.br, arquivo `CNAME`). O endereço antigo
https://f4biofish.github.io/Zappy-TV-Site/ redireciona para ele.

DNS no registro.br: 4 registros A em `zappytv.app.br` (185.199.108.153, .109.153, .110.153, .111.153)
e CNAME `www` → `f4biofish.github.io`. Em Settings → Pages: domínio `zappytv.app.br` e "Enforce HTTPS".

Não tem build nem dependência: é HTML e CSS puros. Para ver no PC, abra o `index.html` no navegador.

## Arquivos

| Arquivo | O que é |
|---|---|
| `index.html` | A página inteira (o CSS está dentro dela, sem JavaScript) |
| `termos.html` | Termos de uso |
| `licencas.html` | Licenças de software livre (libVLC/FFmpeg LGPL no Windows, fonte Inter) |
| `404.html` | Página de endereço não encontrado |
| `assets/inter.woff2` | Fonte Inter (só letras latinas, todos os pesos num arquivo de 48 KB) |
| `assets/tela-tv.webp`, `assets/tela-celular.webp` | Telas do app com conteúdo fictício |
| `favicon.svg`, `apple-touch-icon.png` | Ícone da aba e do atalho no celular |
| `sitemap.xml` | Lista de páginas para o Google (atualizar ao criar página nova) |
| `assets/compartilhar.jpg` | Imagem que aparece ao compartilhar o link (1200x630) |
| `robots.txt`, `.nojekyll` | Para buscadores, e para o Pages servir os arquivos como estão |
| `LICENCAS.md` | Licença da fonte |
| `teste/`, `en/test/`, `es/prueba/` | Página temporária dos testadores (veja abaixo) |
| `enviar/` | Endereço curto que a TV mostra em "Receber pelo celular": redireciona para `/enviar` do servidor, com o código `?c=` (noindex, fora do sitemap) |
| `ativar/` | Endereço curto citado na central de ajuda (Ativar uma TV): redireciona para `/ativar` do servidor, com o código `?c=` (noindex, fora do sitemap) |
| `en/`, `es/` | As mesmas páginas em inglês e espanhol (`index.html`, `termos.html`, `licencas.html`) |

## Idiomas

O site existe em português (raiz), inglês (`/en/`) e espanhol (`/es/`). Não há redirecionamento automático:
quem chega escolhe no seletor "PT · EN · ES" do topo, e o Google mostra cada versão pelo idioma da busca
(marcações `hreflang` em cada página e no `sitemap.xml`; o `x-default` é o português).

- **Toda mudança de texto, botão, versão ou SHA-256 vale para as três pastas.** Mexa nos três arquivos.
- Termos em inglês e espanhol dizem que, se houver diferença, vale a versão em português. Ao mudar os termos,
  atualize as três versões e a data.
- Links para Privacidade e Excluir conta levam `?lang=en` ou `?lang=es`, para o servidor abrir no mesmo idioma.
- Página nova: crie nas três pastas, com `canonical`, os quatro `<link rel="alternate" hreflang>` e o seletor,
  e acrescente ao `sitemap.xml`.
- As imagens das telas são as mesmas nos três idiomas (o app aparece em português).

## Quando um app for publicado

Os botões das lojas estão como "Em breve" (um `<span class="... breve">`). Em `index.html`, `en/index.html` e
`es/index.html`, em dois lugares de cada (topo da página e seção `#download`):

1. Troque o `<span ... aria-disabled="true">` por `<a href="LINK" target="_blank" rel="noopener">`
   (e o `</span>` de fechamento por `</a>`).
2. Tire a palavra `breve` da classe e a etiqueta (`Em breve`, `Coming soon`, `Muy pronto`).
3. Quando todos estiverem publicados, apague a frase "Google Play e Amazon em breve." do topo (e a de cada idioma).

**Google Play durante o teste fechado (desde 12/12/2026):** os botões da Google Play (topo e cartões de Android TV e
celular na seção `#download`) levam à página de testadores do idioma (`/teste/`, `/en/test/`, `/es/prueba/`), com o
texto "Participar do teste" / "Join the test" / "Participar en la prueba". A frase do topo diz que a Play está em
teste fechado. Quando o app ficar público, troque o `href` pelo link da Play abaixo (com `target="_blank" rel="noopener"`),
volte o texto para "Google Play" e ajuste a frase do topo. Os acessos vindos do site entram no contador como `outros`
(sem `utm_source`, que o contador conta como anúncio).

Links:
- Google Play (TV e celular): `https://play.google.com/store/apps/details?id=br.com.zappy.tv`
- Amazon Appstore (Fire TV): o link da ficha, quando existir. **Sem preço nem "assine" perto dele** (regra da Amazon).
- Windows: `https://github.com/f4biofish/Zappy-TV-Site/releases/latest/download/ZappyTV-windows.msi`
  (o MSI vai como arquivo de um Release deste repositório, sempre com esse nome, tag `windows-vX.Y.Z`).
  Revisão feita em 21/11/2026: o avcodec do VLC 3.0.21 é "LGPL version 2.1 or later". Ao trocar a versão do VLC,
  repetir a checagem (ver `docs/LICENCAS.md` no repositório do app) e atualizar `licencas.html`.
  A cada versão nova: atualizar versão, tamanho e SHA-256 no cartão do Windows nos três `index.html`.

## Cuidados

- Nunca mostrar canais reais, logos de emissoras, capas de filmes reais ou frases como "canais grátis".
- Manter a página leve: hoje são cerca de 120 KB na primeira visita.
- Privacidade e Excluir conta ficam no servidor de licenças; se o servidor ganhar um subdomínio (ex.: api.zappytv.app.br),
  atualizar esses links nas páginas das três pastas.

## Página dos testadores (temporária)

Durante o teste fechado da Google Play existe uma página só para quem recebe o convite:
`/teste/` (português), `/en/test/` (inglês) e `/es/prueba/` (espanhol). Ela fica **fora do Google**
(`noindex`), fora do `sitemap.xml` e fora do menu. Os links (grupo, ativar teste, Play e formulário) estão
nos três `index.html`; se algum mudar, troque nos três.

A página é enxuta de propósito (09/12/2026): três passos com botão logo na primeira tela, e o formulário dos
14 dias fica nas Dúvidas ("Já passei dos 14 dias"). No 14º dia, mande o link do formulário por e-mail ao grupo.
Quem abre pelo navegador interno do Instagram ou do Facebook vê um aviso com o botão **Abrir no Chrome**
(nesse navegador não há login do Google, e o grupo e o teste pedem login).

**Contador de acessos (funil, desde 08/12/2026):** um script pequeno no fim das três páginas avisa o servidor
de licenças (`POST /contador/teste-pt/{passo}`, `-en`, `-es`) quando a página aparece de fato na tela (`visita`),
quando fica 10 s visível (`leu`) e quando a pessoa toca em cada botão (`grupo`, `ativar`, `play`, `formulario`),
uma vez por abertura. Link com `fbclid`/`utm_source` conta como "anúncio". Robôs e pré-carregamentos não contam.
Os números aparecem no Painel do dono (`/painel` no servidor). Não guarda IP nem cookie. Para desligar,
apague o `<script>` do fim das três páginas.

**Depois do lançamento:** substitua o conteúdo dos três arquivos por um redirecionamento para a página
inicial do mesmo idioma (por exemplo `<meta http-equiv="refresh" content="0; url=/">` com `noindex`),
para quem tiver o link antigo não cair numa página desatualizada.
