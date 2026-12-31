// Copia o jogo (arquivo único, com fontes embutidas, sem internet) para www/ do app.
import { mkdirSync, copyFileSync, readFileSync, writeFileSync } from "node:fs";
mkdirSync("www", { recursive: true });
// Uso: node preparar.mjs [arquivo do jogo]  (padrão: ../index.html, o mesmo do site)
const origem = process.argv[2] || process.env.JOGO || "../index.html";
let html = readFileSync(origem, "utf8");
// No app não há service worker nem manifesto de site.
html = html.replace(/<link rel="manifest"[^>]*>/, "");
// O app já abre em tela cheia e sempre deitado: some com o botão "Tela cheia" e o aviso "Vire o celular".
html = html.replace("</head>", '<style>[data-acao="tela-cheia"]{display:none!important}#virar{display:none!important}html,body{-webkit-user-select:none;user-select:none;-webkit-touch-callout:none}</style></head>');
writeFileSync("www/index.html", html);
console.log("origem:", origem, "| www/index.html pronto:", (html.length / 1e6).toFixed(1), "MB");
