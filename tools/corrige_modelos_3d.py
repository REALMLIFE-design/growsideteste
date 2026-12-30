#!/usr/bin/env python3
"""Corrige os modelos 3D quebrados do GROWSIDE e gera GLB validos.

Resolve:
- 66 arquivos .glb que eram texto/descricao (gerados a partir da descricao).
- 35 .glb com cabecalho GLB quebrado (JSON sem bloco BIN).
- 35 .glb com tamanho de cabecalho errado (tamanho real - 8).
- 7 .glb que continham apenas o nome do modelo.
- Modelos faltantes: Models/telefone.glb e Models/urban_details/mailbox_glb.glb.

Uso: python3 tools/corrige_modelos_3d.py
"""

import glob
import json
import math
import os
import re
import struct
import sys

REPO = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))


# ---------------------------------------------------------------------------
# Construtor de malha com cores por vertice (estilo low poly)
# ---------------------------------------------------------------------------
class Mesh:
    def __init__(self):
        self.pos = []
        self.nrm = []
        self.col = []
        self.idx = []

    def tri(self, a, b, c, color):
        e1 = [b[i] - a[i] for i in range(3)]
        e2 = [c[i] - a[i] for i in range(3)]
        n = (e1[1] * e2[2] - e1[2] * e2[1],
             e1[2] * e2[0] - e1[0] * e2[2],
             e1[0] * e2[1] - e1[1] * e2[0])
        ln = math.sqrt(n[0] ** 2 + n[1] ** 2 + n[2] ** 2) or 1.0
        n = (n[0] / ln, n[1] / ln, n[2] / ln)
        base = len(self.pos)
        for p in (a, b, c):
            self.pos.append(tuple(p))
            self.nrm.append(n)
            self.col.append((color[0], color[1], color[2], 1.0))
        self.idx.extend((base, base + 1, base + 2))

    def quad(self, p0, p1, p2, p3, color):
        self.tri(p0, p1, p2, color)
        self.tri(p0, p2, p3, color)

    def box(self, cx, cy, cz, sx, sy, sz, color):
        hx, hy, hz = sx / 2.0, sy / 2.0, sz / 2.0
        x0, x1 = cx - hx, cx + hx
        y0, y1 = cy - hy, cy + hy
        z0, z1 = cz - hz, cz + hz
        self.quad((x0, y1, z1), (x1, y1, z1), (x1, y1, z0), (x0, y1, z0), color)  # topo
        self.quad((x0, y0, z0), (x1, y0, z0), (x1, y0, z1), (x0, y0, z1), color)  # base
        self.quad((x0, y0, z1), (x1, y0, z1), (x1, y1, z1), (x0, y1, z1), color)  # frente
        self.quad((x1, y0, z0), (x0, y0, z0), (x0, y1, z0), (x1, y1, z0), color)  # tras
        self.quad((x1, y0, z1), (x1, y0, z0), (x1, y1, z0), (x1, y1, z1), color)  # direita
        self.quad((x0, y0, z0), (x0, y0, z1), (x0, y1, z1), (x0, y1, z0), color)  # esquerda

    def cylinder(self, cx, cy, cz, r, h, color, seg=24, axis='y', r_top=None):
        seg = max(seg, 24)
        r_top = r if r_top is None else r_top
        y0, y1 = cy - h / 2.0, cy + h / 2.0
        pts = [(math.cos(2 * math.pi * i / seg), math.sin(2 * math.pi * i / seg)) for i in range(seg)]
        for i in range(seg):
            j = (i + 1) % seg
            ax, az = pts[i]
            bx, bz = pts[j]
            if axis == 'y':
                a0 = (cx + ax * r, y0, cz + az * r)
                b0 = (cx + bx * r, y0, cz + bz * r)
                a1 = (cx + ax * r_top, y1, cz + az * r_top)
                b1 = (cx + bx * r_top, y1, cz + bz * r_top)
            elif axis == 'x':
                a0 = (y0, cy + ax * r, cz + az * r)
                b0 = (y0, cy + bx * r, cz + bz * r)
                a1 = (y1, cy + ax * r_top, cz + az * r_top)
                b1 = (y1, cy + bx * r_top, cz + bz * r_top)
            else:
                a0 = (cx + ax * r, cy + az * r, y0)
                b0 = (cx + bx * r, cy + bz * r, y0)
                a1 = (cx + ax * r_top, cy + az * r_top, y1)
                b1 = (cx + bx * r_top, cy + bz * r_top, y1)
            self.quad(a0, b0, b1, a1, color)
        if r > 0:
            if axis == 'y':
                ca, cb = (cx, y0, cz), (cx, y1, cz)
            elif axis == 'x':
                ca, cb = (y0, cy, cz), (y1, cy, cz)
            else:
                ca, cb = (cx, cy, y0), (cx, cy, y1)
            for i in range(seg):
                j = (i + 1) % seg
                ax, az = pts[i]
                bx, bz = pts[j]
                if axis == 'y':
                    p0 = (cx + ax * r, y0, cz + az * r)
                    p1 = (cx + bx * r, y0, cz + bz * r)
                    q0 = (cx + ax * r_top, y1, cz + az * r_top)
                    q1 = (cx + bx * r_top, y1, cz + bz * r_top)
                elif axis == 'x':
                    p0 = (y0, cy + ax * r, cz + az * r)
                    p1 = (y0, cy + bx * r, cz + bz * r)
                    q0 = (y1, cy + ax * r_top, cz + az * r_top)
                    q1 = (y1, cy + bx * r_top, cz + bz * r_top)
                else:
                    p0 = (cx + ax * r, cy + az * r, y0)
                    p1 = (cx + bx * r, cy + bz * r, y0)
                    q0 = (cx + ax * r_top, cy + az * r_top, y1)
                    q1 = (cx + bx * r_top, cy + bz * r_top, y1)
                self.tri(ca, p0, p1, color)
                self.tri(cb, q1, q0, color)

    def sphere(self, cx, cy, cz, r, color, seg=20, rings=12):
        seg = max(seg, 20)
        rings = max(rings, 12)
        for ri in range(rings):
            t0 = math.pi * ri / rings
            t1 = math.pi * (ri + 1) / rings
            for si in range(seg):
                p0 = 2 * math.pi * si / seg
                p1 = 2 * math.pi * (si + 1) / seg
                def pt(t, p):
                    return (cx + r * math.sin(t) * math.cos(p),
                            cy + r * math.cos(t),
                            cz + r * math.sin(t) * math.sin(p))
                a, b = pt(t0, p0), pt(t0, p1)
                c, d = pt(t1, p1), pt(t1, p0)
                if ri == 0:
                    self.tri(a, c, d, color)
                elif ri == rings - 1:
                    self.tri(a, b, d, color)
                else:
                    self.quad(a, b, c, d, color)

    def cone(self, cx, cy, cz, r, h, color, seg=24):
        seg = max(seg, 24)
        # Base em cy, ponta em cy + h
        pts = [(math.cos(2 * math.pi * i / seg), math.sin(2 * math.pi * i / seg)) for i in range(seg)]
        top = (cx, cy + h, cz)
        for i in range(seg):
            j = (i + 1) % seg
            a = (cx + pts[i][0] * r, cy, cz + pts[i][1] * r)
            b = (cx + pts[j][0] * r, cy, cz + pts[j][1] * r)
            self.tri(a, b, top, color)
            self.tri((cx, cy, cz), b, a, color)

    def pyramid(self, cx, cy, cz, base, h, color):
        s = base / 2.0
        c = [(cx - s, cy, cz - s), (cx + s, cy, cz - s), (cx + s, cy, cz + s), (cx - s, cy, cz + s)]
        top = (cx, cy + h, cz)
        for i in range(4):
            self.tri(c[i], c[(i + 1) % 4], top, color)
        self.quad(c[0], c[1], c[2], c[3], color)

    def torus(self, cx, cy, cz, R, r, color, seg=24, seg2=12):
        seg = max(seg, 24)
        seg2 = max(seg2, 12)
        for i in range(seg):
            a0 = 2 * math.pi * i / seg
            a1 = 2 * math.pi * (i + 1) / seg
            for j in range(seg2):
                b0 = 2 * math.pi * j / seg2
                b1 = 2 * math.pi * (j + 1) / seg2
                def pt(a, b):
                    return (cx + (R + r * math.cos(b)) * math.cos(a),
                            cy + r * math.sin(b),
                            cz + (R + r * math.cos(b)) * math.sin(a))
                self.quad(pt(a0, b0), pt(a1, b0), pt(a1, b1), pt(a0, b1), color)

    def wedge(self, p0, p1, p2, off, color):
        # prisma triangular: face da frente + verso deslocado
        q0 = tuple(p0[i] + off[i] for i in range(3))
        q1 = tuple(p1[i] + off[i] for i in range(3))
        q2 = tuple(p2[i] + off[i] for i in range(3))
        self.tri(p0, p1, p2, color)
        self.tri(q0, q2, q1, color)
        for a, b, c, d in ((p0, p1, q1, q0), (p1, p2, q2, q1), (p2, p0, q0, q2)):
            self.quad(a, b, c, d, color)

    def pyramid_pts(self, base, tip, color):
        n = len(base)
        for i in range(n):
            self.tri(base[i], base[(i + 1) % n], tip, color)

    def loft(self, rings, color, seg=24, a0=0.0, a1=None, caps=False):
        seg = max(seg, 24)
        # rings: (y, rx, rz) ou (y, rx, rz, cx, cz); a=0 fica na frente (-Z)
        full = a1 is None
        if full:
            a1 = a0 + 2 * math.pi
        rr = []
        for r in rings:
            y, rx, rz = r[0], r[1], r[2]
            cx = r[3] if len(r) > 3 else 0.0
            cz = r[4] if len(r) > 4 else 0.0
            rr.append((y, rx, rz, cx, cz))
        nseg = seg if full else max(2, seg)

        def pt(ring, j):
            y, rx, rz, cx, cz = ring
            a = a0 + (a1 - a0) * j / nseg
            return (cx + rx * math.sin(a), y, cz - rz * math.cos(a))

        for k in range(len(rr) - 1):
            lo, hi = rr[k], rr[k + 1]
            for j in range(nseg):
                p0, p1 = pt(lo, j), pt(lo, j + 1)
                q0, q1 = pt(hi, j), pt(hi, j + 1)
                self.quad(p0, q0, q1, p1, color)
        if caps:
            lo, hi = rr[0], rr[-1]
            clo = (lo[3], lo[0], lo[4])
            chi = (hi[3], hi[0], hi[4])
            for j in range(nseg):
                p0, p1 = pt(lo, j), pt(lo, j + 1)
                q0, q1 = pt(hi, j), pt(hi, j + 1)
                self.tri(clo, p1, p0, color)
                self.tri(chi, q0, q1, color)
            if full:
                pass

    def shell(self, cx, cy, cz, rx, ry, rz, color, seg=32, rings=16,
              t_max=math.pi, keep=None):
        seg = max(seg, 32)
        rings = max(rings, 16)
        # casca elipsoidal; t=0 e o topo, a=0 e a frente (-Z)
        def pt(i, j):
            t = t_max * i / rings
            a = -math.pi + 2 * math.pi * j / seg
            return (cx + rx * math.sin(t) * math.sin(a),
                    cy + ry * math.cos(t),
                    cz - rz * math.sin(t) * math.cos(a))
        for i in range(rings):
            tm = t_max * (i + 0.5) / rings
            for j in range(seg):
                am = -math.pi + 2 * math.pi * (j + 0.5) / seg
                if keep is not None and not keep(tm, am):
                    continue
                self.quad(pt(i, j), pt(i, j + 1), pt(i + 1, j + 1), pt(i + 1, j), color)

    def tube(self, p0, p1, r0, r1, color, seg=8):
        seg = max(seg, 16)
        ax = (p1[0] - p0[0], p1[1] - p0[1], p1[2] - p0[2])
        ln = math.sqrt(sum(v * v for v in ax)) or 1.0
        ax = tuple(v / ln for v in ax)
        up = (0.0, 1.0, 0.0) if abs(ax[1]) < 0.9 else (1.0, 0.0, 0.0)
        u = (ax[1] * up[2] - ax[2] * up[1], ax[2] * up[0] - ax[0] * up[2], ax[0] * up[1] - ax[1] * up[0])
        ul = math.sqrt(sum(v * v for v in u)) or 1.0
        u = tuple(v / ul for v in u)
        v = (ax[1] * u[2] - ax[2] * u[1], ax[2] * u[0] - ax[0] * u[2], ax[0] * u[1] - ax[1] * u[0])
        def ring(c, r, j):
            a = 2 * math.pi * j / seg
            ca, sa = math.cos(a) * r, math.sin(a) * r
            return (c[0] + u[0] * ca + v[0] * sa, c[1] + u[1] * ca + v[1] * sa, c[2] + u[2] * ca + v[2] * sa)
        for j in range(seg):
            a0, a1 = ring(p0, r0, j), ring(p0, r0, j + 1)
            b0, b1 = ring(p1, r1, j), ring(p1, r1, j + 1)
            self.quad(a0, b0, b1, a1, color)
            self.tri(p0, a1, a0, color)
            self.tri(p1, b0, b1, color)

    def save(self, path, name):
        n = len(self.pos)
        pos = b''.join(struct.pack('<fff', *p) for p in self.pos)
        nrm = b''.join(struct.pack('<fff', *p) for p in self.nrm)
        col = b''.join(struct.pack('<ffff', *p) for p in self.col)
        idx = b''.join(struct.pack('<H', i) for i in self.idx)
        pad = lambda b, c=b'\x00': b + c * ((4 - len(b) % 4) % 4)
        pos, nrm, col, idx = pad(pos), pad(nrm), pad(col), pad(idx)
        chunks = [(0, len(pos)), (len(pos), len(nrm)),
                  (len(pos) + len(nrm), len(col)),
                  (len(pos) + len(nrm) + len(col), len(idx))]
        total = sum(len(b) for b in (pos, nrm, col, idx))
        minp = [min(p[i] for p in self.pos) for i in range(3)]
        maxp = [max(p[i] for p in self.pos) for i in range(3)]
        g = {
            'asset': {'version': '2.0', 'generator': 'growside-corrige-modelos'},
            'scene': 0,
            'scenes': [{'nodes': [0]}],
            'nodes': [{'mesh': 0, 'name': name}],
            'meshes': [{'name': name, 'primitives': [{
                'attributes': {'POSITION': 0, 'NORMAL': 1, 'COLOR_0': 2},
                'indices': 3, 'material': 0}]}],
            'materials': [{'name': 'cor_chapada', 'doubleSided': True,
                           'pbrMetallicRoughness': {'baseColorFactor': [1, 1, 1, 1],
                                                    'metallicFactor': 0.0,
                                                    'roughnessFactor': 0.9}}],
            'accessors': [
                {'bufferView': 0, 'componentType': 5126, 'count': n, 'type': 'VEC3',
                 'min': minp, 'max': maxp},
                {'bufferView': 1, 'componentType': 5126, 'count': n, 'type': 'VEC3'},
                {'bufferView': 2, 'componentType': 5126, 'count': n, 'type': 'VEC4'},
                {'bufferView': 3, 'componentType': 5123, 'count': len(self.idx), 'type': 'SCALAR'},
            ],
            'bufferViews': [
                {'buffer': 0, 'byteOffset': chunks[0][0], 'byteLength': chunks[0][1]},
                {'buffer': 0, 'byteOffset': chunks[1][0], 'byteLength': chunks[1][1]},
                {'buffer': 0, 'byteOffset': chunks[2][0], 'byteLength': chunks[2][1]},
                {'buffer': 0, 'byteOffset': chunks[3][0], 'byteLength': chunks[3][1]},
            ],
            'buffers': [{'byteLength': total}],
        }
        js = pad(json.dumps(g, separators=(',', ':')).encode('utf-8'), b' ')
        bin_data = pos + nrm + col + idx
        blob = b'glTF' + struct.pack('<II', 2, 12 + 8 + len(js) + 8 + len(bin_data))
        blob += struct.pack('<II', len(js), 0x4E4F534A) + js
        blob += struct.pack('<II', len(bin_data), 0x004E4942) + bin_data
        os.makedirs(os.path.dirname(path), exist_ok=True)
        with open(path, 'wb') as f:
            f.write(blob)


