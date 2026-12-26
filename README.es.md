# Curador de Juegos Analógicos Infantiles · ARA 4554

![demo](assets/demo.gif)

[English](README.md) · [Português](README.pt-BR.md) · [Español](README.es.md)

[![CI](https://github.com/allyxzs/ara4554/actions/workflows/ci.yml/badge.svg)](https://github.com/allyxzs/ara4554/actions/workflows/ci.yml)

<img src="assets/logo.svg" width="84" align="right" alt="Curador de Juegos Analógicos Infantiles logo">

**Curador de juegos analógicos infantiles con selección comentada, criterios, rankings personales y recomendaciones locales.** Crystal, local-first, trilingual (EN/PT/ES).

## Qué hace

Curador de juegos analógicos infantiles con selección comentada, criterios, rankings personales y recomendaciones locales. La demo es offline y determinista: misma entrada, misma salida, siempre.

- Clasifica por la noche que realmente tienes: jugadores, minutos y ambiente vencen a cualquier top diez global.
- Los niños aprenden reglas tocando piezas: rondas cortas, piezas grandes y deja que te enseñen el juego de vuelta.
- El progreso es información, no presión: una semana más lenta es un dato para el plan, y la mesa es para las personas primero.
- Todo queda en este dispositivo: exporta una copia JSON local bajo tu control; nada sobre tus juegos o ti se envía a ningún lugar.

![Screenshot](assets/print.png)

## Cómo ejecutarlo

Necesitas [Crystal](https://crystal-lang.org/install/) 1.10+ (sin shards, solo stdlib).

```sh
make demo     # deterministic demo
make serve    # web UI + API
make check    # format, specs, demo, chart diff, build
```

Luego abre <http://127.0.0.1:45540> — EN por defecto, PT/ES en el selector (preferencia guardada).

## Ejemplo real (demo determinista)

Entradas (ver `exemplo/entrada.json`):

- **Elementos por clasificar (sesiones de juegos infantiles)** = `30.0`
- **Ya clasificados** = `7.5`
- **Clasificados por semana** = `2.0`
- **Semanas de curaduría** = `6.0`

Salidas:

- **Falta clasificar**: `22.5`
- **Necesario por semana**: `3.75`
- **Proyección de clasificados**: `19.5`
- **Progreso hasta aquí (%)**: `25.0`

```console
$ ./bin/ara4554 demo
Kids' Analog Games Curator
{"agent": "ara4554", "name": "Kids' Analog Games Curator", "inputs": [30.0, 7.5, 2.0, 6.0], "result": [22.5, 3.75, 19.5, 25.0]}
$ ./bin/ara4554 calculate 30.0 7.5 2.0 6.0 1
```

![Cifra principal por ritmo](assets/grafico.svg)

## API

| Route | Description |
|---|---|
| `GET /` | Interfaz web trilingüe |
| `GET /api/health` | `{"ok":true,"agent":"ara4554","port":45540}` |
| `GET /api/demo` | Demo determinista en JSON |
| `POST /api/calculate` | `{"a":..,"b":..,"c":..,"d":..,"variant":1}` → result JSON |

## Arquitectura

Programa Crystal único: núcleo de cálculo puro, CLI y `HTTP::Server` de la stdlib ligado solo a `127.0.0.1`. La página trilingüe (EN por defecto, PT, ES, preferencia guardada en `localStorage`) va incrustada en el binario; la misma fórmula corre en el navegador, la CLI y `POST /api/calculate`, y los specs fijan los tres a los mismos números.

## Privacidad

Local y privado: sin cuenta, sin nube, sin telemetría, sin peticiones externas. Tus datos de juego nunca salen de esta máquina; exportar e importar son archivos JSON locales bajo tu control.

## Límites honestos

Herramienta educativa y local: sin apuestas y sin dinero real, sin cuentas y sin rastreo. El contenido de dados y suerte enseña solo probabilidad y nunca recomienda apostar. Los niños aprenden reglas tocando piezas: rondas cortas, piezas grandes y deja que te enseñen el juego de vuelta.

## Pruebas

`make check` ejecuta `crystal tool format --check`, `crystal spec` (matemática del núcleo con caso verificado a mano, factor de ritmo, validación, límites educativos en los tres idiomas, export/import local, página trilingüe, ejemplo de accesibilidad - enlace de salto, foco visible, aria-live, movimiento reducido, texto alternativo - READMEs enlazados, gráfico determinista), la demo, diff del gráfico y build limpio.

## Licencia

MIT © 2026 allyxzs. Parte de la familia ARA (45xx · Juegos de Tablero, RPG y Juegos Analógicos).
