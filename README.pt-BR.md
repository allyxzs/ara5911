# Organizador de Irrigação Rural · ARA 5911

![demo](assets/demo.gif)

[English](README.md) · [Português](README.pt-BR.md) · [Español](README.es.md)

[![CI](https://github.com/allyxzs/ara5911/actions/workflows/ci.yml/badge.svg)](https://github.com/allyxzs/ara5911/actions/workflows/ci.yml)

<img src="assets/logo.svg" width="84" align="right" alt="Organizador de Irrigação Rural logo">

**Calculadora de lâmina de água e turno de rega.** Crystal, local-first, trilingual (EN/PT/ES).

## O que faz

Calculadora de lâmina de água e turno de rega. A demo é offline e determinística: mesma entrada, mesma saída, sempre.

- Tudo no seu lugar: talhões, registros e responsabilidades nomeados uma vez, e a estação para de começar com busca em cadernos.
- Irrigação funciona quando lâmina de água, turno de rega e umidade do solo concordam: meça antes de molhar mais e conserte vazamentos antes de comprar bomba maior.
- Progresso é informação, não pressão: uma semana de campo mais lenta é dado para o plano, e a estação dita o ritmo antes de qualquer prazo. Para decisões de animais, pragas, saúde ou emergência, procure profissional habilitado ou serviços de emergência.
- Tudo fica neste aparelho: exporte um backup JSON local sob seu controle; nada sobre sua propriedade, animais, clientes ou você é enviado a lugar nenhum.

![Screenshot](assets/print.png)

## Como rodar

Você precisa de [Crystal](https://crystal-lang.org/install/) 1.10+ (sem shards, só stdlib).

```sh
make demo     # deterministic demo
make serve    # web UI + API
make check    # format, specs, demo, chart diff, build
```

Depois abra <http://127.0.0.1:59110> — EN por padrão, PT/ES no seletor (preferência salva).

## Exemplo real (demo determinística)

Entradas (veja `exemplo/entrada.json`):

- **Itens a organizar (tarefas de irrigação)** = `20.0`
- **Já organizados** = `5.0`
- **Organizados por semana** = `2.0`
- **Semanas disponíveis** = `8.0`

Saídas:

- **Falta organizar**: `15.0`
- **Necessário por semana**: `1.88`
- **Projeção de organizados**: `20.0`
- **Progresso até aqui (%)**: `25.0`

```console
$ ./bin/ara5911 demo
Rural Irrigation Organizer
{"agent": "ara5911", "name": "Rural Irrigation Organizer", "inputs": [20.0, 5.0, 2.0, 8.0], "result": [15.0, 1.88, 20.0, 25.0]}
$ ./bin/ara5911 calculate 20.0 5.0 2.0 8.0 1
```

![Número principal por ritmo](assets/grafico.svg)

## API

| Route | Description |
|---|---|
| `GET /` | Interface web trilíngue |
| `GET /api/health` | `{"ok":true,"agent":"ara5911","port":59110}` |
| `GET /api/demo` | Demo determinística em JSON |
| `POST /api/calculate` | `{"a":..,"b":..,"c":..,"d":..,"variant":1}` → result JSON |

## Arquitetura

Programa Crystal único: núcleo de cálculo puro, CLI e `HTTP::Server` da stdlib ligado só em `127.0.0.1`. A página trilíngue (EN padrão, PT, ES, preferência salva em `localStorage`) vai embutida no binário; a mesma fórmula roda no navegador, na CLI e em `POST /api/calculate`, e os specs prendem os três aos mesmos números.

## Privacidade

Local e privado: sem conta, sem nuvem, sem telemetria, sem requisições externas. Sua propriedade, culturas, animais e notas nunca saem desta máquina; exportar e importar são arquivos JSON locais sob seu controle.

## Limites honestos

Ferramenta educativa e local: sem contas, sem rastreamento, nada sai deste aparelho e não substitui agrônomo, veterinário ou serviços de emergência, não dá recomendação agronômica ou veterinária personalizada e não promete produtividade nem preço. Manejo animal, pragas, saúde e emergência são só educativos. Irrigação funciona quando lâmina de água, turno de rega e umidade do solo concordam: meça antes de molhar mais e conserte vazamentos antes de comprar bomba maior.

## Testes

`make check` roda `crystal tool format --check`, `crystal spec` (matemática do núcleo com caso conferido à mão, fator de ritmo, validação, limites educativos nos três idiomas, export/import local, página trilíngue, exemplo de acessibilidade - link de pular, foco visível, aria-live, movimento reduzido, texto alternativo - READMEs ligados, gráfico determinístico), a demo, diff do gráfico e build limpo.

## Licença

MIT © 2026 allyxzs. Parte da família ARA (59xx · Campo, Agricultura & Vida Rural).
