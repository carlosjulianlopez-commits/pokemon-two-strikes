# Pokémon: Two Strikes

Hackrom en castellano sobre Pokémon Amarillo (USA), en desarrollo.

Eres el científico que ayudó a Giovanni a crear a Mewtwo, y recorres Kanto
para arreglarlo mientras Rojo vive su propia aventura. La trama completa está
en [two-strikes/trama.md](two-strikes/trama.md) (contiene destripes).

## Estado

Hecho:

- Juego traducido al castellano.
- 27 Pokémon de Johto, con sprites de Oro (frente y espalda) en los 178.
- Tipos Siniestro y Acero.
- Encuentros de prueba en orden en la Ruta 1.

Pendiente: la historia nueva (todavía no está en el juego).

## Jugar

Este repositorio no incluye ninguna ROM. Necesitas tu propia copia de
Pokémon Amarillo (USA), SHA-1 `cc7d03262ebfaf2f06772c1a480c7d9d5f4a38e1`.

1. Aplica `two-strikes/parches/amarillo-johto.bps` sobre esa ROM.
2. Para la partida de pruebas, copia `two-strikes/guardado/amarillo-johto.sav`
   junto a la ROM, con el mismo nombre.

`amarillo-es.bps` es la versión anterior, solo traducida.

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