# ---------------------------------------------------------------------------
# Cores
# ---------------------------------------------------------------------------
def rgb(h):
    h = h.lstrip('#')
    return (int(h[0:2], 16) / 255.0, int(h[2:4], 16) / 255.0, int(h[4:6], 16) / 255.0)


WHITE = rgb('E8E4DA')
GRAY = rgb('9AA3AD')
DARK = rgb('3A3F47')
BLACK = rgb('23262B')
RED = rgb('C0392B')
BLUE = rgb('3B6EA5')
GREEN = rgb('3F7D3F')
YELLOW = rgb('E0B93A')
BROWN = rgb('7A5A3A')
WOOD = rgb('A9794C')
ROOF = rgb('7A3B2E')
GLASS = rgb('7FA8C4')
METAL = rgb('8A9199')
SKIN = rgb('D9A77A')


# ---------------------------------------------------------------------------
# Interpretador de descricoes: box() | color() | move() | cylinder() ...
# ---------------------------------------------------------------------------
def parse_color(args):
    vals = [float(x) for x in args.split(',')]
    return (vals[0], vals[1], vals[2])


def build_from_description(desc, mesh):
    tokens = [t.strip() for t in desc.split('|') if t.strip()]
    pending = None
    cur_color = GRAY
    cur_move = (0.0, 0.0, 0.0)
    last = None

    def flush(s):
        if not s:
            return
        op, args, color, move = s
        x, y, z = move
        if op == 'box':
            sx, sy, sz = [float(v) for v in args.split(',')]
            mesh.box(x, y, z, sx, sy, sz, color)
        elif op == 'cylinder':
            a = [float(v) for v in args.split(',')]
            r = a[0]
            h = a[1] if len(a) > 1 else 1.0
            mesh.cylinder(x, y, z, r, h, color)
        elif op == 'sphere':
            r = float(args)
            mesh.sphere(x, y, z, r, color)
        elif op == 'pyramid':
            a = [float(v) for v in args.split(',')]
            mesh.pyramid(x, y, z, a[0], a[1] if len(a) > 1 else a[0], color)
        elif op == 'cone':
            a = [float(v) for v in args.split(',')]
            r = a[0]
            h = a[1] if len(a) > 1 else r * 2.0
            mesh.cone(x, y - h / 2.0, z, r, h, color)
        elif op in ('torus', 'ring'):
            a = [float(v) for v in args.split(',')]
            if len(a) >= 2:
                R = max(a[0], a[1])
                r = max(min(a[0], a[1]) / 2.0, 0.02)
            else:
                R, r = a[0], a[0] * 0.25
            mesh.torus(x, y, z, R, r, color)

    for tok in tokens:
        m = re.match(r'(\w+)\((.*)\)$', tok)
        if not m:
            continue
        op, args = m.group(1), m.group(2).strip()
        if op == 'color':
            cur_color = parse_color(args)
            if pending:
                pending[2] = cur_color
        elif op == 'move':
            vals = [float(v) for v in args.split(',')]
            cur_move = (vals[0], vals[1], vals[2] if len(vals) > 2 else 0.0)
            if pending:
                pending[3] = cur_move
            else:
                # move sem forma pendente: guarda para a proxima forma
                pass
        elif op == 'text3d':
            continue
        elif op == 'repeat':
            flush(pending)
            pending = None
            if last:
                n = int(float(args))
                for i in range(1, n):
                    s = list(last)
                    mv = last[3]
                    width = 0.0
                    if last[0] == 'box':
                        width = float(last[1].split(',')[0])
                    s[3] = (mv[0] + (width + 0.1) * i, mv[1], mv[2])
                    flush(tuple(s))
        elif op in ('box', 'cylinder', 'sphere', 'pyramid', 'cone', 'torus', 'ring'):
            flush(pending)
            pending = [op, args, cur_color, cur_move]
            last = tuple(pending)
        else:
            continue
    flush(pending)


# ---------------------------------------------------------------------------
# Modelos para os .glb com cabecalho quebrado (JSON sem geometria)
# ---------------------------------------------------------------------------
def build_house(mesh, w, h, d, wall=WHITE, roof=ROOF, door=BROWN):
    mesh.box(0, h / 2.0, 0, w, h, d, wall)
    mesh.pyramid(0, h, 0, max(w, d) * 1.08, h * 0.45, roof)
    mesh.box(0, h * 0.28, d / 2.0 + 0.02, w * 0.2, h * 0.5, 0.06, door)
    for sx in (-1, 1):
        mesh.box(sx * w * 0.28, h * 0.62, d / 2.0 + 0.02, w * 0.18, h * 0.2, 0.05, GLASS)


def build_shop(mesh, w, h, d, wall=WHITE, awning=RED):
    mesh.box(0, h / 2.0, 0, w, h, d, wall)
    mesh.box(0, h * 0.82, d / 2.0 + 0.35, w * 0.9, 0.12, 0.8, awning)
    mesh.box(0, h * 0.35, d / 2.0 + 0.03, w * 0.7, h * 0.45, 0.05, GLASS)
    mesh.box(-w * 0.32, h * 0.4, d / 2.0 + 0.04, w * 0.18, h * 0.62, 0.06, BROWN)


