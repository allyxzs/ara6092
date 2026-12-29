# Organizador de Movilidad a Pie y en Bicicleta · ARA 6092

![demo](assets/demo.gif)

[English](README.md) · [Português](README.pt-BR.md) · [Español](README.es.md)

[![CI](https://github.com/allyxzs/ara6092/actions/workflows/ci.yml/badge.svg)](https://github.com/allyxzs/ara6092/actions/workflows/ci.yml)

<img src="assets/logo.svg" width="84" align="right" alt="Organizador de Movilidad a Pie y en Bicicleta logo">

**Planificador de ruta a pie por el barrio.** Crystal, local-first, trilingual (EN/PT/ES).

## Qué hace

Planificador de ruta a pie por el barrio. La demo es offline y determinística: misma entrada, misma salida, siempre.

- La ruta más corta rara vez es la más amable: sombra, bancos y una panadería a mitad de camino convierten una obligación en un paseo que repites.
- Planifica también la vuelta: la calle tranquila al mediodía puede estar oscura y vacía a las nueve de la noche.
- Da a cada ruta un plan B para la lluvia: qué marquesina, galería o parada de autobús te mantiene seco sin un gran desvío.
- Todo queda en este dispositivo: exporta una copia JSON local bajo tu control; tus rutas y rutinas nunca salen de esta máquina.

![Screenshot](assets/print.png)

## Cómo ejecutarlo

Necesitas [Crystal](https://crystal-lang.org/install/) 1.10+ (sin shards, solo stdlib).

```sh
make demo     # deterministic demo
make serve    # web UI + API
make check    # format, specs, demo, chart diff, build
```

Luego abre <http://127.0.0.1:60920> — EN por defecto, PT/ES en el selector (preferencia guardada).

## Ejemplo real (demo determinística)

Entradas (ver `exemplo/entrada.json`):

- **Rutas a pie por planificar** = `28.0`
- **Rutas ya planificadas** = `9.0`
- **Rutas planificadas por semana** = `2.0`
- **Semanas de planificación** = `8.0`

Salidas:

- **Falta planificar**: `19.0`
- **Necesario por semana**: `2.38`
- **Proyección de planificadas**: `25.0`
- **Progreso hasta aquí (%)**: `32.14`

```console
$ ./bin/ara6092 demo
Walking & Cycling Mobility Organizer
{"agent":"ara6092","name":"Walking & Cycling Mobility Organizer","inputs":[28.0,9.0,2.0,8.0],"result":[19.0,2.38,25.0,32.14]}
$ ./bin/ara6092 calculate 28.0 9.0 2.0 8.0 1
```

![Cifra principal por ritmo](assets/grafico.svg)

## API

| Route | Description |
|---|---|
| `GET /` | UI web trilingüe |
| `GET /api/health` | `{"ok":true,"agent":"ara6092","port":60920}` |
| `GET /api/demo` | Demo determinística en JSON |
| `POST /api/calculate` | `{"a":..,"b":..,"c":..,"d":..,"variant":1}` → JSON de resultado |

## Arquitectura

Programa Crystal único: núcleo de cálculo puro, CLI y `HTTP::Server` de la stdlib ligado solo a `127.0.0.1`. La página trilingüe (EN por defecto, PT, ES, preferencia guardada en `localStorage`) va incrustada en el binario; la misma fórmula corre en el navegador, la CLI y `POST /api/calculate`, y los specs fijan los tres a los mismos números.

## Privacidad

Local y privado: sin cuenta, sin nube, sin telemetría, sin peticiones externas. Tus vecinos, tu casa y tus notas nunca salen de esta máquina; exportar e importar son archivos JSON locales bajo tu control.

## Límites honestos

Herramienta educativa y local: sin cuentas, sin rastreo, nada sale de este dispositivo y ningún dato de vecinos o de tu casa se envía a ningún lugar. No reemplaza a un profesional calificado ni a los servicios de emergencia y no da recomendación personalizada de salud o seguridad. Salud y emergencia son solo educativos: en una emergencia, llama a los servicios de emergencia. Planifica también la vuelta: la calle tranquila al mediodía puede estar oscura y vacía a las nueve de la noche.

## Pruebas

`make check` ejecuta `crystal tool format --check`, `crystal spec` (matemática del núcleo con caso verificado a mano, factor de ritmo, validación, límites educativos en los tres idiomas, export/import local, página trilingüe, ejemplo de accesibilidad - enlace de salto, foco visible, aria-live, movimiento reducido, texto alternativo - READMEs enlazados, gráfico determinístico), la demo, diff del gráfico y compilación limpia.

## Licencia

MIT © 2026 allyxzs. Part of the ARA family (60xx · Neighborhood, City & Urban Life).
