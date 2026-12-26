"""Biblioteca do gerador de modelos detalhados do GROWSIDE.

- Geometria suave: caixas com quinas arredondadas (normais suaves), cilindros e
  esferas com normais suaves e mais segmentos, telhado com fiadas de telha.
- Texturas procedurais tileaveis 256x256 em Textures/generated/models/*.png.
- Exporta GLB 2.0 com multiplos materiais e texturas embutidas.
- Escreve materiais .tres usando shaders/model_surface.gdshader.
"""
import json
import math
import os
import struct
import zlib

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
MODELS = os.path.join(ROOT, 'Models')
TEXDIR = os.path.join(ROOT, 'Textures', 'generated', 'models')
MATDIR = os.path.join(ROOT, 'Materials')
SHADER = 'res://shaders/model_surface.gdshader'
TEX_SIZE = 256

# ---------------------------------------------------------------- texturas

def _hash2(x, y, seed=0):
    n = math.sin(x * 127.1 + y * 311.7 + seed * 74.7) * 43758.5453
    return n - math.floor(n)


def _vnoise(x, y, seed=0):
    xi, yi = math.floor(x), math.floor(y)
    xf, yf = x - xi, y - yi
    a = _hash2(xi, yi, seed)
    b = _hash2(xi + 1, yi, seed)
    c = _hash2(xi, yi + 1, seed)
    d = _hash2(xi + 1, yi + 1, seed)
    u = xf * xf * (3 - 2 * xf)
    v = yf * yf * (3 - 2 * yf)
    return a + (b - a) * u + (c - a) * v + (a - b - c + d) * u * v


def _tile_noise(u, v, fx, fy, seed=0):
    """Ruido periodico em [0,1)^2 (tileavel)."""
    fx = max(1, int(fx))
    fy = max(1, int(fy))
    a = u * fx
    b = v * fy
    ia, ib = int(math.floor(a)) % fx, int(math.floor(b)) % fy
    fa, fb = a - math.floor(a), b - math.floor(b)
    def h(i, j):
        return _hash2(i % fx, j % fy, seed)
    ia2, ib2 = (ia + 1) % fx, (ib + 1) % fy
    n00, n10, n01, n11 = h(ia, ib), h(ia2, ib), h(ia, ib2), h(ia2, ib2)
    sa = fa * fa * (3 - 2 * fa)
    sb = fb * fb * (3 - 2 * fb)
    return n00 + (n10 - n00) * sa + (n01 - n00) * sb + (n00 - n10 - n01 + n11) * sa * sb


def _fbm(u, v, fx, fy, layers=3, seed=0):
    s = 0.0
    amp = 1.0
    tot = 0.0
    for k in range(layers):
        s += amp * _tile_noise(u, v, fx << k, fy << k, seed + k * 13)
        tot += amp
        amp *= 0.5
    return s / tot


def _png(path, w, h, rows):
    raw = b''.join(b'\x00' + bytes(r) for r in rows)
    def chunk(tag, data):
        c = struct.pack('>I', len(data)) + tag + data
        return c + struct.pack('>I', zlib.crc32(tag + data) & 0xffffffff)
    out = b'\x89PNG\r\n\x1a\n'
    out += chunk(b'IHDR', struct.pack('>IIBBBBB', w, h, 8, 2, 0, 0, 0))
    out += chunk(b'IDAT', zlib.compress(raw, 9))
    out += chunk(b'IEND', b'')
    with open(path, 'wb') as f:
        f.write(out)


TEXTURE_PATTERNS = {
    'wall': 'stucco', 'brick': 'brick', 'wood': 'wood', 'roof': 'roof',
    'metal': 'metal', 'asphalt': 'asphalt', 'concrete': 'concrete',
    'sidewalk': 'sidewalk', 'foliage': 'foliage', 'fabric': 'fabric',
    'hair': 'hair', 'neon': 'neon', 'glass': 'glass',
}


