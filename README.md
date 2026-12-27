# Pokémon: Two Strikes

Hackrom en castellano sobre Pokémon Amarillo (USA), en desarrollo.

Eres el científico que ayudó a Giovanni a crear a Mewtwo, y recorres Kanto
para arreglarlo mientras Rojo vive su propia aventura. La trama completa está
en [two-strikes/trama.md](two-strikes/trama.md) (contiene destripes).

## Estado: v0.2, primera demo jugable

- Arranque propio en **Guyana**: cabaña, selva con palmeras y barca a Carmín.
- **Ciudad Carmín** reescrita entera, muelle con la camioneta, el depósito y
  combate contra dos reclutas del Team Rocket.
- **Ruta 6** y **Ruta 11** con sus entrenadores, y la **Cueva Diglett**, donde
  acaba la demo.
- Protagonista con sprites propios. Empiezas con Psyduck; Scyther te espera.
- Sin cambio gratuito de Pokémon entre rival y rival.
- Juego en castellano, con los 27 Pokémon de Johto.

Hay secretos. No están apuntados en ningún sitio.

## Jugar

Este repositorio no incluye ninguna ROM. Necesitas tu propia copia de
Pokémon Amarillo (USA), SHA-1 `cc7d03262ebfaf2f06772c1a480c7d9d5f4a38e1`.

1. Aplica `two-strikes/parches/two-strikes-v0.2.bps` sobre esa ROM.
2. Empieza una **partida nueva**. Los guardados de versiones anteriores no
   sirven.

Los parches `amarillo-es.bps` (solo traducción) y `amarillo-johto.bps`, con su
partida de pruebas en `two-strikes/guardado/`, se conservan como versiones
anteriores.

## Compilar

Con RGBDS 1.0.5 (ver [INSTALL.md](INSTALL.md)):

```
make pokeyellow.gbc
```

## Créditos

Basado en [pret/pokeyellow](https://github.com/pret/pokeyellow); su README
original está en [README-pret.md](README-pret.md).

Proyecto de aficionados sin ánimo de lucro, no afiliado a Nintendo,
Game Freak ni The Pokémon Company, propietarios de Pokémon y de sus gráficos
y textos.
