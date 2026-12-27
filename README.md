# Pokémon: Two Strikes

Hackrom en castellano sobre Pokémon Amarillo (USA), en desarrollo.

Eres el científico que ayudó a Giovanni a crear a Mewtwo, y recorres Kanto
para arreglarlo mientras Rojo vive su propia aventura. La trama completa está
en [two-strikes/trama.md](two-strikes/trama.md) (contiene destripes).

## Estado: v0.3, demo hasta el Monte Moon

- Pantalla de título propia.
- **Guyana**, **Ciudad Carmín**, **Ruta 6**, **Ruta 11** y **Cueva Diglett**.
- **Ruta 2**, **Bosque Verde** y **Ciudad Plateada**: primera medalla y primer
  combate contra Azul.
- **Ruta 3** y entrada del **Monte Moon**, donde acaba la demo.
- Una rareza entre los Pokémon salvajes de cada ruta.
- Protagonista con sprites propios. Difícil, sin cambio gratuito de Pokémon.
- Juego en castellano, con los 27 Pokémon de Johto.

Hay secretos.

## Jugar

Este repositorio no incluye ninguna ROM. Necesitas tu propia copia de
Pokémon Amarillo (USA), SHA-1 `cc7d03262ebfaf2f06772c1a480c7d9d5f4a38e1`.

1. Pon en una misma carpeta tu ROM, `two-strikes/aplicar-v0.3.py` y
   `two-strikes/parches/two-strikes-v0.3.bps`.
2. Ejecuta `python3 aplicar-v0.3.py`.
3. Empieza una **partida nueva**. Los guardados de versiones anteriores no
   sirven.

Cómo instalarlo en un iPhone y el recorrido completo:
[two-strikes/guia-v0.3.md](two-strikes/guia-v0.3.md) (contiene destripes).

![Capturas](two-strikes/capturas/v0.3.png)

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
