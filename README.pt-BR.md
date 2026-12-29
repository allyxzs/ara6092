# Organizador de Mobilidade a Pé e de Bicicleta · ARA 6092

![demo](assets/demo.gif)

[English](README.md) · [Português](README.pt-BR.md) · [Español](README.es.md)

[![CI](https://github.com/allyxzs/ara6092/actions/workflows/ci.yml/badge.svg)](https://github.com/allyxzs/ara6092/actions/workflows/ci.yml)

<img src="assets/logo.svg" width="84" align="right" alt="Organizador de Mobilidade a Pé e de Bicicleta logo">

**Planejador de trajeto a pé pelo bairro.** Crystal, local-first, trilingual (EN/PT/ES).

## O que faz

Planejador de trajeto a pé pelo bairro. A demo é offline e determinística: mesma entrada, mesma saída, sempre.

- O trajeto mais curto raramente é o mais gentil: sombra, bancos e uma padaria no meio transformam obrigação em passeio que você repete.
- Planeje também a volta: a rua tranquila ao meio-dia pode estar escura e vazia às nove da noite.
- Dê a cada trajeto um plano B para chuva: qual marquise, galeria ou ponto de ônibus mantém você seco sem grande desvio.
- Tudo fica neste aparelho: exporte um backup JSON local sob seu controle; seus trajetos e rotinas nunca saem desta máquina.

![Screenshot](assets/print.png)

## Como rodar

Você precisa de [Crystal](https://crystal-lang.org/install/) 1.10+ (sem shards, só stdlib).

```sh
make demo     # deterministic demo
make serve    # web UI + API
make check    # format, specs, demo, chart diff, build
```

Depois abra <http://127.0.0.1:60920> — EN por padrão, PT/ES no seletor (preferência salva).

## Exemplo real (demo determinística)

Entradas (veja `exemplo/entrada.json`):

- **Trajetos a pé a planejar** = `28.0`
- **Trajetos já planejados** = `9.0`
- **Trajetos planejados por semana** = `2.0`
- **Semanas de planejamento** = `8.0`

Saídas:

- **Falta planejar**: `19.0`
- **Necessário por semana**: `2.38`
- **Projeção de planejados**: `25.0`
- **Progresso até aqui (%)**: `32.14`

```console
$ ./bin/ara6092 demo
Walking & Cycling Mobility Organizer
{"agent":"ara6092","name":"Walking & Cycling Mobility Organizer","inputs":[28.0,9.0,2.0,8.0],"result":[19.0,2.38,25.0,32.14]}
$ ./bin/ara6092 calculate 28.0 9.0 2.0 8.0 1
```

![Número principal por ritmo](assets/grafico.svg)

## API

| Route | Description |
|---|---|
| `GET /` | UI web trilíngue |
| `GET /api/health` | `{"ok":true,"agent":"ara6092","port":60920}` |
| `GET /api/demo` | Demo determinística em JSON |
| `POST /api/calculate` | `{"a":..,"b":..,"c":..,"d":..,"variant":1}` → JSON de resultado |

## Arquitetura

Programa Crystal único: núcleo de cálculo puro, CLI e `HTTP::Server` da stdlib ligado só em `127.0.0.1`. A página trilíngue (EN padrão, PT, ES, preferência salva em `localStorage`) vai embutida no binário; a mesma fórmula roda no navegador, na CLI e em `POST /api/calculate`, e os specs prendem os três aos mesmos números.

## Privacidade

Local e privado: sem conta, sem nuvem, sem telemetria, sem requisições externas. Seus vizinhos, sua casa e suas notas nunca saem desta máquina; exportar e importar são arquivos JSON locais sob seu controle.

## Limites honestos

Ferramenta educativa e local: sem contas, sem rastreamento, nada sai deste aparelho e nenhum dado de vizinhos ou da sua casa é enviado a lugar nenhum. Não substitui profissional habilitado nem serviços de emergência e não dá recomendação personalizada de saúde ou segurança. Saúde e emergência são só educativos: em emergência, ligue para os serviços de emergência. Planeje também a volta: a rua tranquila ao meio-dia pode estar escura e vazia às nove da noite.

## Testes

`make check` roda `crystal tool format --check`, `crystal spec` (matemática do núcleo com caso conferido à mão, fator de ritmo, validação, limites educativos nos três idiomas, export/import local, página trilíngue, exemplo de acessibilidade - link de pular, foco visível, aria-live, movimento reduzido, texto alternativo - READMEs linkados, gráfico determinístico), a demo, diff do gráfico e build limpo.

## Licença

MIT © 2026 allyxzs. Part of the ARA family (60xx · Neighborhood, City & Urban Life).