def _tex_pixel(kind, u, v):
    if kind == 'stucco':
        blot = (_fbm(u, v, 3, 3, 3, 7) - 0.5) * 0.16
        trowel = math.sin((u * 3.0 + _tile_noise(u, v, 6, 6, 3) * 1.6 + v) * math.pi * 2) * 0.025
        speck = (_tile_noise(u, v, 72, 72, 11) - 0.5) * 0.07
        grain = (_tile_noise(u, v, 160, 160, 17) - 0.5) * 0.035
        crack = abs(_tile_noise(u, v, 5, 5, 23) - 0.5)
        crack = 0.1 * max(0.0, 1.0 - crack * 42.0)
        return 0.87 + blot + trowel + speck + grain - crack
    if kind == 'brick':
        rows, cols = 14, 6
        rv = v * rows
        row = int(math.floor(rv)) % rows
        fy = rv - math.floor(rv)
        off = 0.5 if row % 2 else 0.0
        bu = u * cols + off
        col = int(math.floor(bu)) % cols
        fx = bu - math.floor(bu)
        mortar = fx < 0.04 or fx > 0.96 or fy < 0.11 or fy > 0.89
        if mortar:
            return 0.52 + (_tile_noise(u, v, 60, 60, 3) - 0.5) * 0.1
        edge = min(fx - 0.04, 0.96 - fx, (fy - 0.11) * 0.42, (0.89 - fy) * 0.42)
        face = min(1.0, edge / 0.05)
        tone = 0.64 + _hash2(col, row, 3) * 0.24
        pits = (_tile_noise(u, v, 96, 96, 5) - 0.5) * 0.12
        mott = (_fbm(u, v, 5, 5, 2, 8) - 0.5) * 0.12
        base = tone + pits + mott
        return 0.5 + (base - 0.5) * (0.42 + 0.58 * face)
    if kind == 'wood':
        planks = 6
        pu = u * planks
        plank = int(math.floor(pu)) % planks
        px = pu - math.floor(pu)
        seam = px < 0.04 or px > 0.96
        if seam:
            return 0.42 + (_tile_noise(u, v, 40, 10, 2) - 0.5) * 0.08
        wave = _tile_noise(u, v, 24, 3, 2)
        grain = math.sin((u * planks * 5.0 + wave * 3.2 + v * 2.0) * math.pi * 2) * 0.04
        fine = (_tile_noise(u, v, 120, 6, 4) - 0.5) * 0.09
        tone = 0.7 + _hash2(plank, 0, 4) * 0.14
        edge = min(px - 0.04, 0.96 - px)
        bevel = (min(1.0, edge / 0.05) - 0.5) * 0.14
        return tone + grain + fine + bevel
    if kind == 'roof':
        rows, cols = 10, 8
        rv = v * rows
        row = int(math.floor(rv)) % rows
        fy = rv - math.floor(rv)
        off = 0.5 if row % 2 else 0.0
        bu = u * cols + off
        col = int(math.floor(bu)) % cols
        fx = bu - math.floor(bu)
        if fy > 0.88:
            return 0.4
        if fx < 0.055 or fx > 0.945:
            return 0.48
        grad = 0.95 - 0.28 * fy
        tone = 0.72 + _hash2(col, row, 6) * 0.2
        curve = 0.07 * math.cos((fx - 0.5) * math.pi)
        noise = (_tile_noise(u, v, 80, 80, 5) - 0.5) * 0.07
        return grad * tone + curve * 0.5 + noise
    if kind == 'metal':
        cu = (u * 4.0) % 1.0
        cv = (v * 3.0) % 1.0
        if cu < 0.035 or cv < 0.025:
            return 0.42
        du = min(abs(cu - 0.09), abs(cu - 0.91))
        dv = min(abs(cv - 0.08), abs(cv - 0.92))
        if du < 0.022 and dv < 0.035:
            return 0.72
        brush = (_tile_noise(u, v, 8, 160, 5) - 0.5) * 0.1
        sheet = (_fbm(u, v, 3, 3, 3, 9) - 0.5) * 0.12
        rust = max(0.0, _fbm(u, v, 4, 4, 3, 21) - 0.6) * 1.6
        return 0.84 + brush + sheet - rust * 0.22
    if kind == 'asphalt':
        aggr = (_tile_noise(u, v, 128, 128, 9) - 0.5) * 0.2
        coarse = (_tile_noise(u, v, 40, 40, 3) - 0.5) * 0.14
        patch = (_fbm(u, v, 3, 3, 3, 15) - 0.5) * 0.14
        cr = abs(_fbm(u, v, 4, 4, 2, 33) - 0.5)
        crack = 0.2 * max(0.0, 1.0 - cr * 30.0)
        return 0.64 + aggr + coarse + patch - crack
    if kind == 'concrete':
        if (u * 2.0) % 1.0 < 0.018 or (v * 2.0) % 1.0 < 0.018:
            return 0.58
        stain = (_fbm(u, v, 4, 4, 4, 11) - 0.5) * 0.2
        speck = (_tile_noise(u, v, 140, 140, 13) - 0.5) * 0.08
        pores = max(0.0, 0.35 - _tile_noise(u, v, 90, 90, 31)) * 0.5
        return 0.82 + stain + speck - pores
    if kind == 'sidewalk':
        rows, cols = 6, 5
        rv = v * rows
        row = int(math.floor(rv)) % rows
        fy = rv - math.floor(rv)
        bu = u * cols + (0.5 if row % 2 else 0.0)
        col = int(math.floor(bu)) % cols
        fx = bu - math.floor(bu)
        if fx < 0.035 or fx > 0.965 or fy < 0.035 or fy > 0.965:
            return 0.5
        edge = min(fx - 0.035, 0.965 - fx, fy - 0.035, 0.965 - fy)
        bev = (min(1.0, edge / 0.05) - 0.5) * 0.16
        tone = 0.8 + _hash2(col, row, 13) * 0.1
        speck = (_tile_noise(u, v, 110, 110, 15) - 0.5) * 0.07
        stain = (_fbm(u, v, 4, 4, 2, 17) - 0.5) * 0.1
        return tone + bev + speck + stain
    if kind == 'foliage':
        a = _tile_noise(u, v, 20, 20, 3)
        b = _tile_noise(u, v, 44, 44, 5)
        c = _tile_noise(u, v, 90, 90, 7)
        leaf = a * 0.45 + b * 0.35 + c * 0.2
        veins = 1.0 - abs(2.0 * b - 1.0)
        return 0.45 + leaf * 0.42 + veins * 0.14
    if kind == 'fabric':
        weave = math.sin((u + v) * math.pi * 2 * 48) * 0.03 + math.sin((u - v) * math.pi * 2 * 48) * 0.03
        wrinkle = (_fbm(u, v, 5, 5, 3, 5) - 0.5) * 0.14
        fuzz = (_tile_noise(u, v, 120, 120, 7) - 0.5) * 0.05
        return 0.84 + weave + wrinkle + fuzz
    if kind == 'hair':
        strands = math.sin((u * 36.0 + math.sin(v * math.pi * 2 * 3) * 0.9) * math.pi * 2) * 0.07
        clump = (_tile_noise(u, v, 30, 6, 3) - 0.5) * 0.18
        fine = (_tile_noise(u, v, 90, 8, 5) - 0.5) * 0.08
        return 0.76 + strands + clump + fine
    if kind == 'neon':
        grid = (u * 6.0) % 1.0 < 0.045 or (v * 6.0) % 1.0 < 0.045
        if grid:
            return 0.92
        return 0.42 + (_tile_noise(u, v, 4, 4, 15) - 0.5) * 0.12 + (_tile_noise(u, v, 30, 30, 17) - 0.5) * 0.05
    if kind == 'glass':
        refl = 0.1 * math.sin((u * 2.0 + v * 3.0) * math.pi * 2)
        streak = 0.06 * math.sin((u * 5.0 - v * 2.0) * math.pi * 2)
        n = (_tile_noise(u, v, 24, 24, 19) - 0.5) * 0.04
        return 0.84 + refl + streak + n
    return 0.85


