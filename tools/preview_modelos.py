#!/usr/bin/env python3
"""Renderizador simples em software para conferir os modelos gerados (PNG).

Uso: python3 tools/preview_modelos.py [nomes...]
Le os modelos do catalogo (tools/gera_modelos_detalhados.py) e salva em previews/.
"""
import math
import os
import sys
import zlib
import struct

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(ROOT, 'tools'))
from modelos_detalhados import TEXTURE_PATTERNS, _tex_pixel, _png

PREV = os.path.join(ROOT, 'previews')
W = H = 420


def _pad(j):
    return j


def _rot(yaw, pitch):
    cy, sy = math.cos(yaw), math.sin(yaw)
    cp, sp = math.cos(pitch), math.sin(pitch)
    def R(p):
        x, y, z = p
        x1 = x * cy + z * sy
        z1 = -x * sy + z * cy
        y2 = y * cp - z1 * sp
        z2 = y * sp + z1 * cp
        return (x1, y2, z2)
    return R


def _norm(v):
    l = math.sqrt(sum(k * k for k in v)) or 1.0
    return (v[0] / l, v[1] / l, v[2] / l)


def render(mesh, size=W, hsize=H, yaw=0.62, pitch=0.42, zoom=1.0):
    R = _rot(yaw, pitch)
    # projeta todas as vertices
    pts = []
    for key, g in mesh.groups.items():
        for p in g['p']:
            pts.append(R(p))
    xs = [p[0] for p in pts]; ys = [p[1] for p in pts]
    cx = (min(xs) + max(xs)) / 2.0
    cy = (min(ys) + max(ys)) / 2.0
    ex = max(max(xs) - min(xs), max(ys) - min(ys), 0.3)
    scale = size * 0.82 / ex * zoom
    cxw = size / 2.0 - cx * scale
    cyw = hsize / 2.0 + cy * scale + hsize * 0.06

    # buffer
    fb = bytearray()
    bg_top = (26, 32, 44); bg_bot = (58, 68, 86)
    for y in range(hsize):
        t = y / max(1, hsize - 1)
        c = bytes(int(bg_top[i] + (bg_bot[i] - bg_top[i]) * t) for i in range(3))
        fb += c * size
    fb = bytearray(fb)
    zb = [-1e9] * (size * hsize)
    light = _norm((0.35, 0.75, 0.55))
    light2 = _norm((-0.6, 0.3, 0.2))

    for key, g in mesh.groups.items():
        pattern = TEXTURE_PATTERNS.get(key, 'stucco')
        emis = 0.85 if key == 'neon' else 0.0
        pos = g['p']; nrm = g['n']; uv = g['uv']; col = g['c']; idx = g['i']
        proj = []
        for p in pos:
            q = R(p)
            proj.append((q[0] * scale + cxw, cyw - q[1] * scale, q[2]))
        rn = [R(n) for n in nrm]
        for t in range(0, len(idx), 3):
            ia, ib, ic = idx[t], idx[t + 1], idx[t + 2]
            ax, ay, az = proj[ia]; bx, by, bz = proj[ib]; cxp, cyp, czp = proj[ic]
            # backface (normais para camera: z maior = mais perto)
            # area em tela
            area = (bx - ax) * (cyp - ay) - (by - ay) * (cxp - ax)
            if abs(area) < 1e-6:
                continue
            nx, ny, nz = _norm(((rn[ia][0] + rn[ib][0] + rn[ic][0]) / 3,
                                (rn[ia][1] + rn[ib][1] + rn[ic][1]) / 3,
                                (rn[ia][2] + rn[ib][2] + rn[ic][2]) / 3))
            if nz < -0.05:
                continue
            ndl = max(0.0, nx * light[0] + ny * light[1] + nz * light[2])
            ndl2 = max(0.0, nx * light2[0] + ny * light2[1] + nz * light2[2])
            lit = 0.38 + 0.62 * ndl + 0.16 * ndl2
            minx = max(0, int(min(ax, bx, cxp)))
            maxx = min(size - 1, int(max(ax, bx, cxp)) + 1)
            miny = max(0, int(min(ay, by, cyp)))
            maxy = min(hsize - 1, int(max(ay, by, cyp)) + 1)
            if minx > maxx or miny > maxy:
                continue
            inv = 1.0 / area
            for yy in range(miny, maxy + 1):
                py = yy + 0.5
                for xx in range(minx, maxx + 1):
                    px = xx + 0.5
                    w0 = ((bx - px) * (cyp - py) - (by - py) * (cxp - px)) * inv
                    w1 = ((cxp - px) * (ay - py) - (cyp - py) * (ax - px)) * inv
                    w2 = 1.0 - w0 - w1
                    if w0 < 0 or w1 < 0 or w2 < 0:
                        continue
                    z = w0 * az + w1 * bz + w2 * czp
                    o = yy * size + xx
                    if z <= zb[o]:
                        continue
                    zb[o] = z
                    uu = w0 * uv[ia][0] + w1 * uv[ib][0] + w2 * uv[ic][0]
                    vv = w0 * uv[ia][1] + w1 * uv[ib][1] + w2 * uv[ic][1]
                    tx = _tex_pixel(pattern, uu % 1.0, vv % 1.0)
                    cr = w0 * col[ia][0] + w1 * col[ib][0] + w2 * col[ic][0]
                    cg = w0 * col[ia][1] + w1 * col[ib][1] + w2 * col[ic][1]
                    cb = w0 * col[ia][2] + w1 * col[ib][2] + w2 * col[ic][2]
                    k = lit * tx
                    if emis:
                        k = max(k, 0.9)
                    r = min(255, int(255 * cr * k * 1.08))
                    gg = min(255, int(255 * cg * k * 1.08))
                    b = min(255, int(255 * cb * k * 1.08))
                    fb[o * 3] = r; fb[o * 3 + 1] = gg; fb[o * 3 + 2] = b
    rows = [fb[y * size * 3:(y + 1) * size * 3] for y in range(hsize)]
    return rows


