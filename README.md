# Watch Brasil — Frontend MVP (SDUI)

Frontend mobile-first da plataforma Watch Brasil. A homepage é gerada dinamicamente via arquitetura SDUI: o backend define a estrutura da página (shelves, layouts, conteúdos) e o app Flutter interpreta e renderiza sem necessidade de novo deploy.

## Funcionalidades

- Homepage SDUI com layouts Banner, Carousel e List
- Navegação entre Futebol, NBA e F1
- Resumo de notícias com IA (toque em qualquer notícia)
- Assistente contextual (ícone no AppBar)
- Botão Awdio em cards de conteúdo e notícias (abre awdio.com.br)
- Estados de loading com skeleton realista, erro com retry e vazio
- Pull-to-refresh

## Pré-requisitos

- Flutter SDK 3.x — [instalação](https://docs.flutter.dev/get-started/install)
- Node.js 18+ — [download](https://nodejs.org) — necessário para proxy CORS na web
- Chave de API do Gemini Flash — [obter](https://aistudio.google.com)

## Configuração

1. Clonar o repositório:
   ```bash
   git clone <url-do-repositorio>
   cd teste-pratico-watch
   ```

2. Copiar o template de constantes:
   ```bash
   cp lib/core/constants/api_constants.example.dart lib/core/constants/api_constants.dart
   ```

3. Abrir `lib/core/constants/api_constants.dart` e substituir `'SUA_CHAVE_AQUI'` pela chave Gemini.

4. Instalar dependências:
   ```bash
   flutter pub get
   ```

## Execução

### Web (recomendado para avaliação rápida)

Terminal 1 — proxy CORS:
```bash
node proxy.js
```

Terminal 2 — app:
```bash
flutter run -d chrome
```

### Mobile (Android)

Requer Android Studio instalado com SDK configurado:
```bash
flutter run
```

## Testes

```bash
flutter test             # todos os testes
flutter test test/unit/  # apenas unitários
```

## Build

```bash
flutter build web        # bundle web em build/web/
flutter build apk        # APK Android (requer Android SDK)
```

## Deploy no Vercel

```bash
flutter build web
npx vercel build/web --prod
```

## Arquitetura

### SDUI e Widget Registry

O endpoint `GET /shelves?page={n}` retorna uma lista de shelves ordenadas por `position`. Cada shelf combina duas dimensões independentes:

- **layout** (Banner | Carousel | List) — define o container visual
- **domain** (News | Content | Collection | Team) — define o card individual

O Widget Registry é a factory central que resolve layout + domain → widget Flutter concreto. Nenhum widget conhece sua posição na página. Um NewsCard funciona tanto dentro de um CarouselShelf quanto de um ListShelf, sem que o card conheça seu container.

### Resiliência

Tipos desconhecidos nunca quebram o app:
- layout desconhecido → shelf ignorada silenciosamente
- domain desconhecido → GenericCard como fallback

### Camada de IA

GeminiService é independente do fluxo SDUI. Pode ser removido sem impactar a homepage. Cache em memória evita requests repetidos para o mesmo item.

## Stack

| Tecnologia         | Uso                                        |
|--------------------|--------------------------------------------|
| Flutter 3.x        | Framework principal                        |
| Riverpod 2.x       | State management (AsyncNotifier)           |
| Dio                | Cliente HTTP com timeout configurável      |
| CachedNetworkImage | Cache de imagens                           |
| Shimmer            | Skeleton loading                           |
| Gemini Flash       | Resumo de notícias + assistente contextual |
| url_launcher       | Abertura do Awdio (awdio.com.br)           |

## Observações

- A API pode demorar no primeiro request (cold start no Render — aguardar ~15s)
- O proxy CORS (`proxy.js`) é necessário apenas para a versão web
- A chave Gemini não está no repositório — usar `api_constants.example.dart` como template