def gerar_texturas():
    os.makedirs(TEXDIR, exist_ok=True)
    for kind, pattern in sorted(TEXTURE_PATTERNS.items()):
        path = os.path.join(TEXDIR, kind + '.png')
        w = h = TEX_SIZE
        rows = []
        for y in range(h):
            v = y / h
            row = bytearray()
            for x in range(w):
                u = x / w
                val = max(0.0, min(1.0, _tex_pixel(pattern, u, v)))
                b = int(val * 255)
                row += bytes((b, b, b))
            rows.append(row)
        _png(path, w, h, rows)
    return sorted(TEXTURE_PATTERNS.keys())


def tex_path(name):
    return os.path.join(TEXDIR, name + '.png')


# ---------------------------------------------------------------- geometria

FRAMES = {
    'f': ((1.0, 0.0, 0.0), (0.0, 0.0, 1.0)),
    'b': ((-1.0, 0.0, 0.0), (0.0, 0.0, -1.0)),
    'x': ((0.0, 0.0, -1.0), (1.0, 0.0, 0.0)),
    'i': ((0.0, 0.0, 1.0), (-1.0, 0.0, 0.0)),
}

ALL_FACES = 'xifbpn'

_BOX_AXES = {
    'f': (2, 1), 'b': (2, -1), 'x': (0, 1), 'i': (0, -1), 'p': (1, 1), 'n': (1, -1),
}
# eixos locais (u, v) de cada face, com u x v = normal
_FACE_UV = {
    (0, 1): (1, 2), (0, -1): (2, 1),
    (1, 1): (2, 0), (1, -1): (0, 2),
    (2, 1): (0, 1), (2, -1): (1, 0),
}


def _clamp(x, a, b):
    return a if x < a else (b if x > b else x)


