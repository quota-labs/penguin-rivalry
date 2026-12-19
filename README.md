# Sitio web de Penguin Rivalry

Se publica gratis con GitHub Pages en **https://quota-labs.github.io/penguin-rivalry/**
(repositorio `quota-labs/penguin-rivalry`).

| Página | Para qué |
|---|---|
| `/` | Presentación del juego y links |
| `/privacidad/` | Términos y política de privacidad (es / pt / en). Es el link que pide Google Play. |
| `/borrar-cuenta/` | Cómo borrar la cuenta, con o sin el juego. También lo pide Google Play. |
| `/listo/` | Página que se ve al terminar de entrar con Google (la abre la función `auth-bridge`). |

Cada página tiene los textos en español, portugués e inglés; se elige sola según el
idioma del navegador o con `?lang=es|pt|en`.

**Si cambian los términos** (`legal/terms_*.txt` del juego): correr
`perl web/tools/build_privacy.pl` para regenerar `/privacidad/` y volver a publicar.

La letra Fredoka es de licencia OFL (ver `assets/OFL.txt`).
