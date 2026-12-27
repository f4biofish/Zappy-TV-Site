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
| `teste/`, `en/test/`, `es/prueba/` | Endereços da antiga página de testadores: redirecionam para a página inicial (veja abaixo) |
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

**Google Play (desde 22/12/2026):** os botões da Google Play voltaram para "Em breve", sem link. Quando o app ficar
público, siga os passos acima e ajuste também o guia Instalar (`ajuda/instalar/`, `en/help/install/`,
`es/ayuda/instalar/`), que diz que o app chega em breve à Google Play.

Links:
- Google Play (TV e celular): `https://play.google.com/store/apps/details?id=br.com.zappy.tv`
- Amazon Appstore (Fire TV): o link da ficha, quando existir. **Sem preço nem "assine" perto dele** (regra da Amazon). Por isso o cartão da Fire TV leva a
  "Como ativar a versão completa", e só o do Windows leva ao guia Como assinar.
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

## Página dos testadores (retirada em 22/12/2026)

`/teste/`, `/en/test/` e `/es/prueba/` só redirecionam para a página inicial do idioma (`noindex`), porque anúncios,
e-mails e posts antigos ainda apontam para esses endereços. Nenhuma página do site leva a eles. O contador de acessos
saiu junto com a página, então o funil do Painel do dono para de crescer.

Para trazer a página de volta, com o contador:
`git checkout f1f9b97 -- teste/index.html en/test/index.html es/prueba/index.html`.
Os botões e a frase do topo estão no commit `f1b7079`; o texto antigo do guia Instalar, no `f1f9b97`.