class Mesh:
    def __init__(self, name='modelo'):
        self.name = name
        self.groups = {}

    def use(self, mat):
        self.mat = mat
        return self

    def _g(self):
        return self.groups.setdefault(getattr(self, 'mat', 'wall'), {
            'p': [], 'n': [], 'uv': [], 'c': [], 'i': []})

    @staticmethod
    def _uv_at(p, n, tile):
        ax = max(range(3), key=lambda k: abs(n[k]))
        if ax == 1:
            return (p[0] / tile, p[2] / tile)
        if ax == 2:
            return (p[0] / tile, -p[1] / tile)
        return (p[2] / tile, -p[1] / tile)

    def _emit(self, g, pts, nrms, uvs, color):
        base = len(g['p'])
        col = (color[0], color[1], color[2], 1.0)
        for i in range(len(pts)):
            g['p'].append(pts[i])
            g['n'].append(nrms[i])
            g['uv'].append(uvs[i])
            g['c'].append(col)
        return base

    def face(self, pts, color, tile=1.0):
        g = self._g()
        base = len(g['p'])
        e1 = [pts[1][k] - pts[0][k] for k in range(3)]
        e2 = [pts[2][k] - pts[0][k] for k in range(3)]
        n = [e1[1] * e2[2] - e1[2] * e2[1],
             e1[2] * e2[0] - e1[0] * e2[2],
             e1[0] * e2[1] - e1[1] * e2[0]]
        l = math.sqrt(n[0] ** 2 + n[1] ** 2 + n[2] ** 2)
        if l < 1e-9:
            return
        n = [n[0] / l, n[1] / l, n[2] / l]
        for p in pts:
            g['p'].append(p)
            g['n'].append(n)
            g['uv'].append(self._uv_at(p, n, tile))
            g['c'].append((color[0], color[1], color[2], 1.0))
        if len(pts) == 3:
            g['i'] += [base, base + 1, base + 2]
        else:
            g['i'] += [base, base + 1, base + 2, base, base + 2, base + 3]

    def face_out(self, a, b, c, d, hint, color, tile=1.0):
        """Face convexa (ou triangulo se d is None) virada para o lado de 'hint'."""
        e1 = [b[k] - a[k] for k in range(3)]
        e2 = [c[k] - a[k] for k in range(3)]
        n = [e1[1] * e2[2] - e1[2] * e2[1],
             e1[2] * e2[0] - e1[0] * e2[2],
             e1[0] * e2[1] - e1[1] * e2[0]]
        flip = (n[0] * hint[0] + n[1] * hint[1] + n[2] * hint[2]) < 0
        if d is None:
            if flip:
                self.face([a, c, b], color, tile)
            else:
                self.face([a, b, c], color, tile)
        elif flip:
            self.face([a, d, c, b], color, tile)
        else:
            self.face([a, b, c, d], color, tile)

    def tri(self, a, b, c, color, tile=1.0):
        self.face([a, b, c], color, tile)

    def quad(self, a, b, c, d, color, tile=1.0):
        self.face([a, b, c, d], color, tile)

    # ---------- caixa arredondada (normais suaves)

    def _rbox(self, base, axes, size, color, faces, tile, bevel):
        ax, ay, az = axes
        h = (size[0] / 2.0, size[1] / 2.0, size[2] / 2.0)
        if h[0] <= 0 or h[1] <= 0 or h[2] <= 0:
            return
        r = min(bevel, 0.45 * min(h)) if bevel else 0.0
        if r < 0.012 or min(size) <= 0.15:
            r = 0.0
        c = [max(0.0, h[k] - r) for k in range(3)]
        g = self._g()
        nflat = 2 if max(h) > 0.55 else 1

        def samples(k):
            hk, ck = h[k], c[k]
            if r <= 0.0 or ck <= 1e-6:
                return [-hk, hk]
            out = [-hk]
            for i in range(nflat + 1):
                val = -ck + 2.0 * ck * i / nflat
                if not out or abs(val - out[-1]) > 1e-7:
                    out.append(val)
            out.append(hk)
            return out

        for ch in faces:
            axis, s = _BOX_AXES[ch]
            e1, e2 = _FACE_UV[(axis, s)]
            n_face = [0.0, 0.0, 0.0]
            n_face[axis] = float(s)
            n_face_w = [ax[k] * n_face[0] + ay[k] * n_face[1] + az[k] * n_face[2] for k in range(3)]
            us = samples(e1)
            vs = samples(e2)
            pts3, nrms3, uvs = [], [], []
            grid = []
            for uq in us:
                row = []
                for vq in vs:
                    q = [0.0, 0.0, 0.0]
                    q[axis] = s * h[axis]
                    q[e1] = uq
                    q[e2] = vq
                    qc = [_clamp(q[k], -c[k], c[k]) for k in range(3)]
                    dl = [q[k] - qc[k] for k in range(3)]
                    ln = math.sqrt(dl[0] ** 2 + dl[1] ** 2 + dl[2] ** 2)
                    if ln > 1e-9:
                        d = [dl[0] / ln, dl[1] / ln, dl[2] / ln]
                    else:
                        d = n_face
                    pl = [qc[k] + r * d[k] for k in range(3)]
                    pw = (base[0] + ax[0] * pl[0] + ay[0] * pl[1] + az[0] * pl[2],
                          base[1] + ax[1] * pl[0] + ay[1] * pl[1] + az[1] * pl[2],
                          base[2] + ax[2] * pl[0] + ay[2] * pl[1] + az[2] * pl[2])
                    nw = (ax[0] * d[0] + ay[0] * d[1] + az[0] * d[2],
                          ax[1] * d[0] + ay[1] * d[1] + az[1] * d[2],
                          ax[2] * d[0] + ay[2] * d[1] + az[2] * d[2])
                    row.append(len(pts3))
                    pts3.append(pw)
                    nrms3.append(nw)
                    uvs.append(self._uv_at(pw, n_face_w, tile))
                grid.append(row)
            bi = self._emit(g, pts3, nrms3, uvs, color)
            for iu in range(len(us) - 1):
                for iv in range(len(vs) - 1):
                    a = bi + grid[iu][iv]
                    b = bi + grid[iu + 1][iv]
                    cc = bi + grid[iu + 1][iv + 1]
                    d = bi + grid[iu][iv + 1]
                    g['i'] += [a, b, cc, a, cc, d]

    def box(self, cx, cy, cz, sx, sy, sz, color, faces=ALL_FACES, tile=1.0, bevel=0.05):
        self._rbox((cx, cy, cz), ((1.0, 0.0, 0.0), (0.0, 1.0, 0.0), (0.0, 0.0, 1.0)),
                   (sx, sy, sz), color, faces, tile, bevel)

    def obox(self, cx, cy, cz, side, u, v, out, su, sv, sn, color, faces=ALL_FACES, tile=1.0, bevel=0.035):
        t, n = FRAMES[side]
        ax = (t[0], 0.0, t[2])
        ay = (0.0, 1.0, 0.0)
        az = (n[0], 0.0, n[2])
        base = (cx + t[0] * u + n[0] * out, cy + v, cz + t[2] * u + n[2] * out)
        self._rbox(base, (ax, ay, az), (su, sv, sn), color, faces, tile, bevel)

    # ---------- cilindro e esfera com normais suaves

    def cyl(self, cx, cy, cz, r, h, color, seg=24, eixo='y', tile=1.0, r_topo=None, tampas=True):
        r2 = r if r_topo is None else r_topo
        seg = max(12, int(seg))
        def P(a, b, rr, base):
            if eixo == 'y':
                return (cx + a * rr, base, cz + b * rr)
            if eixo == 'x':
                return (base, cy + a * rr, cz + b * rr)
            return (cx + a * rr, cy + b * rr, base)
        if eixo == 'y':
            b0, b1 = cy, cy + h
            axis_lo, axis_hi = (0.0, -1.0, 0.0), (0.0, 1.0, 0.0)
        elif eixo == 'x':
            b0, b1 = cx - h / 2.0, cx + h / 2.0
            axis_lo, axis_hi = (-1.0, 0.0, 0.0), (1.0, 0.0, 0.0)
        else:
            b0, b1 = cz - h / 2.0, cz + h / 2.0
            axis_lo, axis_hi = (0.0, 0.0, -1.0), (0.0, 0.0, 1.0)
        g = self._g()
        circ = 2.0 * math.pi * max(r, r2, 1e-4)
        pts, nrms, uvs = [], [], []
        for i in range(seg + 1):
            ang = 2.0 * math.pi * i / seg
            ca, sa = math.cos(ang), math.sin(ang)
            if eixo == 'y':
                nrm = (ca, 0.0, sa)
            elif eixo == 'x':
                nrm = (0.0, ca, sa)
            else:
                nrm = (ca, sa, 0.0)
            uu = (i / seg) * circ / tile
            pts.append(P(ca, sa, r, b0)); nrms.append(nrm); uvs.append((uu, 0.0))
            pts.append(P(ca, sa, r2, b1)); nrms.append(nrm); uvs.append((uu, h / tile))
        bi = self._emit(g, pts, nrms, uvs, color)
        for i in range(seg):
            lo0 = bi + i * 2
            hi0 = lo0 + 1
            lo1 = lo0 + 2
            hi1 = lo0 + 3
            if eixo == 'y':
                g['i'] += [lo0, hi0, hi1, lo0, hi1, lo1]
            else:
                g['i'] += [lo0, hi1, hi0, lo0, lo1, hi1]
        if tampas and abs(h) > 1e-7:
            for base_v, rr, axis_n in ((b0, r, axis_lo), (b1, r2, axis_hi)):
                if rr <= 1e-7:
                    continue
                cp = P(0.0, 0.0, 0.0, base_v)
                cp_pts = [cp]
                cp_n = [axis_n]
                cp_uv = [self._uv_at(cp, axis_n, tile)]
                ring = []
                for i in range(seg):
                    ang = 2.0 * math.pi * i / seg
                    pp = P(math.cos(ang), math.sin(ang), rr, base_v)
                    ring.append(len(cp_pts))
                    cp_pts.append(pp)
                    cp_n.append(axis_n)
                    cp_uv.append(self._uv_at(pp, axis_n, tile))
                ci = self._emit(g, cp_pts, cp_n, cp_uv, color)
                for i in range(seg):
                    j = (i + 1) % seg
                    p0, p1, p2 = cp_pts[0], cp_pts[ring[i]], cp_pts[ring[j]]
                    e1 = (p1[0] - p0[0], p1[1] - p0[1], p1[2] - p0[2])
                    e2 = (p2[0] - p0[0], p2[1] - p0[1], p2[2] - p0[2])
                    nn = (e1[1] * e2[2] - e1[2] * e2[1],
                          e1[2] * e2[0] - e1[0] * e2[2],
                          e1[0] * e2[1] - e1[1] * e2[0])
                    t0, t1, t2 = ci, ci + ring[i], ci + ring[j]
                    if nn[0] * axis_n[0] + nn[1] * axis_n[1] + nn[2] * axis_n[2] < 0:
                        g['i'] += [t0, t2, t1]
                    else:
                        g['i'] += [t0, t1, t2]

    def esfera(self, cx, cy, cz, rx, ry, rz, color, seg=20, rings=12, tile=1.0):
        seg = max(16, int(seg))
        rings = max(10, int(rings))
        g = self._g()

        def P(i, j):
            th = math.pi * j / rings
            ph = 2.0 * math.pi * i / seg
            sx_ = math.sin(th) * math.cos(ph)
            sy_ = math.cos(th)
            sz_ = math.sin(th) * math.sin(ph)
            p = (cx + rx * sx_, cy + ry * sy_, cz + rz * sz_)
            n = (sx_ / rx, sy_ / ry, sz_ / rz)
            ln = math.sqrt(n[0] ** 2 + n[1] ** 2 + n[2] ** 2) or 1.0
            return p, (n[0] / ln, n[1] / ln, n[2] / ln)

        pts, nrms, uvs = [], [], []
        grid = []
        ulen = 2.0 * math.pi * max(rx, rz) / tile
        vlen = math.pi * ry / tile
        for j in range(rings + 1):
            row = []
            for i in range(seg + 1):
                p, n = P(i, j)
                row.append(len(pts))
                pts.append(p)
                nrms.append(n)
                uvs.append((i / seg * ulen, j / rings * vlen))
            grid.append(row)
        bi = self._emit(g, pts, nrms, uvs, color)
        for j in range(rings):
            for i in range(seg):
                a = bi + grid[j][i]
                b = bi + grid[j][i + 1]
                c_ = bi + grid[j + 1][i + 1]
                d = bi + grid[j + 1][i]
                g['i'] += [a, b, c_, a, c_, d]

    # ---------- helpers de detalhe

    def janela(self, cx, cy, cz, side, w, h, glass=(0.45, 0.62, 0.78), frame=(0.93, 0.9, 0.84),
               shutters=None, flower=False, barras=False):
        self.use('glass')
        self.obox(cx, cy, cz, side, 0, 0, 0.035, w, h, 0.04, glass)
        self.use('wood' if frame != (0.93, 0.9, 0.84) else 'wall')
        fr = 0.07
        self.obox(cx, cy, cz, side, 0, h / 2 + fr / 2, 0.07, w + fr * 2, fr, 0.1, frame)
        self.obox(cx, cy, cz, side, 0, -h / 2 - fr / 2, 0.07, w + fr * 2, fr, 0.1, frame)
        self.obox(cx, cy, cz, side, -w / 2 - fr / 2, 0, 0.07, fr, h, 0.1, frame)
        self.obox(cx, cy, cz, side, w / 2 + fr / 2, 0, 0.07, fr, h, 0.1, frame)
        self.obox(cx, cy, cz, side, 0, 0, 0.065, 0.035, h, 0.03, frame)
        self.obox(cx, cy, cz, side, 0, h * 0.12, 0.065, w, 0.035, 0.03, frame)
        self.obox(cx, cy, cz, side, 0, -h / 2 - fr - 0.035, 0.1, w + 0.26, 0.07, 0.2, frame)
        if shutters is not None:
            self.use('wood')
            for sinal in (-1, 1):
                self.obox(cx, cy, cz, side, sinal * (w / 2 + fr + 0.17), 0, 0.055, 0.28, h + 0.06, 0.045, shutters)
                for k in (-0.3, 0.0, 0.3):
                    self.obox(cx, cy, cz, side, sinal * (w / 2 + fr + 0.17), k * h, 0.08, 0.2, 0.025, 0.012, (0.85, 0.82, 0.75))
        if flower:
            self.use('wood')
            self.obox(cx, cy, cz, side, 0, -h / 2 - 0.16, 0.24, w * 0.9, 0.16, 0.22, (0.45, 0.3, 0.18))
            self.use('foliage')
            for k in (-0.3, -0.1, 0.1, 0.3):
                self.obox(cx, cy, cz, side, k * w, -h / 2 - 0.04, 0.26, 0.14, 0.12, 0.14, (0.85, 0.35, 0.35))
                self.obox(cx, cy, cz, side, k * w + 0.06, -h / 2 - 0.07, 0.27, 0.1, 0.09, 0.12, (0.3, 0.65, 0.3))
        if barras:
            self.use('metal')
            for k in range(5):
                u = -w / 2 + (k + 0.5) * w / 5
                self.obox(cx, cy, cz, side, u, 0, 0.11, 0.028, h + 0.04, 0.028, (0.25, 0.27, 0.3))

    def porta(self, cx, cy0, cz, side, w, h, cor=(0.45, 0.3, 0.2), frame=(0.9, 0.88, 0.82), maçaneta=True):
        cy = cy0 + h / 2
        self.use('wood')
        self.obox(cx, cy, cz, side, 0, 0, 0.035, w, h, 0.07, cor)
        self.obox(cx, cy + h * 0.2, cz, side, 0, 0, 0.075, w * 0.62, h * 0.36, 0.02, tuple(min(1, v * 1.18) for v in cor))
        self.obox(cx, cy - h * 0.22, cz, side, 0, 0, 0.075, w * 0.62, h * 0.32, 0.02, tuple(min(1, v * 1.18) for v in cor))
        self.use('wall')
        fr = 0.1
        self.obox(cx, cy, cz, side, 0, h / 2 + fr / 2, 0.07, w + fr * 2, fr, 0.14, frame)
        self.obox(cx, cy, cz, side, -w / 2 - fr / 2, 0, 0.07, fr, h, 0.14, frame)
        self.obox(cx, cy, cz, side, w / 2 + fr / 2, 0, 0.07, fr, h, 0.14, frame)
        if maçaneta:
            self.use('metal')
            self.obox(cx, cy, cz, side, w * 0.34, -0.02, 0.09, 0.05, 0.05, 0.05, (0.85, 0.75, 0.35))

    def toldo(self, cx, cy, cz, side, w, d, ca, cb, listras=8, queda=0.28):
        t, n = FRAMES[side]
        self.use('fabric')
        passo = w / listras
        for i in range(listras):
            u0 = -w / 2 + i * passo
            u1 = u0 + passo
            cor = ca if i % 2 == 0 else cb
            # painel inclinado
            def P(a, v, o):
                return (cx + t[0] * a + n[0] * o, cy + v, cz + t[2] * a + n[2] * o)
            self.face([P(u0, -queda, d), P(u1, -queda, d), P(u1, 0, 0), P(u0, 0, 0)], cor)
            self.face([P(u1, -queda - 0.16, d), P(u0, -queda - 0.16, d), P(u0, -queda, d), P(u1, -queda, d)], cor)
            self.face([P(u1, -0.01, d), P(u1, -queda - 0.16, d), P(u1, -queda, d), P(u1, 0, 0)], cor)
        self.use('metal')
        for sinal in (-1, 1):
            a = sinal * (w / 2 - 0.05)
            self.obox(cx, cy, cz, side, a, -queda / 2, d / 2, 0.04, 0.04, d * 0.95, (0.3, 0.3, 0.32))

    def _agua(self, e0, e1, r0, r1, cor, tile, hint):
        """Agua de telhado com fiadas de telha (e0-e1 = beiral, r0-r1 = cumeeira)."""
        dx = [r0[k] - e0[k] for k in range(3)]
        dy = [e1[k] - e0[k] for k in range(3)]
        L = math.sqrt(sum(v * v for v in dx)) or 1.0
        u = [v / L for v in dx]
        n = [u[1] * dy[2] - u[2] * dy[1],
             u[2] * dy[0] - u[0] * dy[2],
             u[0] * dy[1] - u[1] * dy[0]]
        ln = math.sqrt(sum(v * v for v in n)) or 1.0
        n = [v / ln for v in n]
        if sum(n[k] * hint[k] for k in range(3)) < 0:
            n = [-v for v in n]
        fiadas = max(4, int(L / 0.26))
        th = 0.045
        def pt(e, r, t, lift):
            return tuple(e[k] + (r[k] - e[k]) * t + n[k] * lift for k in range(3))
        hint_riser = [-u[k] + n[k] * 0.6 for k in range(3)]
        for k in range(fiadas):
            t0 = k / fiadas
            t1 = (k + 1) / fiadas
            if t1 > 1.0:
                t1 = 1.0
            a0 = pt(e0, r0, t0, 0.0)
            b0 = pt(e1, r1, t0, 0.0)
            a0r = pt(e0, r0, t0, th)
            b0r = pt(e1, r1, t0, th)
            a1 = pt(e0, r0, t1, 0.0)
            b1 = pt(e1, r1, t1, 0.0)
            self.face_out(a0r, b0r, b1, a1, hint, cor, tile)
            self.face_out(a0, b0, b0r, a0r, hint_riser, cor, tile)

    def telhado(self, cx, cy, cz, w, d, h, cor, cor_wall, overhang=0.22, tile=1.0, eixo='z'):
        """Telhado de duas aguas: cumeeira ao longo do eixo ('z' ou 'x')."""
        self.use('roof')
        x0, x1 = cx - w / 2 - overhang, cx + w / 2 + overhang
        z0, z1 = cz - d / 2 - overhang, cz + d / 2 + overhang
        if eixo == 'z':
            # aguas inclinadas para -x e +x, cumeeira em x=cx ao longo de z
            self._agua((x0, cy, z0), (x0, cy, z1), (cx, cy + h, z0), (cx, cy + h, z1),
                       cor, tile, (-h, w / 2 + overhang, 0.0))
            self._agua((x1, cy, z1), (x1, cy, z0), (cx, cy + h, z1), (cx, cy + h, z0),
                       cor, tile, (h, w / 2 + overhang, 0.0))
            # oitoes (triangulos) nas empenas
            self.face_out((x0, cy, z1), (x1, cy, z1), (cx, cy + h, z1), None, (0.0, 0.2, 1.0), cor_wall, tile)
            self.face_out((x1, cy, z0), (x0, cy, z0), (cx, cy + h, z0), None, (0.0, 0.2, -1.0), cor_wall, tile)
            self.use('roof')
            self.box(cx, cy + h + 0.04, cz, 0.18, 0.12, d + overhang * 2 + 0.08, tuple(v * 0.8 for v in cor), tile=tile)
            self.box(x0, cy - 0.04, cz, 0.09, 0.14, d + overhang * 2, (0.88, 0.86, 0.8), tile=tile)
            self.box(x1, cy - 0.04, cz, 0.09, 0.14, d + overhang * 2, (0.88, 0.86, 0.8), tile=tile)
        else:
            # cumeeira ao longo de x; aguas para -z e +z
            self._agua((x0, cy, z1), (x1, cy, z1), (x0, cy + h, cz), (x1, cy + h, cz),
                       cor, tile, (0.0, d / 2 + overhang, -h))
            self._agua((x1, cy, z0), (x0, cy, z0), (x1, cy + h, cz), (x0, cy + h, cz),
                       cor, tile, (0.0, d / 2 + overhang, h))
            self.face_out((x0, cy, z0), (x0, cy, z1), (x0, cy + h, cz), None, (-1.0, 0.2, 0.0), cor_wall, tile)
            self.face_out((x1, cy, z1), (x1, cy, z0), (x1, cy + h, cz), None, (1.0, 0.2, 0.0), cor_wall, tile)
            self.use('roof')
            self.box(cx, cy + h + 0.04, cz, w + overhang * 2 + 0.08, 0.12, 0.18, tuple(v * 0.8 for v in cor), tile=tile)
            self.box(cx, cy - 0.04, z0, w + overhang * 2, 0.14, 0.09, (0.88, 0.86, 0.8), tile=tile)
            self.box(cx, cy - 0.04, z1, w + overhang * 2, 0.14, 0.09, (0.88, 0.86, 0.8), tile=tile)

    def roda(self, x, y, z, r, largura, cor_pneu=(0.12, 0.12, 0.14), cor_aro=(0.72, 0.74, 0.78)):
        self.use('metal')
        # pneu: banda de rodagem + ombros arredondados
        self.cyl(x - largura / 2, y, z, r, largura, cor_pneu, seg=28, eixo='x')
        for sx in (-1, 1):
            self.cyl(x + sx * (largura / 2 - 0.03) - 0.025, y, z, r * 0.9, 0.05, cor_pneu, seg=28, eixo='x')
        # aro, calota e cubo
        self.cyl(x - largura / 2 - 0.025, y, z, r * 0.58, largura + 0.05, cor_aro, seg=24, eixo='x')
        self.cyl(x - largura / 2 - 0.035, y, z, r * 0.24, largura + 0.07, (0.36, 0.38, 0.42), seg=16, eixo='x')