def montagem(itens, cols, nome, cell=380, titulo=True):
    """itens: lista de (nome_curto, mesh)."""
    rows_n = (len(itens) + cols - 1) // cols
    Wm, Hm = cols * cell, rows_n * cell
    canvas = bytearray([28, 34, 46] * (Wm * Hm))
    for i, (rotulo, mesh) in enumerate(itens):
        img = render(mesh, cell, cell)
        ox = (i % cols) * cell
        oy = (i // cols) * cell
        for y in range(cell):
            src = img[y]
            dst = (oy + y) * Wm * 3 + ox * 3
            canvas[dst:dst + cell * 3] = src
    os.makedirs(PREV, exist_ok=True)
    path = os.path.join(PREV, nome + '.png')
    _png(path, Wm, Hm, [bytes(canvas[y * Wm * 3:(y + 1) * Wm * 3]) for y in range(Hm)])
    return path


def main():
    import gera_modelos_detalhados as g
    M = g.MODELOS
    grupos = {
        'casas': ['casinha_colorida', 'casinha_varanda', 'american/colonial_victoria', 'american/cottage_varanda',
                  'american/house_garagem', 'american/trailer_double', 'colonial', 'ranch'],
        'lojas': ['urban_details/bodega', 'comercio/supermarket', 'comercio/lanchonete', 'comercio/farmacia',
                  'comercio/laundry', 'comercio/post_office', 'urban_details/loteria', 'urban_details/neon_24h'],
        'especiais': ['bank', 'comercio/gas_station', 'urban_details/abandoned_building', 'banheiro_publico',
                      'banco_publico' if 'banco_publico' in M else 'guiche_atendimento', 'fonte_publica',
                      'urban_details/bank_atm', 'urban_details/hot_dog_vendor'],
        'veiculos': ['veiculos/pickup', 'veiculos/pickup_conversivel', 'veiculos/van', 'veiculos/van_carga',
                     'veiculos/conversivel', 'veiculos/carro_antigo', 'veiculos/harley', 'veiculos/carrinho_antigo'],
        'rua': ['arvore/fruitaria', 'arvore/outono_avancado', 'palmeira', 'sinalizacao/semaforo',
                'sinalizacao/stop_sign', 'sinalizacao/direction_sign', 'urban_details/lamp_post_full',
                'urban_details/park_bench', 'urban_details/phone_booth', 'urban_details/fire_escape',
                'urban_details/neon_sign', 'calcada/calcada_intertravada'],
        'extras': ['urban_details/mailbox_glb', 'cerca/cerca_extendida', 'canteiro_flores', 'grama',
                   'agricultura/enxada_ouro', 'agricultura/regador_grande', 'urban_details/trash_can_street',
                   'painel_info'],
        'roupas': ['roupas/boné_joker', 'roupas/cabelo_connor', 'roupas/cabelo_dylan', 'roupas/cabelo_levi',
                   'roupas/jaqueta_coringa', 'roupas/óculos_joker'],
    }
    alvos = sys.argv[1:]
    for nome, chaves in grupos.items():
        if alvos and nome not in alvos:
            continue
        itens = []
        for k in chaves:
            if k in M and M[k][0] is not None:
                itens.append((k, M[k][0]()))
        cols = 4 if len(itens) > 6 else 3
        p = montagem(itens, cols, 'modelos_' + nome, cell=380)
        print('ok', p, len(itens))


if __name__ == '__main__':
    main()
