# Dodge Blocks (Flutter)

Um jogo mobile simples: desvie dos blocos arrastando o jogador na base da tela. Ideal para começar simples e evoluir com novos inimigos, power-ups, skins e rankings. Monetização com AdMob (banner na home e intersticial no game over).

## Requisitos
- Flutter 3.24+ e Dart 3.5+
- Xcode (iOS) / Android Studio (Android)

## Rodando
```bash
flutter run
```

## Estrutura
- `lib/main.dart`: inicialização do app e do Google Mobile Ads
- `lib/src/screens/home_screen.dart`: tela inicial + BannerAd
- `lib/src/screens/game_screen.dart`: gameplay + interstitial no game over
- `lib/src/screens/game_over_screen.dart`: tela de fim de jogo
- `lib/src/game/game_engine.dart`: lógica básica do jogo e renderização
- `lib/src/ads/ad_manager.dart`: utilitários de anúncios

## Anúncios (AdMob)
Já usamos IDs de teste do Google. Para produção, substitua pelos seus:
- Android `AndroidManifest.xml`:
```xml
<meta-data android:name="com.google.android.gms.ads.APPLICATION_ID" android:value="SEU_APP_ID_ANDROID" />
```
- iOS `ios/Runner/Info.plist`:
```xml
<key>GADApplicationIdentifier</key>
<string>SEU_APP_ID_IOS</string>
```
- Em `lib/src/ads/ad_manager.dart`, troque `bannerAdUnitId*` e `interstitialAdUnitId*` pelos seus IDs de unidade.

Sempre teste com IDs de teste durante o desenvolvimento para evitar violações das políticas.

## Ideias de expansão
- Power-ups (escudo, slow motion)
- Diferentes tipos de blocos e padrões de spawn
- Missões diárias e sistema de progressão
- Leaderboard (Google Play Games / Game Center)
- Skins desbloqueáveis e loja
- Recompensa por vídeo (Rewarded Ads) para reviver

## Build
- Android (APK):
```bash
flutter build apk --release
```
- iOS (Archive):
```bash
flutter build ios --release
```

## Notas
- O jogo limita o movimento do jogador horizontalmente e acelera gradualmente a dificuldade.
- O loop roda a ~60 FPS (timer 16ms). Em versões futuras, migrar para `Ticker` ou engines como Flame para recursos avançados.
