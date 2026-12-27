# 📚 ARA 5439 · Curador · Leitura em Família

[![CI](https://github.com/allyxzs/ara5439/actions/workflows/ci.yml/badge.svg)](https://github.com/allyxzs/ara5439/actions/workflows/ci.yml)
[![Pages](https://github.com/allyxzs/ara5439/actions/workflows/pages.yml/badge.svg)](https://allyxzs.github.io/ara5439/)
![Crystal](https://img.shields.io/badge/Crystal-core-000000?logo=crystal)
![License](https://img.shields.io/badge/license-MIT-green)

[English](README.md) · [Português](README.pt-BR.md) · [Español](README.es.md) · [Live page](https://allyxzs.github.io/ara5439/)

## Sobre
Agent local-first e trilíngue para **Leitura em Família** no papel de **Curador**. Explore tradições, etiqueta e ideias econômicas.

- 📚 Mapa de leitura em família
- 📚 Diário de leitura em família
- 📚 Perguntas sobre leitura em família
- 📚 Próximos passos em leitura em família

## Print
![ARA 5439 screenshot](docs/screenshot.png)

## Demonstração
![ARA 5439 demo](docs/demo.gif)

## Como usar
Abra a página ao vivo, escolha English, Português ou Español (a escolha fica salva) e use as ferramentas da página. Suas entradas são salvas automaticamente neste navegador.

## Privacidade e limites
Tudo roda localmente: os dados ficam no seu navegador (localStorage), sem contas e sem rastreamento. Nenhum dado de crianças sai deste aparelho; conteúdo educativo seguindo segurança infantil.

## Desenvolvimento
Crystal is the primary language: the tested core lives in `src/ara5439.cr` with specs in `spec/ara5439_spec.cr`; `index.html` is the local-first web interface mirroring that logic.

```sh
crystal spec
node tests/run.mjs
```