# ---------------------------------------------------------------- exportacao GLB

KEY_TEX = {
    'wall': 'wall', 'brick': 'brick', 'wood': 'wood', 'roof': 'roof', 'metal': 'metal',
    'asphalt': 'asphalt', 'concrete': 'concrete', 'sidewalk': 'sidewalk',
    'foliage': 'foliage', 'fabric': 'fabric', 'hair': 'hair', 'neon': 'neon', 'glass': 'glass',
}
KEY_MAT = {
    'wall': (0.0, 0.85), 'brick': (0.0, 0.9), 'wood': (0.0, 0.8), 'roof': (0.0, 0.85),
    'metal': (0.55, 0.45), 'asphalt': (0.0, 0.95), 'concrete': (0.0, 0.9),
    'sidewalk': (0.0, 0.9), 'foliage': (0.0, 0.9), 'fabric': (0.0, 0.95),
    'hair': (0.0, 0.7), 'neon': (0.0, 0.4), 'glass': (0.1, 0.12),
}


def _pad(b, fill=b'\x00'):
    return b + fill * ((4 - len(b) % 4) % 4)


def export_glb(mesh, caminho):
    os.makedirs(os.path.dirname(caminho), exist_ok=True)
    keys = [k for k in ('wall', 'brick', 'wood', 'roof', 'metal', 'asphalt', 'concrete',
                        'sidewalk', 'foliage', 'fabric', 'hair', 'neon', 'glass') if k in mesh.groups]
    if not keys:
        keys = list(mesh.groups.keys())
    blob = bytearray()
    buffer_views = []
    accessors = []
    images = []
    textures = []
    materials = []
    primitives = []

    def add_view(data, target=None):
        while len(blob) % 4:
            blob.append(0)
        off = len(blob)
        blob.extend(data)
        bv = {'buffer': 0, 'byteOffset': off, 'byteLength': len(data)}
        if target:
            bv['target'] = target
        buffer_views.append(bv)
        return len(buffer_views) - 1

    for ki, key in enumerate(keys):
        g = mesh.groups[key]
        n = len(g['p'])
        if n == 0 or not g['i']:
            continue
        pos = b''.join(struct.pack('<fff', *p) for p in g['p'])
        nrm = b''.join(struct.pack('<fff', *p) for p in g['n'])
        uv = b''.join(struct.pack('<ff', *p) for p in g['uv'])
        col = b''.join(struct.pack('<ffff', *p) for p in g['c'])
        if n > 65535:
            idx = b''.join(struct.pack('<I', i) for i in g['i'])
            comp = 5125
        else:
            idx = b''.join(struct.pack('<H', i) for i in g['i'])
            comp = 5123
        bv_pos = add_view(pos, 34962)
        bv_nrm = add_view(nrm, 34962)
        bv_uv = add_view(uv, 34962)
        bv_col = add_view(col, 34962)
        bv_idx = add_view(idx, 34963)
        minp = [min(p[i] for p in g['p']) for i in range(3)]
        maxp = [max(p[i] for p in g['p']) for i in range(3)]
        a_pos = len(accessors)
        accessors += [
            {'bufferView': bv_pos, 'componentType': 5126, 'count': n, 'type': 'VEC3', 'min': minp, 'max': maxp},
            {'bufferView': bv_nrm, 'componentType': 5126, 'count': n, 'type': 'VEC3'},
            {'bufferView': bv_uv, 'componentType': 5126, 'count': n, 'type': 'VEC2'},
            {'bufferView': bv_col, 'componentType': 5126, 'count': n, 'type': 'VEC4'},
        ]
        a_idx = len(accessors)
        accessors.append({'bufferView': bv_idx, 'componentType': comp, 'count': len(g['i']), 'type': 'SCALAR'})
        # imagem/textura/materiais por chave
        tex_name = KEY_TEX.get(key, 'wall')
        png = open(tex_path(tex_name), 'rb').read()
        bv_img = add_view(png)
        img_i = len(images)
        images.append({'bufferView': bv_img, 'mimeType': 'image/png', 'name': tex_name})
        tex_i = len(textures)
        textures.append({'source': img_i, 'sampler': 0, 'name': tex_name})
        metal, rough = KEY_MAT.get(key, (0.0, 0.8))
        mat = {'name': key, 'doubleSided': True,
               'pbrMetallicRoughness': {
                   'baseColorTexture': {'index': tex_i},
                   'baseColorFactor': [1, 1, 1, 1],
                   'metallicFactor': metal, 'roughnessFactor': rough}}
        if key == 'neon':
            mat['emissiveFactor'] = [1.0, 0.95, 0.8]
        mat_i = len(materials)
        materials.append(mat)
        primitives.append({'attributes': {'POSITION': a_pos, 'NORMAL': a_pos + 1,
                                         'TEXCOORD_0': a_pos + 2, 'COLOR_0': a_pos + 3},
                           'indices': a_idx, 'material': mat_i, 'mode': 4})

    gltf = {
        'asset': {'version': '2.0', 'generator': 'growside-detalhado'},
        'scene': 0,
        'scenes': [{'name': 'RootScene', 'nodes': [0]}],
        'nodes': [{'mesh': 0, 'name': mesh.name}],
        'meshes': [{'name': mesh.name + 'Mesh', 'primitives': primitives}],
        'materials': materials,
        'textures': textures,
        'images': images,
        'samplers': [{'magFilter': 9729, 'minFilter': 9987, 'wrapS': 10497, 'wrapT': 10497}],
        'accessors': accessors,
        'bufferViews': buffer_views,
        'buffers': [{'byteLength': len(blob)}],
    }
    js = _pad(json.dumps(gltf, separators=(',', ':')).encode('utf-8'), b' ')
    bn = _pad(bytes(blob))
    total = 12 + 8 + len(js) + 8 + len(bn)
    with open(caminho, 'wb') as f:
        f.write(struct.pack('<4sII', b'glTF', 2, total))
        f.write(struct.pack('<I4s', len(js), b'JSON'))
        f.write(js)
        f.write(struct.pack('<I4s', len(bn), b'BIN\x00'))
        f.write(bn)
    return len(primitives)


