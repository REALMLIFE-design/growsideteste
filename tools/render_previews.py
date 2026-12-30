#!/usr/bin/env python3
"""Renderiza miniaturas (PNG) de modelos GLB/GLTF para conferencia visual."""
import io
import json
import math
import os
import struct
import sys

import numpy as np
from PIL import Image, ImageDraw, ImageFont

FMT = {5120: 'b', 5121: 'B', 5122: 'h', 5123: 'H', 5125: 'I', 5126: 'f'}
TAM = {5120: 1, 5121: 1, 5122: 2, 5123: 2, 5125: 4, 5126: 4}
NCOMP = {'SCALAR': 1, 'VEC2': 2, 'VEC3': 3, 'VEC4': 4, 'MAT4': 16}
NORM = {5121: 255.0, 5123: 65535.0}


def carregar(path):
    ext = os.path.splitext(path)[1].lower()
    base = os.path.dirname(path)
    if ext == '.glb':
        data = open(path, 'rb').read()
        jlen = struct.unpack_from('<I', data, 12)[0]
        g = json.loads(data[20:20 + jlen])
        boff = 20 + jlen
        blen = struct.unpack_from('<I', data, boff)[0]
        bins = [data[boff + 8:boff + 8 + blen]]
    else:
        g = json.load(open(path))
        bins = []
        for b in g.get('buffers', []):
            uri = b.get('uri')
            if uri and not uri.startswith('data:'):
                bins.append(open(os.path.join(base, uri.replace('%20', ' ')), 'rb').read())
            else:
                bins.append(b'')
    imagens = {}
    for i, img in enumerate(g.get('images', [])):
        try:
            if 'bufferView' in img:
                bv = g['bufferViews'][img['bufferView']]
                dados = bins[bv.get('buffer', 0)][bv.get('byteOffset', 0):bv.get('byteOffset', 0) + bv['byteLength']]
                im = Image.open(io.BytesIO(dados)).convert('RGB')
                imagens[i] = np.asarray(im, dtype=np.float32) / 255.0
            elif img.get('uri') and not img['uri'].startswith('data:'):
                p = os.path.join(base, img['uri'].replace('%20', ' '))
                if os.path.exists(p):
                    imagens[i] = np.asarray(Image.open(p).convert('RGB'), dtype=np.float32) / 255.0
        except Exception:
            pass
    return g, bins, imagens


def ler_acc(g, bins, i):
    acc = g['accessors'][i]
    bv = g['bufferViews'][acc['bufferView']]
    buf = bins[bv.get('buffer', 0)]
    fmt = FMT[acc['componentType']]
    n = NCOMP[acc['type']]
    off = bv.get('byteOffset', 0) + acc.get('byteOffset', 0)
    stride = bv.get('byteStride', TAM[acc['componentType']] * n)
    cnt = acc['count']
    if stride == TAM[acc['componentType']] * n:
        arr = np.frombuffer(buf, dtype=np.dtype('<' + fmt), count=cnt * n, offset=off)
        arr = arr.reshape(cnt, n)
    else:
        arr = np.array([struct.unpack_from('<' + fmt * n, buf, off + k * stride) for k in range(cnt)])
    arr = arr.astype(np.float32)
    if acc.get('normalized') and acc['componentType'] in NORM:
        arr = arr / NORM[acc['componentType']]
    return arr


def mat4_node(n):
    if 'matrix' in n:
        return np.array(n['matrix'], dtype=np.float32).reshape(4, 4).T
    m = np.eye(4, dtype=np.float32)
    t = n.get('translation', [0, 0, 0])
    r = n.get('rotation', [0, 0, 0, 1])
    s = n.get('scale', [1, 1, 1])
    x, y, z, w = r
    R = np.array([
        [1 - 2 * (y * y + z * z), 2 * (x * y - z * w), 2 * (x * z + y * w)],
        [2 * (x * y + z * w), 1 - 2 * (x * x + z * z), 2 * (y * z - x * w)],
        [2 * (x * z - y * w), 2 * (y * z + x * w), 1 - 2 * (x * x + y * y)]], dtype=np.float32)
    m[:3, :3] = R * np.array(s, dtype=np.float32)
    m[:3, 3] = t
    return m