def build_trailer(mesh, w, h, d, wall=WHITE):
    mesh.box(0, h * 0.55, 0, w, h * 0.9, d, wall)
    mesh.box(0, h * 0.6, d / 2.0 + 0.02, w * 0.25, h * 0.35, 0.05, BROWN)
    mesh.box(w * 0.3, h * 0.62, d / 2.0 + 0.02, w * 0.2, h * 0.25, 0.05, GLASS)
    for sx in (-0.32, 0.32):
        mesh.cylinder(sx * w, h * 0.12, d * 0.25, h * 0.12, 0.12, DARK, 10, 'x')
        mesh.cylinder(sx * w, h * 0.12, -d * 0.25, h * 0.12, 0.12, DARK, 10, 'x')


def build_vehicle(mesh, w, h, d, kind='car', color=None):
    color = color or RED
    if kind == 'moto':
        mesh.box(0, h * 0.45, 0, w * 0.55, h * 0.35, d * 0.75, color)
        mesh.box(0, h * 0.72, -d * 0.1, w * 0.4, h * 0.2, d * 0.25, DARK)
        mesh.cylinder(0, h * 0.28, d * 0.38, h * 0.28, w * 0.22, BLACK, 12, 'x')
        mesh.cylinder(0, h * 0.28, -d * 0.38, h * 0.28, w * 0.22, BLACK, 12, 'x')
        return
    body_h = h * 0.42
    mesh.box(0, h * 0.32, 0, w, body_h, d, color)
    cab_h = h * 0.34
    if kind == 'van':
        mesh.box(0, h * 0.32 + body_h / 2.0 + cab_h / 2.0, -d * 0.05, w * 0.94, cab_h, d * 0.8, color)
        mesh.box(0, h * 0.32 + body_h / 2.0 + cab_h * 0.55, d * 0.36, w * 0.82, cab_h * 0.5, 0.06, GLASS)
    elif kind == 'pickup':
        mesh.box(0, h * 0.32 + body_h / 2.0 + cab_h / 2.0, d * 0.08, w * 0.9, cab_h, d * 0.4, color)
        mesh.box(0, h * 0.32 + body_h / 2.0 + cab_h * 0.55, d * 0.29, w * 0.8, cab_h * 0.5, 0.06, GLASS)
        mesh.box(0, h * 0.32 + body_h / 2.0 + 0.02, -d * 0.3, w * 0.8, 0.08, d * 0.32, DARK)
    else:  # car / conversivel
        mesh.box(0, h * 0.32 + body_h / 2.0 + cab_h / 2.0, -d * 0.05, w * 0.86, cab_h, d * 0.48, color)
        mesh.box(0, h * 0.32 + body_h / 2.0 + cab_h * 0.55, d * 0.2, w * 0.78, cab_h * 0.5, 0.06, GLASS)
        mesh.box(0, h * 0.32 + body_h / 2.0 + cab_h * 0.55, -d * 0.3, w * 0.78, cab_h * 0.5, 0.06, GLASS)
    wheel_r = h * 0.2
    for sx in (-1, 1):
        for sz in (-1, 1):
            mesh.cylinder(sx * w * 0.46, wheel_r, sz * d * 0.31, wheel_r, w * 0.12, BLACK, 12, 'x')


def build_sign(mesh, kind):
    mesh.cylinder(0, 1.05, 0, 0.04, 2.1, METAL, 8)
    if kind == 'stop':
        mesh.box(0, 2.1, 0.03, 0.55, 0.55, 0.05, RED)
    elif kind == 'speed':
        mesh.box(0, 2.1, 0.03, 0.5, 0.65, 0.05, WHITE)
        mesh.box(0, 2.1, 0.06, 0.38, 0.12, 0.02, BLACK)
    elif kind == 'parking':
        mesh.box(0, 2.1, 0.03, 0.5, 0.5, 0.05, BLUE)
        mesh.box(0, 2.1, 0.06, 0.3, 0.3, 0.02, WHITE)
    elif kind == 'street':
        mesh.box(0, 2.2, 0.03, 0.9, 0.22, 0.05, GREEN)
    else:
        mesh.box(0, 2.1, 0.03, 0.7, 0.35, 0.05, BLUE)


def build_urban_prop(mesh, kind):
    if kind == 'bench':
        mesh.box(0, 0.45, 0, 1.4, 0.08, 0.5, WOOD)
        mesh.box(0, 0.78, -0.21, 1.4, 0.35, 0.07, WOOD)
        for sx in (-0.6, 0.6):
            mesh.box(sx, 0.22, 0, 0.08, 0.45, 0.45, DARK)
    elif kind == 'phone_booth':
        mesh.box(0, 1.1, 0, 0.9, 2.2, 0.9, RED)
        mesh.box(0, 1.25, 0.46, 0.62, 1.2, 0.04, GLASS)
        mesh.box(0, 1.25, -0.46, 0.62, 1.2, 0.04, GLASS)
        mesh.box(0.46, 1.25, 0, 0.04, 1.2, 0.62, GLASS)
        mesh.box(-0.46, 1.25, 0, 0.04, 1.2, 0.62, GLASS)
        mesh.box(0, 2.32, 0, 1.05, 0.12, 1.05, DARK)
    elif kind == 'trash_can':
        mesh.cylinder(0, 0.5, 0, 0.32, 1.0, GRAY, 12)
        mesh.cylinder(0, 1.04, 0, 0.36, 0.1, DARK, 12)
    elif kind == 'lamp_post':
        mesh.cylinder(0, 2.0, 0, 0.08, 4.0, DARK, 8)
        mesh.box(0, 3.95, 0.45, 0.12, 0.1, 0.9, DARK)
        mesh.box(0, 3.82, 0.85, 0.3, 0.18, 0.4, YELLOW)
        mesh.cylinder(0, 0.15, 0, 0.2, 0.3, DARK, 8)
    elif kind == 'atm':
        mesh.box(0, 1.0, 0, 0.8, 2.0, 0.6, GRAY)
        mesh.box(0, 1.25, 0.31, 0.5, 0.35, 0.04, GLASS)
        mesh.box(0, 0.9, 0.31, 0.55, 0.1, 0.05, DARK)
    elif kind == 'fire_escape':
        mesh.box(0, 1.5, 0, 1.6, 0.1, 0.8, METAL)
        for sx in (-0.75, 0.75):
            mesh.cylinder(sx, 2.0, -0.35, 0.03, 0.9, METAL, 6)
            mesh.cylinder(sx, 2.0, 0.35, 0.03, 0.9, METAL, 6)
        mesh.box(0, 1.95, -0.37, 1.6, 0.05, 0.05, METAL)
        for i in range(5):
            mesh.box(-1.3 - i * 0.15, 1.4 - i * 0.25, 0, 0.3, 0.06, 0.6, METAL)
    elif kind == 'hot_dog_vendor':
        mesh.box(0, 0.8, 0, 1.2, 0.5, 0.7, METAL)
        mesh.cylinder(0, 0.3, 0, 0.25, 0.1, BLACK, 10, 'x')
        mesh.cylinder(0.75, 1.4, 0, 0.04, 2.0, METAL, 6)
        mesh.cone(0.75, 2.35, 0, 1.1, 0.45, RED, 10)
    elif kind == 'loteria':
        mesh.box(0, 1.1, 0, 1.6, 2.2, 1.2, GREEN)
        mesh.box(0, 1.9, 0.62, 1.2, 0.4, 0.05, YELLOW)
        mesh.box(0, 1.2, 0.62, 1.1, 0.7, 0.05, GLASS)
    elif kind == 'grille':
        mesh.box(0, 1.0, 0, 1.6, 2.0, 0.08, DARK)
        for i in range(7):
            mesh.cylinder(-0.66 + i * 0.22, 1.0, 0.08, 0.025, 1.9, METAL, 6)
    elif kind == 'fence':
        for i in range(5):
            mesh.box(-1.6 + i * 0.8, 0.6, 0, 0.1, 1.2, 0.1, WOOD)
        mesh.box(0, 0.45, 0, 3.4, 0.12, 0.06, WOOD)
        mesh.box(0, 0.9, 0, 3.4, 0.12, 0.06, WOOD)
    elif kind == 'sidewalk':
        mesh.box(0, -0.05, 0, 2.0, 0.1, 2.0, GRAY)
        for i in range(3):
            mesh.box(-0.65 + i * 0.65, 0.01, 0, 0.06, 0.02, 1.95, DARK)
            mesh.box(0, 0.01, -0.65 + i * 0.65, 1.95, 0.02, 0.06, DARK)
    elif kind == 'tree_autumn':
        mesh.cylinder(0, 1.0, 0, 0.12, 2.0, BROWN, 8)
        mesh.sphere(0, 2.4, 0, 0.9, rgb('C8642A'))
        mesh.sphere(0.5, 2.0, 0.2, 0.55, rgb('D98A2B'))
        mesh.sphere(-0.45, 2.1, -0.25, 0.5, rgb('A84A22'))
    elif kind == 'neon':
        mesh.box(0, 2.2, 0, 1.6, 0.7, 0.15, DARK)
        mesh.box(0, 2.2, 0.09, 1.35, 0.45, 0.04, RED)
        mesh.box(0, 2.2, -0.09, 1.35, 0.45, 0.04, RED)
    elif kind == 'supermarket':
        build_shop(mesh, 3.2, 2.2, 2.2, WHITE, GREEN)
    elif kind == 'gas_station':
        mesh.box(0, 1.4, -0.6, 2.6, 2.8, 1.6, WHITE)
        mesh.box(0, 2.6, 0.6, 2.8, 0.15, 1.8, RED)
        for sx in (-1.1, 1.1):
            mesh.cylinder(sx, 1.3, 0.6, 0.07, 2.6, METAL, 8)
        for sx in (-0.5, 0.5):
            mesh.box(sx, 0.55, 0.3, 0.35, 1.1, 0.45, YELLOW)
    else:
        build_house(mesh, 1.0, 2.0, 1.0)


