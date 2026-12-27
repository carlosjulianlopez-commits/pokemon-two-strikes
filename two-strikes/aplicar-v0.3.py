#!/usr/bin/env python3
"""Crea two-strikes-v0.3.gbc a partir de tu Pokémon Amarillo (USA) y el parche .bps.
Pon este archivo, el parche y tu ROM (suelta o en .zip) en la misma carpeta."""
import glob, hashlib, os, sys, zipfile, zlib

SHA1_ROM = 'cc7d03262ebfaf2f06772c1a480c7d9d5f4a38e1'
PARCHE = 'two-strikes-v0.3.bps'
os.chdir(os.path.dirname(os.path.abspath(__file__)))

def buscar_rom():
    for nombre in sorted(glob.glob('*')):
        ext = nombre.lower().rsplit('.', 1)[-1]
        if ext in ('gb', 'gbc'):
            datos = open(nombre, 'rb').read()
            if hashlib.sha1(datos).hexdigest() == SHA1_ROM:
                return nombre, datos
        elif ext == 'zip':
            try:
                with zipfile.ZipFile(nombre) as z:
                    for i in z.infolist():
                        if i.filename.lower().endswith(('.gb', '.gbc')) and i.file_size == 1048576:
                            datos = z.read(i)
                            if hashlib.sha1(datos).hexdigest() == SHA1_ROM:
                                return nombre, datos
            except zipfile.BadZipFile:
                pass
    sys.exit('No encuentro tu Pokémon Amarillo (USA) en esta carpeta.')

def aplicar(src, p):
    if p[:4] != b'BPS1' or zlib.crc32(p[:-4]) != int.from_bytes(p[-4:], 'little'):
        sys.exit('El parche está dañado: descárgalo otra vez.')
    pos = 4
    def num():
        nonlocal pos
        n, peso = 0, 1
        while True:
            x = p[pos]; pos += 1
            n += (x & 0x7f) * peso
            if x & 0x80:
                return n
            peso <<= 7
            n += peso
    num()
    total = num()
    meta = num()
    pos += meta
    out = bytearray()
    s = t = 0
    while pos < len(p) - 12:
        d = num()
        modo, largo = d & 3, (d >> 2) + 1
        if modo == 0:
            out += src[len(out):len(out) + largo]
        elif modo == 1:
            out += p[pos:pos + largo]; pos += largo
        else:
            r = num()
            salto = -(r >> 1) if r & 1 else r >> 1
            if modo == 2:
                s += salto
                out += src[s:s + largo]; s += largo
            else:
                t += salto
                for _ in range(largo):
                    out.append(out[t]); t += 1
    if len(out) != total or zlib.crc32(out) != int.from_bytes(p[-8:-4], 'little'):
        sys.exit('El parche no se ha aplicado bien.')
    return bytes(out)

if not os.path.exists(PARCHE):
    sys.exit('Falta ' + PARCHE + ' en esta carpeta.')
nombre, rom = buscar_rom()
open('two-strikes-v0.3.gbc', 'wb').write(aplicar(rom, open(PARCHE, 'rb').read()))
print('ROM original:', nombre)
print('Creado two-strikes-v0.3.gbc. A jugar.')