def escrever_material(caminho_tres, textura='wall', tint=(1.0, 1.0, 1.0), roughness=0.78,
                      metallic=0.08, uv_scale=1.0, detail=0.2, emission=0.0,
                      emission_color=(1.0, 1.0, 1.0)):
    os.makedirs(os.path.dirname(caminho_tres), exist_ok=True)
    rel = 'res://' + os.path.relpath(caminho_tres, ROOT).replace(os.sep, '/')
    tex_res = 'res://Textures/generated/models/%s.png' % textura
    s = ('[gd_resource type="ShaderMaterial" load_steps=3 format=3]\n\n'
         '[ext_resource type="Shader" path="%s" id="1_shader"]\n'
         '[ext_resource type="Texture2D" path="%s" id="2_tex"]\n\n'
         '[resource]\n'
         'shader = ExtResource("1_shader")\n'
         'shader_parameter/albedo_tex = ExtResource("2_tex")\n'
         'shader_parameter/tint = Color(%0.3f, %0.3f, %0.3f, 1.0)\n'
         'shader_parameter/roughness = %0.2f\n'
         'shader_parameter/metallic = %0.2f\n'
         'shader_parameter/uv_scale = %0.2f\n'
         'shader_parameter/detail_strength = %0.2f\n'
         'shader_parameter/emission_color = Color(%0.3f, %0.3f, %0.3f, 1.0)\n'
         'shader_parameter/emission_strength = %0.2f\n') % (
        SHADER, tex_res, tint[0], tint[1], tint[2], roughness, metallic,
        uv_scale, detail, emission_color[0], emission_color[1], emission_color[2], emission)
    with open(caminho_tres, 'w', encoding='utf-8') as f:
        f.write(s)