def build_rouparia(mesh, kind, extra=''):
    if kind == 'bone':
        mesh.cylinder(0, 0.15, 0, 0.22, 0.2, rgb('6A3FA0'), 12, r_top=0.14)
        mesh.box(0, 0.06, 0.28, 0.3, 0.03, 0.22, rgb('6A3FA0'))
    elif kind == 'cabelo':
        cor = rgb('3A2A1F') if 'connor' in extra else (rgb('1C1C1E') if 'dylan' in extra else rgb('2A2420'))
        mesh.sphere(0, 0.16, -0.02, 0.21, cor, 12, 7)
        mesh.sphere(0, 0.07, -0.1, 0.18, cor, 12, 6)
        if 'levi' not in extra:
            mesh.sphere(0, 0.22, 0.12, 0.13, cor, 10, 5)
    elif kind == 'jaqueta':
        c = rgb('5A2A82')
        mesh.box(0, 0, 0, 0.55, 0.7, 0.3, c)
        mesh.box(-0.36, 0.02, 0, 0.18, 0.64, 0.22, c)
        mesh.box(0.36, 0.02, 0, 0.18, 0.64, 0.22, c)
        mesh.box(0, 0.33, 0, 0.4, 0.1, 0.26, rgb('3E1C5E'))
        mesh.box(0, 0.1, 0.16, 0.07, 0.6, 0.03, GREEN)
        mesh.box(-0.18, -0.08, 0.16, 0.13, 0.12, 0.03, rgb('3E1C5E'))
        mesh.box(0.18, -0.08, 0.16, 0.13, 0.12, 0.03, rgb('3E1C5E'))
    elif kind == 'oculos':
        for sx in (-0.11, 0.11):
            mesh.torus(sx, 0.1, 0, 0.1, 0.04, BLACK, 10, 4)
        mesh.box(0, 0.1, 0, 0.12, 0.03, 0.03, BLACK)
    else:
        mesh.box(0, 0, 0, 0.5, 0.6, 0.25, GRAY)


def _clr(c, k):
    return tuple(max(0.0, min(1.0, v * k)) for v in c)


def build_hair(mesh, style='curto', cor=None):
    """Cabelo low poly na cabeca do jogador (centro y=1.70, frente em -Z)."""
    cy = 1.70
    rx, ry, rz = 0.166, 0.182, 0.158
    base = cor or rgb('2E241E')
    esc = _clr(base, 0.78)
    luz = tuple(min(1.0, v * 1.22 + 0.02) for v in base)
    cfg = {
        'curto':  dict(side=102, back=112, tface=52, fhalf=60, fringe=0.068, part=0.0,
                       spikes=0, tuft=0.0, pony=False, long=False),
        'dylan':  dict(side=104, back=116, tface=50, fhalf=60, fringe=0.078, part=0.015,
                       spikes=7, tuft=0.055, pony=False, long=False),
        'levi':   dict(side=92, back=106, tface=54, fhalf=64, fringe=0.058, part=0.045,
                       spikes=0, tuft=0.03, pony=False, long=False),
        'connor': dict(side=99, back=118, tface=51, fhalf=60, fringe=0.072, part=0.05,
                       spikes=0, tuft=0.02, pony=True, long=False),
        'liso':   dict(side=106, back=150, tface=50, fhalf=58, fringe=0.072, part=0.02,
                       spikes=0, tuft=0.015, pony=False, long=True),
    }[style]
    fhalf = math.radians(cfg['fhalf'])
    side_max = math.radians(cfg['side'])
    back_max = math.radians(cfg['back'])
    tface = math.radians(cfg['tface'])

    def keep(tm, am):
        backness = (1.0 + math.cos(am)) * 0.5
        if tm > side_max + (back_max - side_max) * backness:
            return False
        a = abs(am)
        if a < fhalf and tm > tface + math.radians(34) * (a / fhalf) ** 1.6:
            return False
        return True

    mesh.shell(0, cy, 0, rx, ry, rz, base, 36, 18, math.radians(152 if cfg['long'] else 124), keep)

    # franja: mechas na testa
    nfr = 7
    fl = cfg['fringe']
    for i in range(nfr):
        f = i / (nfr - 1)
        x = -0.125 + 0.25 * f
        w = 0.042
        top_y = 1.815 - abs(x) * 0.28
        z0 = -rz * math.sqrt(max(0.05, 1 - (x / rx) ** 2)) + 0.004
        tip_x = x + cfg['part'] * (0.4 + 0.6 * f)
        tip_y = top_y - fl * (0.82 + 0.28 * math.cos(i * 2.1))
        tip_z = z0 - 0.016
        col = luz if i % 3 == 1 else base
        mesh.wedge((x - w / 2, top_y, z0), (x + w / 2, top_y, z0),
                   (tip_x, tip_y, tip_z), (0, 0, -0.015), col)

    # costeletas / laterais na frente das orelhas
    for sx in (-1, 1):
        mesh.wedge((sx * (rx - 0.012), 1.735, -0.045), (sx * (rx - 0.012), 1.735, 0.035),
                   (sx * (rx - 0.004), 1.645, -0.02), (sx * 0.02, 0, 0), base)

    # topete: mechas no alto
    if cfg['tuft'] > 0:
        for i in range(4):
            x = -0.09 + 0.06 * i
            z = -0.05 + 0.04 * ((i % 2) * 2 - 1)
            yb = cy + ry * math.sqrt(max(0.05, 1 - (x / rx) ** 2 - (z / rz) ** 2)) - 0.01
            b = [(x - 0.055, yb, z - 0.035), (x + 0.055, yb, z - 0.035),
                 (x + 0.05, yb, z + 0.04), (x - 0.05, yb, z + 0.04)]
            mesh.pyramid_pts(b, (x + cfg['part'] * 1.4, yb + cfg['tuft'] + 0.012 * i, z + 0.015), luz if i % 2 else base)

    # espigões (estilo bagunçado)
    for i in range(cfg['spikes']):
        a = 2 * math.pi * i / cfg['spikes'] + 0.3
        rad = 0.085 + 0.025 * (i % 2)
        x = rad * math.sin(a)
        z = rad * math.cos(a) * 0.85 - 0.01
        yb = cy + ry * math.sqrt(max(0.05, 1 - (x / rx) ** 2 - (z / rz) ** 2)) - 0.012
        h = 0.05 + 0.022 * ((i * 3) % 4)
        tip = (x * 1.45, yb + h, z * 1.45 - 0.012)
        b = [(x - 0.045, yb, z - 0.032), (x + 0.045, yb, z - 0.032),
             (x + 0.04, yb, z + 0.038), (x - 0.04, yb, z + 0.038)]
        mesh.pyramid_pts(b, tip, luz if i % 3 == 0 else base)

    # rabo de cavalo (Connor)
    if cfg['pony']:
        pts = [(0, 1.80, 0.135), (0, 1.81, 0.20), (0, 1.74, 0.245),
               (0, 1.62, 0.25), (0, 1.49, 0.228), (0, 1.39, 0.19)]
        rr = [0.058, 0.055, 0.062, 0.055, 0.042, 0.016]
        for i in range(len(pts) - 1):
            mesh.tube(pts[i], pts[i + 1], rr[i], rr[i + 1], base if i % 2 else luz if i == 1 else base, 18)
        mesh.tube((0, 1.80, 0.15), (0, 1.805, 0.195), 0.064, 0.064, esc, 20)

    # cabelo liso comprido: cortina atras + mechas laterais
    if cfg['long']:
        mesh.loft([(1.62, 0.160, 0.140, 0, 0.01), (1.53, 0.152, 0.115, 0, 0.055),
                   (1.44, 0.140, 0.085, 0, 0.075), (1.37, 0.120, 0.055, 0, 0.085)],
                  base, 20, math.radians(102), math.radians(258))
        for sx in (-1, 1):
            mesh.loft([(1.70, 0.045, 0.060, sx * 0.150, -0.01), (1.58, 0.044, 0.052, sx * 0.162, -0.008),
                       (1.47, 0.032, 0.038, sx * 0.168, -0.002), (1.40, 0.014, 0.02, sx * 0.168, 0.004)],
                      base, 14)


def build_jacket(mesh, style='joker'):
    """Jaqueta low poly no torso do jogador (ombros ~y1.52, frente em -Z)."""
    pal = {
        'joker':  dict(body=rgb('5A2A82'), dark=rgb('3E1C5E'), trim=rgb('7E4CB4'),
                       accent=rgb('4CD964'), cuff=rgb('33164E')),
        'coringa': dict(body=rgb('54267A'), dark=rgb('35164F'), trim=rgb('8A56C2'),
                        accent=rgb('7CDB4F'), cuff=rgb('2C1244')),
        'couro':  dict(body=rgb('2B2932'), dark=rgb('1A191F'), trim=rgb('45424E'),
                       accent=rgb('B9BEC6'), cuff=rgb('16151A')),
        'couro_marrom': dict(body=rgb('5A3A26'), dark=rgb('3A2418'), trim=rgb('7A5438'),
                             accent=rgb('D9C08A'), cuff=rgb('2E1C12')),
    }[style]
    body, dark, trim = pal['body'], pal['dark'], pal['trim']
    accent, cuff = pal['accent'], pal['cuff']
    high = _clr(body, 1.18)

    def fz(x, y):
        # profundidade da frente do torso na altura y
        if y < 1.20:
            fr = (y - 1.075) / 0.125
            rxz, rzz = 0.335 + 0.010 * fr, 0.285 + 0.010 * fr
        elif y < 1.38:
            fr = (y - 1.20) / 0.18
            rxz, rzz = 0.345 + 0.023 * fr, 0.295 + 0.010 * fr
        elif y < 1.48:
            fr = (y - 1.38) / 0.10
            rxz, rzz = 0.368 + 0.007 * fr, 0.305 - 0.003 * fr
        else:
            fr = min(1.0, (y - 1.48) / 0.10)
            rxz, rzz = 0.375 - 0.155 * fr, 0.302 - 0.107 * fr
        q = max(0.04, 1.0 - (x / max(rxz, 0.05)) ** 2)
        return -rzz * math.sqrt(q)

    # corpo
    mesh.loft([(1.075, 0.335, 0.285), (1.20, 0.345, 0.295), (1.38, 0.368, 0.305),
               (1.48, 0.375, 0.302), (1.525, 0.345, 0.285), (1.558, 0.302, 0.252),
               (1.578, 0.22, 0.195)], body, 14, caps=True)
    # barra (hem)
    mesh.loft([(1.055, 0.345, 0.295), (1.105, 0.348, 0.298)], dark, 14)
    # mangas
    for sx in (-1, 1):
        cx = sx * 0.452
        mesh.sphere(cx - sx * 0.02, 1.485, 0.0, 0.142, body, 10, 5)
        mesh.loft([(1.50, 0.132, 0.145, cx, 0.0), (1.34, 0.116, 0.132, cx, 0.0),
                   (1.19, 0.104, 0.118, cx, 0.0), (1.095, 0.096, 0.105, cx, 0.0)], body, 10, caps=True)
        mesh.loft([(1.045, 0.104, 0.112, cx, 0.0), (1.10, 0.106, 0.114, cx, 0.0)], cuff, 10)

    # gola alta aberta na frente
    mesh.loft([(1.548, 0.242, 0.222), (1.625, 0.205, 0.175)], dark, 10,
              math.radians(48), math.radians(312))
    mesh.loft([(1.625, 0.205, 0.175), (1.635, 0.198, 0.168)], trim, 10,
              math.radians(48), math.radians(312))

    # lapelas (V no peito): painel unico e limpo de cada lado
    for sx in (-1, 1):
        pts = [(sx * 0.235, 1.512), (sx * 0.072, 1.532), (sx * 0.030, 1.335), (sx * 0.135, 1.385)]
        p = [(px, py, fz(px, py) - 0.020) for px, py in pts]
        mesh.quad(p[0], p[1], p[2], p[3], trim)
        q = [(px, py, fz(px, py) - 0.013) for px, py in pts]
        mesh.quad(q[3], q[2], q[1], q[0], _clr(trim, 0.8))
        # dobra interna mais clara, junto a abertura
        inner = [(sx * 0.072, 1.532), (sx * 0.046, 1.40), (sx * 0.030, 1.335), (sx * 0.052, 1.40)]
        pi = [(px, py, fz(px, py) - 0.023) for px, py in inner]
        mesh.tri(pi[0], pi[1], pi[2], high)

    # ziper / abertura frontal
    mesh.box(0, 1.285, fz(0, 1.285) - 0.012, 0.038, 0.40, 0.020, accent)
    mesh.box(0, 1.49, fz(0, 1.49) - 0.012, 0.030, 0.075, 0.020, accent)
    # puxador do ziper
    mesh.box(0, 1.44, fz(0, 1.44) - 0.028, 0.05, 0.045, 0.016, accent)

    # bolsos (filetes inclinados nas laterais)
    for sx in (-1, 1):
        x0, x1 = sx * 0.14, sx * 0.235
        y0, y1 = 1.215, 1.18
        p = [(x0, y0 + 0.02, fz(x0, y0) - 0.014), (x1, y0 + 0.075, fz(x1, y0) - 0.014),
             (x1, y1 + 0.065, fz(x1, y1) - 0.014), (x0, y1 + 0.012, fz(x0, y1) - 0.014)]
        mesh.quad(p[0], p[1], p[2], p[3], dark)

    # estilo Joker/coringa: faixa de acabamento na barra
    if style in ('joker', 'coringa'):
        mesh.box(0, 1.10, fz(0, 1.10) - 0.014, 0.13, 0.03, 0.02, accent)
    elif style == 'couro':
        # tiras e rebites de couro
        for sy in (1.16, 1.38):
            mesh.loft([(sy, 0.352, 0.302), (sy + 0.028, 0.354, 0.304)], _clr(dark, 0.9), 14)
        for sx in (-1, 1):
            for k in range(3):
                a = math.radians((sx * 90) + (k - 1) * 28)
                x, z = 0.362 * math.sin(a), -0.302 * math.cos(a)
                mesh.box(x, 1.30, z - 0.006, 0.03, 0.03, 0.03, accent)