def coletar_triangulos(path):
    g, bins, imagens = carregar(path)
    tris = []  # (p0,p1,p2, cor0,cor1,cor2, uv0,uv1,uv2, tex)
    nodes = g.get('nodes', [])
    cenas = g.get('scenes', [{'nodes': list(range(len(nodes)))}])
    raizes = []
    for sc in cenas[:1]:
        raizes.extend(sc.get('nodes', []))
    if not raizes:
        raizes = list(range(len(nodes)))
    mats = g.get('materials', [])
    texs = g.get('textures', [])
    pilha = [(r, np.eye(4, dtype=np.float32)) for r in raizes]
    vistos = set()
    while pilha:
        ni, pai = pilha.pop()
        if ni in vistos:
            continue
        vistos.add(ni)
        n = nodes[ni]
        mundo = pai @ mat4_node(n)
        for c in n.get('children', []):
            pilha.append((c, mundo))
        if 'mesh' not in n:
            continue
        for prim in g['meshes'][n['mesh']].get('primitives', []):
            if prim.get('mode', 4) != 4:
                continue
            attrs = prim.get('attributes', {})
            if 'POSITION' not in attrs:
                continue
            pos = ler_acc(g, bins, attrs['POSITION'])
            pos = (pos @ mundo[:3, :3].T) + mundo[:3, 3]
            col = ler_acc(g, bins, attrs['COLOR_0'])[:, :3] if 'COLOR_0' in attrs else None
            uv = ler_acc(g, bins, attrs['TEXCOORD_0']) if 'TEXCOORD_0' in attrs else None
            if 'indices' in prim:
                idx = ler_acc(g, bins, prim['indices']).astype(np.int64).reshape(-1)
            else:
                idx = np.arange(len(pos), dtype=np.int64)
            mat = mats[prim['material']] if 'material' in prim and prim['material'] < len(mats) else {}
            pbr = mat.get('pbrMetallicRoughness', {})
            fator = np.array(pbr.get('baseColorFactor', [1, 1, 1, 1])[:3], dtype=np.float32)
            tex = None
            if 'baseColorTexture' in pbr:
                ti = pbr['baseColorTexture']['index']
                if ti < len(texs):
                    src = texs[ti].get('source')
                    if src in imagens:
                        tex = imagens[src]
            nor = None
            nt = mat.get('normalTexture')
            if nt is not None:
                ni = nt.get('index')
                if ni is not None and ni < len(texs):
                    src = texs[ni].get('source')
                    if src in imagens:
                        nor = imagens[src]
            for t in range(0, len(idx) - 2, 3):
                a, b, c = idx[t], idx[t + 1], idx[t + 2]
                if a == b or b == c or a == c:
                    continue
                tris.append((pos[a], pos[b], pos[c],
                             col[a] if col is not None else None,
                             col[b] if col is not None else None,
                             col[c] if col is not None else None,
                             uv[a] if uv is not None else None,
                             uv[b] if uv is not None else None,
                             uv[c] if uv is not None else None,
                             tex, nor, fator, bool(mat.get('doubleSided', False))))
    return tris


def renderizar(path, size=180, extra=None, rotulo=None, yaw_deg=38.0):
    tris = list(coletar_triangulos(path))
    if extra:
        tris = list(extra) + tris
    return renderizar_tris(tris, rotulo or os.path.basename(path), size, yaw_deg)


