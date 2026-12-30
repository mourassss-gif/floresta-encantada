# App iOS (App Store) — Godofredo e a Floresta Encantada

O app é o mesmo jogo do site (arquivo único `../index.html`, com fontes embutidas e sem precisar de internet), dentro de um app nativo feito com Capacitor 9.

- Bundle ID: `com.florestaencantada.godofredo` (em `capacitor.config.json` e no projeto Xcode)
- Nome na tela do aparelho: Godofredo
- Sempre deitado (paisagem), tela cheia, sem barra de status, iPhone e iPad, iOS 16+
- Ícone: `ios/App/App/Assets.xcassets/AppIcon.appiconset` (1024×1024)

## Como gerar no Mac (precisa de Node 24 e Xcode)

```sh
cd app-ios
npm install
npm run preparar     # copia ../index.html para www/ e sincroniza com o projeto iOS
npm run abrir        # abre no Xcode
```

No Xcode: alvo **App** › Signing & Capabilities › escolher o Team da conta Apple Developer.
Depois Product › Archive › Distribute App › App Store Connect.

Sempre que o jogo mudar: reconstruir o `index.html` do site, rodar `npm run preparar` de novo e aumentar o número da versão (Build) no Xcode.