def build_mannequin(mesh):
    """Corpo simples do jogador para conferir roupas e cabelo no lugar certo."""
    pele = SKIN
    camisa = rgb('DCD8CE')
    calca = rgb('3A4352')
    sapato = rgb('22252B')
    for sx in (-1, 1):
        mesh.cylinder(sx * 0.115, 0.72, 0, 0.095, 0.64, calca, 10)
        mesh.box(sx * 0.115, 0.36, -0.04, 0.17, 0.12, 0.30, sapato)
    # tronco com camisa
    mesh.loft([(1.02, 0.30, 0.235), (1.20, 0.325, 0.25), (1.38, 0.345, 0.265),
               (1.50, 0.33, 0.245), (1.545, 0.20, 0.17)], camisa, 12, caps=True)
    # mangas curtas e bracos
    for sx in (-1, 1):
        mesh.sphere(sx * 0.405, 1.465, 0.0, 0.112, camisa, 10, 5)
        mesh.loft([(1.49, 0.115, 0.125, sx * 0.425, 0.0), (1.31, 0.105, 0.115, sx * 0.425, 0.0)], camisa, 10, caps=True)
        mesh.loft([(1.06, 0.072, 0.078, sx * 0.435, 0.0), (1.33, 0.078, 0.085, sx * 0.435, 0.0)], pele, 9, caps=True)
        mesh.sphere(sx * 0.438, 1.02, 0.0, 0.082, pele, 9, 5)
    # pescoco e cabeca
    mesh.cylinder(0, 1.58, 0, 0.068, 0.13, pele, 10)
    mesh.shell(0, 1.70, 0, 0.155, 0.170, 0.145, pele, 16, 10)
    # orelhas, nariz e olhos para dar frente ao rosto
    for sx in (-1, 1):
        mesh.sphere(sx * 0.152, 1.695, 0.01, 0.038, pele, 8, 5)
        mesh.box(sx * 0.058, 1.722, -0.138, 0.036, 0.022, 0.022, rgb('2A2420'))
        mesh.box(sx * 0.058, 1.742, -0.142, 0.05, 0.012, 0.02, rgb('4A3628'))
    mesh.wedge((-0.022, 1.70, -0.142), (0.022, 1.70, -0.142), (0.0, 1.665, -0.175), (0, 0, -0.02), pele)
    mesh.wedge((-0.05, 1.632, -0.128), (0.05, 1.632, -0.128), (0.0, 1.612, -0.135), (0, 0, -0.02), rgb('8A4A42'))


def build_phone(mesh):
    mesh.box(0, 0.4, 0, 0.32, 0.65, 0.06, DARK)
    mesh.box(0, 0.42, 0.035, 0.26, 0.52, 0.02, GLASS)


def build_mailbox(mesh):
    mesh.cylinder(0, 0.5, 0, 0.05, 1.0, WOOD, 8)
    mesh.box(0, 1.15, 0, 0.5, 0.35, 0.4, BLUE)
    mesh.cylinder(0, 1.33, 0, 0.2, 0.4, BLUE, 10, 'x')
    mesh.box(0.26, 1.2, 0, 0.04, 0.2, 0.06, RED)


# ---------------------------------------------------------------------------
# Reparo do tamanho de cabecalho (tamanho real - 8)
# ---------------------------------------------------------------------------
def repair_header(path):
    data = open(path, 'rb').read()
    if data[:4] != b'glTF' or len(data) < 20 or data[16:20] != b'JSON':
        return False
    jlen = struct.unpack('<I', data[12:16])[0]
    bin_off = 20 + jlen
    if bin_off + 8 > len(data):
        return False
    bin_len = struct.unpack('<I', data[bin_off:bin_off + 4])[0]
    new_total = len(data)
    expected_bin = new_total - bin_off - 8
    patched = bytearray(data)
    struct.pack_into('<I', patched, 8, new_total)
    struct.pack_into('<I', patched, bin_off, expected_bin)
    if bin_len != expected_bin:
        # recorta espaco extra se o campo antigo era maior que o arquivo
        patched = patched[:bin_off + 8 + expected_bin]
    with open(path, 'wb') as f:
        f.write(patched)
    return True


def gable_roof(mesh, cx, cy, cz, w, d, h_roof, color, overhang=0.14, axis='x'):
    x0, x1 = cx - w / 2.0 - overhang, cx + w / 2.0 + overhang
    z0, z1 = cz - d / 2.0 - overhang, cz + d / 2.0 + overhang
    if axis == 'x':
        zc = cz
        mesh.quad((x0, cy, z1), (x1, cy, z1), (x1, cy + h_roof, zc), (x0, cy + h_roof, zc), color)
        mesh.quad((x1, cy, z0), (x0, cy, z0), (x0, cy + h_roof, zc), (x1, cy + h_roof, zc), color)
        mesh.tri((x1, cy, z0), (x1, cy, z1), (x1, cy + h_roof, zc), color)
        mesh.tri((x0, cy, z1), (x0, cy, z0), (x0, cy + h_roof, zc), color)
    else:
        xc = cx
        mesh.quad((x0, cy, z0), (x0, cy, z1), (xc, cy + h_roof, z1), (xc, cy + h_roof, z0), color)
        mesh.quad((x1, cy, z1), (x1, cy, z0), (xc, cy + h_roof, z0), (xc, cy + h_roof, z1), color)
        mesh.tri((x0, cy, z1), (x1, cy, z1), (xc, cy + h_roof, z1), color)
        mesh.tri((x1, cy, z0), (x0, cy, z0), (xc, cy + h_roof, z0), color)


def sem_house(mesh, w=2.2, h=1.9, d=1.8, wall=WHITE, roof=ROOF, door=BROWN,
              floors=1, veranda=False, chimney=False, base=None, axis='x'):
    if base:
        mesh.box(0, 0.12, 0, w + 0.16, 0.24, d + 0.16, base)
        y0 = 0.24
    else:
        y0 = 0.0
    mesh.box(0, y0 + (h - y0) / 2.0, 0, w, h - y0, d, wall)
    gable_roof(mesh, 0, h, 0, w, d, h * 0.4, roof, axis=axis)
    mesh.box(w * 0.28, 0.28 + (h - 0.24) * 0.28, d / 2.0 + 0.03, w * 0.16, (h - 0.24) * 0.56, 0.05, door)
    if floors >= 2:
        ys = [h * 0.3, h * 0.72]
    else:
        ys = [h * 0.6]
    for fy in ys:
        for sx in (-0.3, 0.06):
            if abs(sx - 0.28) < 0.05:
                continue
            mesh.box(sx * w, fy, d / 2.0 + 0.03, w * 0.17, h * 0.18, 0.05, GLASS)
    # janelas laterais
    for sx in (-1, 1):
        mesh.box(sx * (w / 2.0 + 0.03), ys[-1], 0, 0.05, h * 0.18, d * 0.3, GLASS)
    if veranda:
        mesh.box(0, 0.12, d / 2.0 + 0.45, w * 0.9, 0.12, 0.9, WOOD)
        for sx in (-w * 0.4, w * 0.4):
            mesh.cylinder(sx, h * 0.36, d / 2.0 + 0.82, 0.05, h * 0.68, WHITE, 8)
        mesh.box(0, h * 0.72, d / 2.0 + 0.45, w * 0.98, 0.09, 1.0, roof)
    if chimney:
        mesh.box(w * 0.28, h + h * 0.22, -d * 0.18, 0.22, h * 0.36, 0.22, rgb('8A5A44'))


def sem_shop(mesh, wall=WHITE, awning=RED, sign=RED, w=2.6, h=2.2, d=2.0, door=BROWN):
    mesh.box(0, h / 2.0, 0, w, h, d, wall)
    mesh.box(0, h + 0.07, 0, w + 0.14, 0.14, d + 0.14, sign)
    mesh.box(0, h * 0.73, d / 2.0 + 0.3, w * 0.94, 0.09, 0.72, awning)
    mesh.box(0, h * 0.72, d / 2.0 + 0.52, w * 0.94, 0.05, 0.14, WHITE)
    mesh.box(-w * 0.13, h * 0.36, d / 2.0 + 0.03, w * 0.52, h * 0.4, 0.05, GLASS)
    mesh.box(-w * 0.13, h * 0.36, d / 2.0 + 0.06, w * 0.42, h * 0.12, 0.02, sign)
    mesh.box(w * 0.34, h * 0.3, d / 2.0 + 0.04, w * 0.16, h * 0.56, 0.06, door)
    mesh.box(0, h * 0.9, d / 2.0 + 0.05, w * 0.55, h * 0.11, 0.05, sign)