def renderizar_tris(tris, nome, size=180, yaw_deg=38.0):
    img = Image.new('RGB', (size, size), (235, 238, 242))
    if not tris:
        ImageDraw.Draw(img).text((6, size // 2), 'VAZIO', fill=(200, 0, 0))
        return img
    todas = np.array([t[0] for t in tris] + [t[1] for t in tris] + [t[2] for t in tris])
    centro = (todas.min(0) + todas.max(0)) / 2.0
    tam = (todas.max(0) - todas.min(0)).max() or 1.0
    yaw = math.radians(yaw_deg)
    pitch = math.radians(28)
    cy, sy = math.cos(yaw), math.sin(yaw)
    cp, sp = math.cos(pitch), math.sin(pitch)
    Ry = np.array([[cy, 0, sy], [0, 1, 0], [-sy, 0, cy]], dtype=np.float32)
    Rx = np.array([[1, 0, 0], [0, cp, -sp], [0, sp, cp]], dtype=np.float32)
    R = Rx @ Ry
    luz = np.array([0.35, 0.8, 0.55], dtype=np.float32)
    luz /= np.linalg.norm(luz)
    escala = (size - 24) / tam
    zbuf = np.full((size, size), -1e9, dtype=np.float32)
    framebuf = np.zeros((size, size, 3), dtype=np.float32)
    framebuf[:] = np.array([235, 238, 242], dtype=np.float32) / 255.0

    for (p0, p1, p2, c0, c1, c2, u0, u1, u2, tex, nor, fator, duas) in tris:
        P = (np.stack([p0, p1, p2]) - centro) @ R.T
        nrm = np.cross(P[1] - P[0], P[2] - P[0])
        ln = np.linalg.norm(nrm)
        if ln < 1e-9:
            continue
        nrm /= ln
        if nrm[2] < 0 and not duas:
            nrm = -nrm
        # tangente para normal map
        Tv = None
        Bv = None
        Nv = nrm.copy()
        if nor is not None and u0 is not None:
            e1 = np.array(p1, dtype=np.float32) - np.array(p0, dtype=np.float32)
            e2 = np.array(p2, dtype=np.float32) - np.array(p0, dtype=np.float32)
            Nm = np.cross(e1, e2)
            lnm = np.linalg.norm(Nm)
            Nm = Nm / lnm if lnm > 1e-9 else np.array([0.0, 1.0, 0.0], dtype=np.float32)
            du1 = float(u1[0] - u0[0]); dv1 = float(u1[1] - u0[1])
            du2 = float(u2[0] - u0[0]); dv2 = float(u2[1] - u0[1])
            det = du1 * dv2 - du2 * dv1
            if abs(det) < 1e-12:
                Tm = np.array([1.0, 0.0, 0.0], dtype=np.float32)
                Bm = np.array([0.0, 0.0, 1.0], dtype=np.float32)
            else:
                Tm = (e1 * dv2 - e2 * dv1) / det
                Bm = (e2 * du1 - e1 * du2) / det
                nT = np.linalg.norm(Tm)
                Tm = Tm / nT if nT > 1e-9 else np.array([1.0, 0.0, 0.0], dtype=np.float32)
                nB = np.linalg.norm(Bm)
                Bm = Bm / nB if nB > 1e-9 else np.array([0.0, 0.0, 1.0], dtype=np.float32)
            Tm = Tm - Nm * float(np.dot(Tm, Nm))
            nT = np.linalg.norm(Tm)
            Tm = Tm / nT if nT > 1e-9 else np.array([1.0, 0.0, 0.0], dtype=np.float32)
            Bm = np.cross(Nm, Tm)
            Tv = R @ Tm
            Bv = R @ Bm
            Nv = R @ Nm
            if Nv[2] < 0 and not duas:
                Nv = -Nv; Tv = -Tv; Bv = -Bv
        if nor is None or u0 is None:
            dif = abs(float(np.dot(nrm, luz))) if duas else max(0.0, float(np.dot(nrm, np.array([0.2, 0.9, 0.4]))))
            sombra_base = 0.45 + 0.55 * max(0.0, min(1.0, dif))
            sombra = sombra_base
        sx = P[:, 0] * escala + size / 2.0
        sy2 = size / 2.0 - P[:, 1] * escala
        sz = P[:, 2]
        x0, x1 = int(max(0, math.floor(sx.min()))), int(min(size - 1, math.ceil(sx.max())))
        y0, y1 = int(max(0, math.floor(sy2.min()))), int(min(size - 1, math.ceil(sy2.max())))
        if x1 < x0 or y1 < y0:
            continue
        xs = np.arange(x0, x1 + 1, dtype=np.float32) + 0.5
        ys = np.arange(y0, y1 + 1, dtype=np.float32) + 0.5
        gx, gy = np.meshgrid(xs, ys)
        den = (sy2[1] - sy2[2]) * (sx[0] - sx[2]) + (sx[2] - sx[1]) * (sy2[0] - sy2[2])
        if abs(den) < 1e-9:
            continue
        w0 = ((sy2[1] - sy2[2]) * (gx - sx[2]) + (sx[2] - sx[1]) * (gy - sy2[2])) / den
        w1 = ((sy2[2] - sy2[0]) * (gx - sx[2]) + (sx[0] - sx[2]) * (gy - sy2[2])) / den
        w2 = 1.0 - w0 - w1
        dentro = (w0 >= -1e-4) & (w1 >= -1e-4) & (w2 >= -1e-4)
        if not dentro.any():
            continue
        zc = w0 * sz[0] + w1 * sz[1] + w2 * sz[2]
        sub_z = zbuf[y0:y1 + 1, x0:x1 + 1]
        vis = dentro & (zc > sub_z)
        if not vis.any():
            continue
        if tex is not None and u0 is not None:
            u = w0 * u0[0] + w1 * u1[0] + w2 * u2[0]
            v = w0 * u0[1] + w1 * u1[1] + w2 * u2[1]
            h, w = tex.shape[:2]
            ui = np.clip((u % 1.0) * (w - 1), 0, w - 1).astype(np.int32)
            vi = np.clip((v % 1.0) * (h - 1), 0, h - 1).astype(np.int32)
            cor = tex[vi, ui] * fator
        else:
            if c0 is not None:
                cc = (w0[..., None] * c0 + w1[..., None] * c1 + w2[..., None] * c2)
                cor = cc * fator
            else:
                cor = np.ones((gx.shape[0], gx.shape[1], 3), dtype=np.float32) * fator * 0.75
        if nor is not None and u0 is not None and Tv is not None:
            hh, ww = nor.shape[:2]
            u = w0 * u0[0] + w1 * u1[0] + w2 * u2[0]
            v = w0 * u0[1] + w1 * u1[1] + w2 * u2[1]
            ui_n = np.clip((u % 1.0) * (ww - 1), 0, ww - 1).astype(np.int32)
            vi_n = np.clip((v % 1.0) * (hh - 1), 0, hh - 1).astype(np.int32)
            nmap = nor[vi_n, ui_n].astype(np.float32)
            nx = 2.0 * nmap[..., 0] - 1.0
            ny = 2.0 * nmap[..., 1] - 1.0
            nz = 2.0 * nmap[..., 2] - 1.0
            nvx = Tv[0] * nx + Bv[0] * ny + Nv[0] * nz
            nvy = Tv[1] * nx + Bv[1] * ny + Nv[1] * nz
            nvz = Tv[2] * nx + Bv[2] * ny + Nv[2] * nz
            nln = np.sqrt(nvx * nvx + nvy * nvy + nvz * nvz) + 1e-9
            nvx = nvx / nln; nvy = nvy / nln; nvz = nvz / nln
            if duas:
                dif_arr = np.abs(nvx * luz[0] + nvy * luz[1] + nvz * luz[2])
            else:
                dif_arr = np.clip(nvx * luz[0] + nvy * luz[1] + nvz * luz[2], 0.0, None)
            sombra = (0.45 + 0.55 * np.clip(dif_arr, 0.0, 1.0))[:, :, None]
        cor = np.clip(cor * sombra, 0, 1)
        sub_fb = framebuf[y0:y1 + 1, x0:x1 + 1]
        sub_z[vis] = zc[vis]
        sub_fb[vis] = cor[vis]
    img = Image.fromarray((np.clip(framebuf, 0, 1) * 255).astype(np.uint8))
    d = ImageDraw.Draw(img)
    d.rectangle([0, size - 14, size, size], fill=(30, 34, 40))
    d.text((3, size - 13), nome[:26], fill=(240, 240, 240))
    return img


def folha(itens, destino, cols=8, size=180):
    if not itens:
        return
    rows = (len(itens) + cols - 1) // cols
    sheet = Image.new('RGB', (cols * size, rows * size), (255, 255, 255))
    for i, (img, _) in enumerate(itens):
        sheet.paste(img, ((i % cols) * size, (i // cols) * size))
    os.makedirs(os.path.dirname(destino), exist_ok=True)
    sheet.save(destino)
    print('sheet', destino, sheet.size, len(itens))


def main():
    modo = sys.argv[1]
    if modo == 'folha':
        destino = sys.argv[2]
        cols = int(sys.argv[3])
        size = int(sys.argv[4])
        itens = []
        for p in sys.argv[5:]:
            itens.append((renderizar(p, size), p))
        folha(itens, destino, cols, size)
    elif modo == 'comparar':
        # pares antes depois
        destino = sys.argv[2]
        size = int(sys.argv[3])
        itens = []
        for i in range(4, len(sys.argv), 2):
            itens.append((renderizar(sys.argv[i], size), sys.argv[i]))
            itens.append((renderizar(sys.argv[i + 1], size), sys.argv[i + 1]))
        folha(itens, destino, 2, size)
    elif modo == 'um':
        img = renderizar(sys.argv[2], int(sys.argv[3]) if len(sys.argv) > 3 else 300)
        img.save(sys.argv[4] if len(sys.argv) > 4 else '/tmp/modelo.png')
    elif modo == 'vitrine':
        # modelo vestido no manequim do jogador: vitrine saida.png tamanho cols arquivo...
        destino = sys.argv[2]
        size = int(sys.argv[3])
        cols = int(sys.argv[4])
        yaw_deg = 38.0
        arqs = sys.argv[5:]
        if arqs and arqs[0].startswith('yaw='):
            yaw_deg = float(arqs[0][4:])
            arqs = arqs[1:]
        sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
        import corrige_modelos_3d as cm
        m = cm.Mesh()
        cm.build_mannequin(m)
        manequim_path = '/tmp/_manequim_growside.glb'
        m.save(manequim_path, 'manequim')
        corpo = coletar_triangulos(manequim_path)
        itens = []
        for p in arqs:
            img = renderizar(p, size, extra=corpo, rotulo=os.path.basename(p), yaw_deg=yaw_deg)
            itens.append((img, p))
        folha(itens, destino, cols, size)


if __name__ == '__main__':
    main()