def sem_trailer(mesh, wall=WHITE, strip=None, awning=False, w=2.8, h=1.5, d=1.3):
    strip = strip or rgb('4F6D8A')
    mesh.box(0, 0.32 + (h - 0.32) / 2.0, 0, w, h - 0.32, d, wall)
    mesh.box(0, h * 0.66, d / 2.0 + 0.03, w * 0.22, h * 0.3, 0.05, GLASS)
    mesh.box(-w * 0.28, h * 0.66, d / 2.0 + 0.03, w * 0.18, h * 0.3, 0.05, GLASS)
    mesh.box(w * 0.34, h * 0.42, d / 2.0 + 0.04, w * 0.13, h * 0.52, 0.06, strip)
    mesh.box(0, h + 0.02, 0, w + 0.12, 0.08, d + 0.12, strip)
    for sx in (-w * 0.28, w * 0.28):
        mesh.cylinder(sx, 0.28, d * 0.42, 0.28, 0.16, BLACK, 12, 'x')
        mesh.cylinder(sx, 0.28, -d * 0.42, 0.28, 0.16, BLACK, 12, 'x')
    mesh.box(w / 2.0 + 0.25, 0.32, 0, 0.5, 0.08, 0.08, METAL)
    if awning:
        mesh.box(0, h * 0.78, d / 2.0 + 0.42, w * 0.8, 0.07, 0.8, rgb('C0503A'))


def sem_tree(mesh, style='leafy', scale=1.0, trunk=WOOD, leaf=GREEN, fruit=None):
    s = scale
    if style == 'palm':
        mesh.cylinder(0, 1.4 * s, 0, 0.13 * s, 2.8 * s, rgb('8A6A45'), 8, r_top=0.09 * s)
        top = (0, 2.8 * s, 0)
        for i in range(7):
            a = 2 * math.pi * i / 7
            dx, dz = math.cos(a), math.sin(a)
            px, pz = -dz, dx
            b0 = (dx * 0.12 * s, top[1], dz * 0.12 * s)
            m0 = (dx * 0.95 * s, top[1] - 0.15 * s, dz * 0.95 * s)
            tip = (dx * 1.75 * s, top[1] - 0.75 * s, dz * 1.75 * s)
            w0 = 0.06 * s
            w1 = 0.26 * s
            bl = (b0[0] + px * w0, b0[1], b0[2] + pz * w0)
            br = (b0[0] - px * w0, b0[1], b0[2] - pz * w0)
            ml = (m0[0] + px * w1, m0[1], m0[2] + pz * w1)
            mr = (m0[0] - px * w1, m0[1], m0[2] - pz * w1)
            mesh.quad(bl, br, mr, ml, leaf)
            mesh.tri(ml, mr, tip, leaf)
        mesh.sphere(0, 2.68 * s, 0, 0.24 * s, rgb('7A5A34'))
        return
    if style == 'pine':
        mesh.cylinder(0, 0.7 * s, 0, 0.14 * s, 1.4 * s, trunk, 8)
        mesh.cone(0, 1.0 * s, 0, 0.9 * s, 1.3 * s, leaf, 10)
        mesh.cone(0, 1.9 * s, 0, 0.7 * s, 1.2 * s, leaf, 10)
        mesh.cone(0, 2.7 * s, 0, 0.48 * s, 1.1 * s, leaf, 10)
        return
    mesh.cylinder(0, 0.95 * s, 0, 0.14 * s, 1.9 * s, trunk, 8, r_top=0.1 * s)
    mesh.sphere(0, 2.35 * s, 0, 0.9 * s, leaf)
    mesh.sphere(0.55 * s, 2.05 * s, 0.2 * s, 0.6 * s, leaf)
    mesh.sphere(-0.5 * s, 2.1 * s, -0.2 * s, 0.55 * s, leaf)
    if fruit:
        for fx, fy, fz in ((0.35, 2.55, 0.55), (-0.55, 2.35, 0.35), (0.55, 2.0, -0.45), (-0.1, 2.75, -0.6)):
            mesh.sphere(fx * s, fy * s, fz * s, 0.13 * s, fruit)


def sem_fountain(mesh, w=2.2):
    r = w / 2.0
    mesh.cylinder(0, 0.25, 0, r, 0.5, rgb('B7B2A6'), 16)
    mesh.cylinder(0, 0.53, 0, r * 0.86, 0.08, rgb('5AA6C9'), 16)
    mesh.cylinder(0, 0.85, 0, 0.16, 0.7, rgb('B7B2A6'), 10)
    mesh.cylinder(0, 1.22, 0, 0.55, 0.12, rgb('B7B2A6'), 14)
    mesh.cylinder(0, 1.3, 0, 0.42, 0.05, rgb('5AA6C9'), 14)
    mesh.cylinder(0, 1.75, 0, 0.07, 0.9, rgb('9FD4EA'), 8)


def sem_bank(mesh):
    w, h, d = 3.2, 2.2, 2.2
    mesh.box(0, 0.2, 0, w + 0.3, 0.4, d + 0.3, rgb('CFC8B8'))
    mesh.box(0, 0.4 + h / 2.0, 0, w, h, d, rgb('E5DFD0'))
    for sx in (-1.2, -0.4, 0.4, 1.2):
        mesh.cylinder(sx, 1.45, d / 2.0 + 0.18, 0.11, 2.1, WHITE, 10)
    gable_roof(mesh, 0, 2.6, 0, w, d, 0.55, rgb('C9BFA8'))
    mesh.box(0, 2.72, 0, w + 0.2, 0.16, d + 0.2, rgb('C9BFA8'))
    mesh.box(0, 1.25, d / 2.0 + 0.03, 0.55, 1.25, 0.05, rgb('4B3A2A'))
    mesh.box(0, 2.45, d / 2.0 + 0.03, 1.4, 0.28, 0.05, rgb('3E5F7A'))
    for sx in (-1.6, 1.6):
        mesh.box(sx, 1.6, 0, 0.05, 0.8, 0.8, GLASS)


def sem_booth(mesh):
    mesh.box(0, 1.0, 0, 1.5, 2.0, 1.4, rgb('E3E6E8'))
    mesh.box(0, 2.12, 0, 1.8, 0.14, 1.7, rgb('3E6C8E'))
    mesh.box(0, 1.3, 0.71, 1.1, 0.6, 0.05, GLASS)
    mesh.box(0, 0.95, 0.82, 1.2, 0.08, 0.25, WOOD)
    mesh.box(-0.45, 0.7, -0.71, 0.45, 1.2, 0.05, rgb('5E7A8E'))
    mesh.box(0, 1.85, 0.71, 0.8, 0.22, 0.05, rgb('3E6C8E'))


def sem_trash_small(mesh):
    mesh.cylinder(0, 0.45, 0, 0.3, 0.9, rgb('4C7A4E'), 12)
    mesh.cylinder(0, 0.93, 0, 0.34, 0.08, rgb('2F4D31'), 12)
    mesh.cylinder(0, 1.0, 0, 0.12, 0.08, rgb('2F4D31'), 8)


def sem_trash_public(mesh):
    mesh.box(0, 0.6, 0, 1.1, 1.0, 0.8, rgb('3F6B45'))
    mesh.box(0, 1.14, -0.05, 1.16, 0.12, 0.86, rgb('2A4830'))
    mesh.box(0, 0.3, 0.41, 0.7, 0.3, 0.04, rgb('2A4830'))
    for sx in (-0.42, 0.42):
        mesh.cylinder(sx, 0.09, 0.32, 0.09, 0.08, BLACK, 8, 'x')


def sem_info_board(mesh):
    for sx in (-0.65, 0.65):
        mesh.cylinder(sx, 1.05, 0, 0.06, 2.1, rgb('6B4A2F'), 8)
    mesh.box(0, 1.75, 0, 1.55, 0.95, 0.08, rgb('2F6B8E'))
    mesh.box(0, 1.75, 0.06, 1.35, 0.75, 0.03, rgb('E8E4DA'))
    mesh.box(0, 2.32, 0, 1.8, 0.12, 0.3, rgb('6B4A2F'))
    mesh.box(0, 0.55, 0, 1.1, 0.06, 0.25, rgb('6B4A2F'))


def sem_planter(mesh):
    mesh.box(0, 0.25, 0, 1.6, 0.5, 0.55, rgb('8A5A3A'))
    mesh.box(0, 0.52, 0, 1.5, 0.06, 0.45, rgb('4A3828'))
    for i, x in enumerate((-0.55, -0.18, 0.18, 0.55)):
        mesh.cylinder(x, 0.72, 0, 0.035, 0.34, rgb('3F7D3F'), 6)
        cor = [rgb('D93B4A'), rgb('E9C23A'), rgb('E88A3C'), rgb('D95A9A')][i]
        mesh.sphere(x, 0.95, 0, 0.13, cor)
        mesh.sphere(x - 0.08, 0.88, 0.06, 0.09, rgb('4E9A4E'))


def sem_hoe(mesh, blade_color):
    mesh.cylinder(0, 0.85, 0, 0.05, 1.7, rgb('8A5A34'), 8)
    mesh.box(0, 1.66, 0, 0.11, 0.16, 0.11, DARK)
    mesh.box(0.2, 0.07, 0, 0.55, 0.09, 0.34, blade_color)
    mesh.box(0.03, 0.16, 0, 0.16, 0.2, 0.14, blade_color)


def sem_watering_can(mesh):
    c = rgb('3E7CB0')
    mesh.cylinder(0, 0.35, 0, 0.3, 0.7, c, 14)
    mesh.cylinder(0, 0.72, 0, 0.32, 0.06, rgb('2C5E8A'), 14)
    mesh.box(0.48, 0.55, 0, 0.55, 0.09, 0.09, rgb('2C5E8A'))
    mesh.cylinder(0.78, 0.55, 0, 0.13, 0.14, rgb('2C5E8A'), 10, 'x')
    mesh.torus(0, 0.7, -0.32, 0.26, 0.05, rgb('2C5E8A'), 12, 6)


def sem_seed_packet(mesh):
    mesh.box(0, 0.42, 0, 0.55, 0.8, 0.06, rgb('E8D8A8'))
    mesh.box(0, 0.58, 0.04, 0.45, 0.3, 0.02, rgb('3E8E4E'))
    mesh.box(0, 0.32, 0.04, 0.45, 0.12, 0.02, rgb('C8643A'))
    mesh.sphere(-0.08, 0.06, 0.22, 0.08, rgb('C8B078'))
    mesh.sphere(0.1, 0.06, 0.3, 0.08, rgb('B89C60'))
    mesh.sphere(0.0, 0.06, 0.4, 0.07, rgb('D8C890'))


def sem_fertilizer(mesh):
    mesh.box(0, 0.42, 0, 0.7, 0.84, 0.5, rgb('6E8A45'))
    mesh.box(0, 0.88, 0, 0.72, 0.14, 0.52, rgb('56703A'))
    mesh.box(0, 0.56, 0.26, 0.42, 0.34, 0.03, rgb('D9D2A0'))
    mesh.sphere(0.1, 0.6, 0.28, 0.09, rgb('3F7D3F'))
    mesh.sphere(-0.12, 0.52, 0.28, 0.08, rgb('3F7D3F'))


def sem_restroom(mesh):
    mesh.box(0, 1.05, 0, 2.2, 2.1, 1.6, WHITE)
    mesh.box(0, 2.18, 0, 2.4, 0.16, 1.8, rgb('5E8AA8'))
    mesh.box(-0.55, 0.75, 0.83, 0.5, 1.5, 0.05, rgb('4E7C9A'))
    mesh.box(0.55, 0.75, 0.83, 0.5, 1.5, 0.05, rgb('9A4E62'))
    mesh.box(0, 1.55, 0.83, 1.1, 0.16, 0.05, rgb('5E8AA8'))


def sem_cart(mesh):
    mesh.box(0, 0.72, 0, 1.3, 0.4, 0.8, WOOD)
    for sz in (-0.5, 0.5):
        mesh.cylinder(0, 0.36, sz, 0.36, 0.12, BLACK, 12, 'x')
    mesh.box(-0.9, 0.85, 0, 0.5, 0.07, 0.07, DARK)
    mesh.box(-0.9, 0.85, 0.3, 0.5, 0.07, 0.07, DARK)
    mesh.box(0.15, 1.0, 0, 0.5, 0.28, 0.5, rgb('C9A45A'))
    mesh.box(-0.25, 0.98, 0.1, 0.35, 0.2, 0.4, rgb('9A6A3A'))


def sem_road_stripes(mesh):
    for i in range(4):
        mesh.box(-1.35 + i * 0.9, 0.02, 0, 0.55, 0.04, 0.7, WHITE)


def sem_traffic_signal(mesh):
    mesh.cylinder(0, 1.5, 0, 0.07, 3.0, DARK, 8)
    mesh.box(0, 2.6, 0.14, 0.32, 0.95, 0.28, BLACK)
    for i, c in enumerate((rgb('C0392B'), rgb('E0B93A'), rgb('3F9A4E'))):
        mesh.sphere(0, 2.9 - i * 0.3, 0.3, 0.1, c)


def sem_gas_station(mesh):
    build_urban_prop(mesh, 'gas_station')


SEMANTIC = {
    'Models/acougue.glb': lambda m: sem_shop(m, rgb('F0E2C4'), RED, rgb('7A1F1F')),
    'Models/agricultura/adubo_organico.glb': lambda m: sem_fertilizer(m),
    'Models/agricultura/enxada_acesso.glb': lambda m: sem_hoe(m, rgb('8E8E8E')),
    'Models/agricultura/enxada_ouro.glb': lambda m: sem_hoe(m, rgb('D9B44A')),
    'Models/agricultura/enxada_prata.glb': lambda m: sem_hoe(m, rgb('C8CDD3')),
    'Models/agricultura/regador_grande.glb': lambda m: sem_watering_can(m),
    'Models/agricultura/semente_pacifica.glb': lambda m: sem_seed_packet(m),
    'Models/american/building_terrace.glb': lambda m: sem_house(m, 2.6, 3.0, 2.0, rgb('D9D2C4'), rgb('5A4A48'), floors=2, base=rgb('9A8F80')),
    'Models/american/building_terrace2.glb': lambda m: sem_house(m, 2.4, 3.3, 2.0, rgb('C98B6B'), rgb('4A3C3A'), floors=2, base=rgb('8A6A58')),
    'Models/american/house_suburbano.glb': lambda m: sem_house(m, 2.5, 1.9, 2.1, rgb('E8E0CF'), rgb('6B4A3A'), veranda=True, chimney=True),
    'Models/american/house_suburbano2.glb': lambda m: sem_house(m, 2.6, 2.1, 2.1, rgb('E3E7EA'), rgb('4F5E70'), chimney=True),
    'Models/american/trailer_antigo.glb': lambda m: sem_trailer(m, rgb('D9CDB8'), rgb('8A6A4A')),
    'Models/american/trailer_double.glb': lambda m: sem_trailer(m, rgb('D8D2C4'), rgb('5A6A7A'), w=3.4, d=1.6),
    'Models/american/trailer_luxo.glb': lambda m: sem_trailer(m, rgb('F0EDE6'), rgb('B58A3A'), awning=True),
    'Models/american/trailer_park.glb': lambda m: sem_trailer(m, rgb('C9D2D8'), rgb('3E6C8E'), awning=True),
    'Models/arvore/fruitaria.glb': lambda m: sem_tree(m, 'leafy', 1.0, leaf=rgb('3F8A3F'), fruit=rgb('D94A3A')),
    'Models/arvore/mini.glb': lambda m: sem_tree(m, 'leafy', 0.6, leaf=rgb('3F7D3F'), fruit=rgb('E0B93A')),
    'Models/arvore/outono.glb': lambda m: sem_tree(m, 'leafy', 1.0, leaf=rgb('C8642A')),
    'Models/arvore/sombra.glb': lambda m: sem_tree(m, 'leafy', 1.25, leaf=rgb('2F6B35')),
    'Models/arvore_media.glb': lambda m: sem_tree(m, 'leafy', 1.1),
    'Models/arvore_pequena.glb': lambda m: sem_tree(m, 'leafy', 0.75, leaf=rgb('4E9A4E')),
    'Models/banheiro_publico.glb': lambda m: sem_restroom(m),
    'Models/bank.glb': lambda m: sem_bank(m),
    'Models/canteiro_flores.glb': lambda m: sem_planter(m),
    'Models/casinha_colorida.glb': lambda m: sem_house(m, 1.9, 1.6, 1.6, rgb('3FB59B'), rgb('B5432F'), WHITE),
    'Models/casinha_estilo_antigo.glb': lambda m: sem_house(m, 2.1, 1.9, 1.8, rgb('D9CDB4'), rgb('6B4A3A')),
    'Models/casinha_favela.glb': lambda m: sem_house(m, 1.5, 1.3, 1.4, rgb('B5694A'), rgb('8A9199')),
    'Models/casinha_madeira.glb': lambda m: sem_house(m, 1.8, 1.5, 1.6, rgb('A9794C'), rgb('5A3B2A')),
    'Models/casinha_media.glb': lambda m: sem_house(m, 2.3, 2.4, 2.0, rgb('EDE4CE'), rgb('B5563C'), floors=2),
    'Models/casinha_pequena.glb': lambda m: sem_house(m, 1.6, 1.4, 1.5, WHITE, rgb('7A4A2B')),
    'Models/casinha_popular_01.glb': lambda m: sem_house(m, 1.8, 1.5, 1.6, rgb('BFD4DE'), rgb('5E6B75')),
    'Models/casinha_popular_02.glb': lambda m: sem_house(m, 1.8, 1.5, 1.6, rgb('E9C9A8'), rgb('7A4A2B')),
    'Models/casinha_simples.glb': lambda m: sem_house(m, 1.7, 1.4, 1.5, rgb('E8E2D4'), rgb('8A5A44')),
    'Models/casinha_varanda.glb': lambda m: sem_house(m, 2.2, 1.8, 1.7, rgb('F0E4CC'), rgb('6B3A2E'), veranda=True),
    'Models/colonial.glb': lambda m: sem_house(m, 2.4, 2.4, 2.1, rgb('EDE6D6'), rgb('3E3A3A'), floors=2, base=rgb('C9C0AE'), chimney=True),
    'Models/comercio/farmacia.glb': lambda m: sem_shop(m, WHITE, rgb('2F9A5A'), rgb('1F7A45')),
    'Models/comercio/lanchonete.glb': lambda m: sem_shop(m, rgb('F0D9A8'), RED, YELLOW),
    'Models/comercio/livraria.glb': lambda m: sem_shop(m, rgb('E3D5B8'), rgb('3E5F8A'), rgb('3E5F8A')),
    'Models/comercio/mercadinho.glb': lambda m: sem_shop(m, rgb('F0E8D0'), rgb('D98A2B'), rgb('C06A1F')),
    'Models/comercio/post_office.glb': lambda m: sem_shop(m, rgb('E0E6EC'), rgb('2F5E9A'), rgb('D9B44A')),
    'Models/cottage.glb': lambda m: sem_house(m, 2.0, 1.7, 1.8, rgb('EFE0C4'), rgb('6B4A3A'), veranda=True),
    'Models/doceria.glb': lambda m: sem_shop(m, rgb('F3D6DD'), rgb('C0507A'), rgb('9A3A5E')),
    'Models/fonte_pequena.glb': lambda m: sem_fountain(m, 1.6),
    'Models/fonte_publica.glb': lambda m: sem_fountain(m, 2.4),
    'Models/guiche_atendimento.glb': lambda m: sem_booth(m),
    'Models/lanchonete.glb': lambda m: sem_shop(m, rgb('F0D9A8'), rgb('E07A2B'), rgb('C0501F')),
    'Models/laundry.glb': lambda m: sem_shop(m, rgb('DCE8EE'), rgb('3E8AB0'), rgb('2F6A8A')),
    'Models/livraria.glb': lambda m: sem_shop(m, rgb('E3D5B8'), rgb('7A3A5A'), rgb('5E2A45')),
    'Models/lixo_pequeno.glb': lambda m: sem_trash_small(m),
    'Models/lixo_publico.glb': lambda m: sem_trash_public(m),
    'Models/mercadinho.glb': lambda m: sem_shop(m, rgb('F0E8D0'), rgb('3F8A4E'), rgb('2F6A3A')),
    'Models/mercearia.glb': lambda m: sem_shop(m, rgb('EFE3C4'), rgb('C0A03A'), rgb('8A7020')),
    'Models/painel_info.glb': lambda m: sem_info_board(m),
    'Models/palmeira.glb': lambda m: sem_tree(m, 'palm', 1.0),
    'Models/perfumaria.glb': lambda m: sem_shop(m, rgb('E8DCF0'), rgb('8A5AA8'), rgb('6A3A88')),
    'Models/posto_combustivel.glb': lambda m: sem_gas_station(m),
    'Models/ranch.glb': lambda m: sem_house(m, 2.6, 1.9, 2.0, rgb('E0CCAA'), rgb('6B3A2A'), veranda=True, chimney=True),
    'Models/sinal_transito.glb': lambda m: sem_traffic_signal(m),
    'Models/sinalizacao/faixa.glb': lambda m: sem_road_stripes(m),
    'Models/veiculos/carrinho_antigo.glb': lambda m: sem_cart(m),
    'Models/veiculos/carro_antigo.glb': lambda m: build_vehicle(m, 1.8, 1.5, 3.6, 'car', rgb('7A3A2A')),
}


DESC_RE = re.compile(rb'result\s*=\s*([^\r\n]+)')


def main():
    fixed = {'descricao': 0, 'stub': 0, 'nome': 0, 'cabecalho': 0, 'extra': 0}

    # 1. Cabecalho off-by-8
    for path in sorted(glob.glob(os.path.join(REPO, 'Models/**/*.glb'), recursive=True)):
        data = open(path, 'rb').read(20)
        if data[:4] == b'glTF' and len(data) >= 12 and data[12:13] != b'{':
            with open(path, 'rb') as f:
                full = f.read()
            magic, ver, total = struct.unpack('<4sII', full[:12])
            if total + 8 == len(full):
                if repair_header(path):
                    fixed['cabecalho'] += 1

    # 2. Arquivos que nao sao GLB (descricoes, nomes, cabecalho quebrado)
    for path in sorted(glob.glob(os.path.join(REPO, 'Models/**/*.glb'), recursive=True)
                       + glob.glob(os.path.join(REPO, 'Models/**/*.gltf'), recursive=True)):
        raw = open(path, 'rb').read()
        rel = os.path.relpath(path, REPO)
        base = os.path.basename(path)
        stem = os.path.splitext(base)[0]
        if raw[:4] == b'glTF':
            # JSON sem cabecalho de bloco (cabecalho quebrado)
            if len(raw) > 12 and raw[8:9] == b'{':
                txt = raw[8:].decode('utf-8', 'replace')
                m_min = re.search(r'"min":\[([^\]]+)\]', txt)
                m_max = re.search(r'"max":\[([^\]]+)\]', txt)
                dims = (1.0, 1.6, 1.0)
                if m_min and m_max:
                    mn = [float(x) for x in m_min.group(1).split(',')]
                    mx = [float(x) for x in m_max.group(1).split(',')]
                    dims = tuple(max(mx[i] - mn[i], 0.2) for i in range(3))
                w, h, d = dims
                mesh = Mesh()
                low = rel.lower()
                if rel in SEMANTIC:
                    SEMANTIC[rel](mesh)
                    mesh.save(path, stem)
                    fixed['stub'] += 1
                    continue
                if '/veiculos/' in low:
                    kind = 'moto' if 'harley' in low else ('van' if 'van' in low else ('pickup' if 'pickup' in low else 'car'))
                    col = BLUE if 'van' in low else (GREEN if 'pickup' in low else RED)
                    build_vehicle(mesh, max(w, 0.8), max(h, 0.8), max(d, 2.0), kind, col)
                elif '/american/' in low or 'abandoned_building' in low or 'bodega' in low:
                    if 'trailer' in low:
                        build_trailer(mesh, max(w, 2.0), max(h, 1.6), max(d, 1.0), WHITE if 'double' not in low else rgb('C9B79C'))
                    else:
                        build_house(mesh, max(w, 2.2), max(h, 2.4), max(d, 2.0),
                                    rgb('D8D0C0') if 'abandoned' in low else WHITE,
                                    ROOF, BROWN)
                elif '/sinalizacao/' in low:
                    kind = 'stop' if 'stop' in low else ('speed' if 'speed' in low else ('parking' if 'parking' in low else ('street' if 'direction' in low or 'rua' in low else 'generic')))
                    build_sign(mesh, kind)
                elif 'arvore' in low:
                    build_urban_prop(mesh, 'tree_autumn')
                elif 'calcada' in low:
                    build_urban_prop(mesh, 'sidewalk')
                elif 'cerca' in low:
                    build_urban_prop(mesh, 'fence')
                elif 'bank_atm' in low:
                    build_urban_prop(mesh, 'atm')
                elif 'park_bench' in low:
                    build_urban_prop(mesh, 'bench')
                elif 'phone_booth' in low:
                    build_urban_prop(mesh, 'phone_booth')
                elif 'trash_can' in low:
                    build_urban_prop(mesh, 'trash_can')
                elif 'lamp_post' in low:
                    build_urban_prop(mesh, 'lamp_post')
                elif 'fire_escape' in low:
                    build_urban_prop(mesh, 'fire_escape')
                elif 'hot_dog' in low:
                    build_urban_prop(mesh, 'hot_dog_vendor')
                elif 'loteria' in low:
                    build_urban_prop(mesh, 'loteria')
                elif 'steel_grille' in low:
                    build_urban_prop(mesh, 'grille')
                elif 'neon' in low:
                    build_urban_prop(mesh, 'neon')
                elif 'supermarket' in low:
                    build_urban_prop(mesh, 'supermarket')
                elif 'gas_station' in low:
                    build_urban_prop(mesh, 'gas_station')
                else:
                    build_house(mesh, max(w, 1.5), max(h, 2.0), max(d, 1.2))
                mesh.save(path, stem)
                fixed['stub'] += 1
            continue

        m = DESC_RE.search(raw)
        if m:
            desc = m.group(1).decode('utf-8', 'replace').strip()
            mesh = Mesh()
            if rel in SEMANTIC:
                SEMANTIC[rel](mesh)
            else:
                build_from_description(desc, mesh)
            if mesh.pos:
                mesh.save(path, stem)
                fixed['descricao'] += 1
            continue

        text = raw.decode('utf-8', 'replace').strip()
        if len(text) < 120 and not text.startswith('['):
            # Arquivo com apenas o nome do modelo
            low = rel.lower()
            mesh = Mesh()
            if 'boné_joker' in low:
                build_rouparia(mesh, 'bone')
            elif 'cabelo' in low:
                estilo = ('connor' if 'connor' in low else ('dylan' if 'dylan' in low else
                          ('levi' if 'levi' in low else ('liso' if 'liso' in low else 'curto'))))
                build_hair(mesh, estilo,
                           rgb('3A2A1F') if estilo == 'connor' else None)
            elif 'jaqueta' in low:
                build_jacket(mesh, 'joker' if 'joker' in low else 'coringa')
            elif 'óculos' in low:
                build_rouparia(mesh, 'oculos')
            else:
                build_rouparia(mesh, 'generic')
            mesh.save(path, stem)
            fixed['nome'] += 1

    # 3. Modelos extras faltantes
    phone = os.path.join(REPO, 'Models', 'telefone.glb')
    if not os.path.exists(phone):
        mesh = Mesh()
        build_phone(mesh)
        mesh.save(phone, 'telefone')
        fixed['extra'] += 1

    mailbox = os.path.join(REPO, 'Models', 'urban_details', 'mailbox_glb.glb')
    if not os.path.exists(mailbox):
        src = os.path.join(REPO, 'Models', 'sculta', 'mailbox.glb')
        if os.path.exists(src):
            with open(src, 'rb') as fi, open(mailbox, 'wb') as fo:
                fo.write(fi.read())
        else:
            mesh = Mesh()
            build_mailbox(mesh)
            mesh.save(mailbox, 'mailbox_glb')
        fixed['extra'] += 1

    # 4. Modelos existentes que podem substituir os quebrados
    swaps = {
        'Models/roupas/boné_joker.glb': 'Models/roupas_aesthetic/boné_joker.glb',
        'Models/veiculos/pickup.glb': 'Models/veiculos/caminhonete.glb',
        'Models/veiculos/conversivel.glb': 'Models/veiculos/super_carro.glb',
        'Models/veiculos/harley.glb': 'Models/veiculos/motocicleta.glb',
    }
    for dst, src in swaps.items():
        dpath = os.path.join(REPO, dst)
        spath = os.path.join(REPO, src)
        if not (os.path.exists(dpath) and os.path.exists(spath)):
            continue
        with open(spath, 'rb') as f:
            head = f.read(20)
        if head[:4] != b'glTF' or head[16:20] != b'JSON' or head[12:13] == b'{':
            continue
        with open(spath, 'rb') as fi, open(dpath, 'wb') as fo:
            fo.write(fi.read())
        fixed['extra'] += 1

    refaz_roupas()
    try:
        sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
        import casas_texturizadas as _ct
        _ct.refaz_casas()
    except Exception as e:
        print('casas_texturizadas erro:', e)
    print('Corrigidos:', fixed)


ROUPAS_GERADAS = {
    'Models/roupas/cabelo_connor.glb':  (build_hair, 'connor', rgb('3A2A1F')),
    'Models/roupas/connor_cabelo.glb':  (build_hair, 'connor', rgb('3A2A1F')),
    'Models/roupas/cabelo_dylan.glb':   (build_hair, 'dylan',  rgb('231E1B')),
    'Models/roupas/dylan_cabelo.glb':   (build_hair, 'dylan',  rgb('231E1B')),
    'Models/roupas/cabelo_levi.glb':    (build_hair, 'levi',   rgb('25252C')),
    'Models/roupas/levi_cabelo.glb':    (build_hair, 'levi',   rgb('25252C')),
    'Models/roupas/cabelo_liso.glb':    (build_hair, 'liso',   rgb('2B221C')),
    'Models/roupas/cabelo_curto.glb':   (build_hair, 'curto',  rgb('33271F')),
    'Models/roupas/jaqueta_coringa.glb': (build_jacket, 'coringa', None),
    'Models/roupas/joker_jaqueta.glb':  (build_jacket, 'joker', None),
    'Models/roupas/jaqueta_couro.glb':  (build_jacket, 'couro', None),
    'Models/roupas_aesthetic/jaqueta_joker.glb': (build_jacket, 'joker', None),
}


def refaz_roupas():
    for rel, (fn, estilo, cor) in ROUPAS_GERADAS.items():
        path = os.path.join(REPO, rel)
        mesh = Mesh()
        if cor is None:
            fn(mesh, estilo)
        else:
            fn(mesh, estilo, cor)
        mesh.save(path, os.path.splitext(os.path.basename(path))[0])


if __name__ == '__main__':
    if len(sys.argv) > 1 and sys.argv[1] == '--casas':
        sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
        import casas_texturizadas as _ct
        _ct.refaz_casas()
        print('Casas refeitas:', len(_ct.CASAS))
    elif len(sys.argv) > 1 and sys.argv[1] == '--roupas':
        refaz_roupas()
        print('Roupas refeitas:', len(ROUPAS_GERADAS))
    else:
        main()
