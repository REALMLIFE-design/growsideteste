"""Gera modelos 3D ocos (shell) do GROWSIDE em GLB.

Estilo: Americas stylized para o mundo, BR para os locais do Nino.
Ocos por fora como impressao 3D economica: so casca externa, sem interior.
Cores em vertex colors com graduacao de luz por direcao da face.
Uso: python3 tools/gera_modelos_ocos.py  (escreve em Models/*.glb)
"""

import json
import math
import struct
import os

OUT = os.path.join(os.path.dirname(__file__), '..', 'Models')


def hx(h):
    h = h.lstrip('#')
    return (int(h[0:2], 16) / 255.0, int(h[2:4], 16) / 255.0, int(h[4:6], 16) / 255.0)


C = {
    'madeira': hx('8C6239'),
    'madeira_clara': hx('A9794C'),
    'telhado': hx('7A4A2B'),
    'terracota': hx('B5563C'),
    'parede': hx('E8D8B0'),
    'parede2': hx('D9C79A'),
    'dourado': hx('D9B44A'),
    'trigo': hx('EFD98B'),
    'verde': hx('7A8C4F'),
    'verde_claro': hx('9BB06A'),
    'sombra': hx('4A5568'),
    'vidro': hx('3A4750'),
    'azul': hx('5B84A8'),
    'cinza': hx('9AA3AD'),
    'celeiro': hx('9E4A3A'),
    'toldo_a': hx('C14B3A'),
    'toldo_b': hx('EFE6D0'),
    'branco': hx('E8E4DA'),
    'lilas': hx('B39DDB'),
    'caqui': hx('C3B091'),
    'marrom': hx('7B5B3A'),
    'escuro': hx('2E3440'),
    'cerca': hx('8C6239'),
    'asfalto': hx('4A4A55'),
}

GRAD = {
    '+Y': 1.06, '-Y': 0.72,
    '+Z': 0.98, '-Z': 0.84,
    '+X': 0.93, '-X': 0.88,
}


def shade(color, key):
    g = GRAD[key]
    return (color[0] * g, color[1] * g, color[2] * g)


class Mesh:
    def __init__(self):
        self.pos = []
        self.nrm = []
        self.col = []
        self.idx = []

    def _face(self, pts, color, key):
        base = len(self.pos)
        e1 = [pts[1][i] - pts[0][i] for i in range(3)]
        e2 = [pts[2][i] - pts[0][i] for i in range(3)]
        n = (e1[1] * e2[2] - e1[2] * e2[1],
             e1[2] * e2[0] - e1[0] * e2[2],
             e1[0] * e2[1] - e1[1] * e2[0])
        l = math.sqrt(n[0] ** 2 + n[1] ** 2 + n[2] ** 2) or 1.0
        n = (n[0] / l, n[1] / l, n[2] / l)
        c = shade(color, key)
        for p in pts:
            self.pos.append(p)
            self.nrm.append(n)
            self.col.append((c[0], c[1], c[2], 1.0))
        if len(pts) == 3:
            self.idx += [base, base + 1, base + 2]
        else:
            self.idx += [base, base + 1, base + 2, base, base + 2, base + 3]

    def quad(self, v0, v1, v2, v3, color, key):
        self._face([v0, v1, v2, v3], color, key)

    def box(self, cx, cy, cz, sx, sy, sz, color, faces='xyzp'):
        hx, hy, hz = sx / 2.0, sy / 2.0, sz / 2.0
        x0, x1 = cx - hx, cx + hx
        y0, y1 = cy - hy, cy + hy
        z0, z1 = cz - hz, cz + hz
        if 'p' in faces:
            self.quad((x0, y1, z1), (x1, y1, z1), (x1, y1, z0), (x0, y1, z0), color, '+Y')
        if 'n' in faces:
            self.quad((x1, y0, z0), (x0, y0, z0), (x0, y1, z0), (x1, y1, z0), color, '-Y')
        if 'f' in faces:
            self.quad((x0, y0, z1), (x1, y0, z1), (x1, y1, z1), (x0, y1, z1), color, '+Z')
        if 'b' in faces:
            self.quad((x1, y0, z0), (x0, y0, z0), (x0, y1, z0), (x1, y1, z0), color, '-Z')
        if 'x' in faces:
            self.quad((x1, y0, z1), (x1, y0, z0), (x1, y1, z0), (x1, y1, z1), color, '+X')
        if 'i' in faces:
            self.quad((x0, y0, z0), (x0, y0, z1), (x0, y1, z1), (x0, y1, z0), color, '-X')

    def toldo(self, cx, cy, cz, w, d, n_listras, cor_a, cor_b, incl=0.25):
        passo = w / n_listras
        for i in range(n_listras):
            x0 = cx - w / 2.0 + i * passo
            x1 = x0 + passo
            cor = cor_a if i % 2 == 0 else cor_b
            self.quad((x0, cy, cz + d / 2.0), (x1, cy, cz + d / 2.0),
                      (x1, cy - incl, cz - d / 2.0), (x0, cy - incl, cz - d / 2.0),
                      cor, '+Z')

    def telhado_duas_aguas(self, cx, cy, cz, sx, sz, h, cor, beiral=0.1, eixo='z'):
        x0, x1 = cx - sx / 2.0 - beiral, cx + sx / 2.0 + beiral
        z0, z1 = cz - sz / 2.0 - beiral, cz + sz / 2.0 + beiral
        zm = cz
        xm = cx
        if eixo == 'z':
            self._face([(x0, cy, z0), (x1, cy, z0), (xm, cy + h, zm)], cor, '+Y')
            self._face([(x1, cy, z1), (x0, cy, z1), (xm, cy + h, zm)], cor, '+Y')
            self._face([(x1, cy, z0), (x1, cy, z1), (xm, cy + h, zm)], cor, '+X')
            self._face([(x0, cy, z1), (x0, cy, z0), (xm, cy + h, zm)], cor, '-X')
        else:
            self._face([(x0, cy, z0), (x0, cy, z1), (xm, cy + h, zm)], cor, '-X')
            self._face([(x1, cy, z1), (x1, cy, z0), (xm, cy + h, zm)], cor, '+X')
            self._face([(x0, cy, z0), (x1, cy, z0), (xm, cy + h, zm)], cor, '-Z')
            self._face([(x1, cy, z1), (x0, cy, z1), (xm, cy + h, zm)], cor, '+Z')

    def cilindro(self, cx, cy, cz, raio, h, cor, seg=10, tampas=True, eixo='y'):
        pts = []
        for i in range(seg):
            a = 2.0 * math.pi * i / seg
            pts.append((math.cos(a), math.sin(a)))
        for i in range(seg):
            j = (i + 1) % seg
            ax, az = pts[i]
            bx, bz = pts[j]
            if eixo == 'y':
                p_a0 = (cx + ax * raio, cy, cz + az * raio)
                p_b0 = (cx + bx * raio, cy, cz + bz * raio)
                p_a1 = (cx + ax * raio, cy + h, cz + az * raio)
                p_b1 = (cx + bx * raio, cy + h, cz + bz * raio)
            elif eixo == 'x':
                p_a0 = (cx - h / 2.0, cy + ax * raio, cz + az * raio)
                p_b0 = (cx - h / 2.0, cy + bx * raio, cz + bz * raio)
                p_a1 = (cx + h / 2.0, cy + ax * raio, cz + az * raio)
                p_b1 = (cx + h / 2.0, cy + bx * raio, cz + bz * raio)
            else:
                p_a0 = (cx + ax * raio, cy + az * raio, cz)
                p_b0 = (cx + bx * raio, cy + bz * raio, cz)
                p_a1 = (cx + ax * raio, cy + az * raio, cz + h)
                p_b1 = (cx + bx * raio, cy + bz * raio, cz + h)
            self._face([p_a0, p_b0, p_b1, p_a1], cor, '+Z')
            if tampas:
                if eixo == 'x':
                    self._face([p_b0, p_a0, (cx - h / 2.0, cy, cz)], cor, '-Z')
                    self._face([p_a1, p_b1, (cx + h / 2.0, cy, cz)], cor, '+Z')
                elif eixo == 'z':
                    self._face([p_b0, p_a0, (cx, cy, cz)], cor, '-Y')
                    self._face([p_a1, p_b1, (cx, cy, cz + h)], cor, '+Y')
                else:
                    self._face([p_b0, p_a0, (cx, cy, cz)], cor, '-Y')
                    self._face([p_a1, p_b1, (cx, cy + h, cz)], cor, '+Y')

    def glb(self, nome):
        n = len(self.pos)
        pos = b''.join(struct.pack('<fff', *p) for p in self.pos)
        nrm = b''.join(struct.pack('<fff', *p) for p in self.nrm)
        col = b''.join(struct.pack('<ffff', *p) for p in self.col)
        idx = b''.join(struct.pack('<H', i) for i in self.idx)
        pad = lambda b: b + b'\x00' * ((4 - len(b) % 4) % 4)
        pos, nrm, col, idx = pad(pos), pad(nrm), pad(col), pad(idx)
        total = len(pos) + len(nrm) + len(col) + len(idx)
        chunk = []
        off = 0
        for b in (pos, nrm, col, idx):
            chunk.append((off, len(b)))
            off += len(b)
        minp = [min(p[i] for p in self.pos) for i in range(3)]
        maxp = [max(p[i] for p in self.pos) for i in range(3)]
        g = {
            'asset': {'version': '2.0', 'generator': 'growside-ocos'},
            'scene': 0,
            'scenes': [{'nodes': [0]}],
            'nodes': [{'mesh': 0, 'name': nome}],
            'meshes': [{'name': nome, 'primitives': [{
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
                {'bufferView': 3, 'componentType': 5123, 'count': len(self.idx),
                 'type': 'SCALAR'}],
            'bufferViews': [
                {'buffer': 0, 'byteOffset': chunk[0][0], 'byteLength': chunk[0][1]},
                {'buffer': 0, 'byteOffset': chunk[1][0], 'byteLength': chunk[1][1]},
                {'buffer': 0, 'byteOffset': chunk[2][0], 'byteLength': chunk[2][1]},
                {'buffer': 0, 'byteOffset': chunk[3][0], 'byteLength': chunk[3][1]}],
            'buffers': [{'byteLength': total}]}
        js = json.dumps(g, separators=(',', ':')).encode()
        js = js + b' ' * ((4 - len(js) % 4) % 4)
        os.makedirs(OUT, exist_ok=True)
        blob = b'glTF' + struct.pack('<II', 2, 12 + 8 + len(js) + 8 + total)
        blob += struct.pack('<II', len(js), 0x4E4F534A) + js
        blob += struct.pack('<II', total, 0x004E4942) + pos + nrm + col + idx
        caminho = os.path.join(OUT, nome + '.glb')
        with open(caminho, 'wb') as f:
            f.write(blob)
        print(nome, len(self.idx) // 3, 'tris', len(blob), 'bytes')


def janela(m, cx, cy, cz, w, h, cor, faces='f'):
    m.box(cx, cy, cz, w, h, 0.02, cor, faces)


def porta(m, cx, cz, w, h, cor, faces='f'):
    m.box(cx, h / 2.0, cz, w, h, 0.03, cor, faces)


M = {}

m = Mesh()
m.box(0, 0.55, 0, 1.7, 1.1, 2.3, C['lilas'], 'xifbp')
m.box(0, 1.13, 0, 1.8, 0.08, 2.4, C['branco'], 'xp')
janela(m, 0, 0.72, 1.16, 0.5, 0.35, C['vidro'])
porta(m, 0.55, 1.16, 0.42, 0.78, C['caqui'])
m.toldo(0, 1.05, 1.28, 1.0, 0.5, 4, C['madeira'], C['madeira_clara'])
m.box(-0.55, 0.28, 1.0, 0.14, 0.56, 0.14, C['madeira'], 'xifb')
m.box(0.55, 0.28, 1.0, 0.14, 0.56, 0.14, C['madeira'], 'xifb')
m.cilindro(-0.6, 0.0, 0.75, 0.22, 0.16, C['escuro'], eixo='x')
m.cilindro(0.6, 0.0, 0.75, 0.22, 0.16, C['escuro'], eixo='x')
m.cilindro(-0.6, 0.0, -0.75, 0.22, 0.16, C['escuro'], eixo='x')
m.cilindro(0.6, 0.0, -0.75, 0.22, 0.16, C['escuro'], eixo='x')
m.box(0, 0.75, -1.25, 0.35, 0.3, 0.2, C['marrom'], 'xifb')
m.box(0, 1.2, -0.4, 0.5, 0.04, 0.3, C['dourado'], 'xifb')
M['trailer_nino'] = m

m = Mesh()
m.box(0, 0.8, 0, 1.9, 1.6, 1.9, C['parede'], 'xifbp')
m.box(0, 1.64, 0, 2.0, 0.08, 2.0, C['terracota'], 'xp')
m.box(0, 0.45, 0.96, 1.9, 0.06, 0.3, C['toldo_a'], 'f')
m.toldo(0, 1.45, 1.12, 1.9, 0.45, 6, C['toldo_a'], C['toldo_b'])
porta(m, -0.5, 0.96, 0.42, 0.85, C['madeira'])
janela(m, 0.45, 1.05, 0.97, 0.55, 0.4, C['vidro'])
m.box(-0.75, 0.35, 1.25, 0.4, 0.5, 0.35, C['branco'], 'xifb')
m.box(0.35, 0.3, 1.22, 0.45, 0.45, 0.4, C['branco'], 'xifb')
m.box(0, 1.72, 0, 0.16, 0.16, 0.16, C['sombra'], 'xifb')
M['adega'] = m

m = Mesh()
m.box(0, 0.85, -0.15, 1.9, 1.7, 1.6, C['parede2'], 'xifbp')
m.box(0, 1.74, -0.15, 2.0, 0.08, 1.7, C['telhado'], 'xp')
m.box(0, 1.5, 0.75, 2.1, 0.07, 0.9, C['telhado'], 'xp')
m.box(-0.85, 0.72, 1.1, 0.1, 1.44, 0.1, C['madeira'], 'xifb')
m.box(0.85, 0.72, 1.1, 0.1, 1.44, 0.1, C['madeira'], 'xifb')
janela(m, 0, 1.05, 0.67, 0.9, 0.5, C['madeira'], 'f')
porta(m, 0, 0.65, 0.45, 0.85, C['madeira_clara'])
m.box(0, 1.95, 0.75, 0.7, 0.3, 0.06, C['dourado'], 'f')
m.box(-0.3, 0.3, 1.3, 0.5, 0.5, 0.4, C['madeira_clara'], 'xifb')
M['bar_sinuca'] = m

m = Mesh()
for i, x in enumerate((-0.7, 0.7)):
    m.box(x, 0.5, 0.5, 0.08, 1.0, 0.08, C['madeira'], 'xifb')
    m.box(x, 0.5, -0.5, 0.08, 1.0, 0.08, C['madeira'], 'xifb')
m.toldo(0, 1.0, 0, 1.9, 1.3, 6, C['toldo_a'], C['toldo_b'])
m.box(0, 0.42, 0.1, 1.5, 0.1, 0.7, C['madeira_clara'], 'xifb')
m.box(0, 0.52, 0.28, 1.5, 0.08, 0.1, C['madeira'], 'xifb')
for i, (bx, bz) in enumerate(((-0.5, -0.1), (0.0, -0.05), (0.5, -0.12))):
    m.box(bx, 0.62, bz, 0.3, 0.24, 0.24, [C['terracota'], C['verde'], C['dourado']][i], 'xifb')
M['mercado_banca'] = m

m = Mesh()
m.box(0, 0.9, 0, 1.5, 1.4, 0.8, C['verde'], 'xifbp')
m.box(0, 1.64, 0, 1.7, 0.1, 1.0, C['sombra'], 'xp')
janela(m, -0.55, 0.85, 0.42, 0.5, 0.55, C['vidro'])
janela(m, 0.55, 0.85, 0.42, 0.5, 0.55, C['vidro'])
m.box(0, 0.35, 0.1, 1.1, 0.08, 0.4, C['madeira'], 'xifb')
m.box(-0.35, 0.55, 0.1, 0.7, 0.08, 0.35, C['madeira'], 'xifb')
m.box(0, 1.85, 0.35, 0.35, 0.3, 0.05, C['dourado'], 'f')
M['ponto_onibus'] = m

m = Mesh()
m.box(0, 1.0, 0, 1.6, 2.0, 1.9, C['parede'], 'xifbp')
m.telhado_duas_aguas(0, 2.0, 0, 1.7, 2.0, 0.55, C['terracota'])
porta(m, 0, 0.96, 0.45, 0.85, C['madeira'])
janela(m, -0.5, 1.35, 0.97, 0.4, 0.35, C['vidro'])
janela(m, 0.5, 1.35, 0.97, 0.4, 0.35, C['vidro'])
m.box(0.5, 0.5, 1.15, 0.5, 0.06, 0.5, C['verde'], 'xp')
M['casa_quebrada'] = m

m = Mesh()
m.box(0, 1.05, 0, 1.5, 2.1, 1.9, C['parede2'], 'xifbp')
m.box(0, 2.14, 0, 1.6, 0.08, 2.0, C['sombra'], 'xp')
porta(m, -0.35, 0.96, 0.4, 0.85, C['madeira'])
janela(m, 0.35, 1.3, 0.97, 0.4, 0.4, C['vidro'])
janela(m, -0.35, 1.75, 0.97, 0.4, 0.35, C['vidro'])
m.cilindro(0.4, 2.18, -0.4, 0.28, 0.45, C['azul'])
M['kitnet'] = m

m = Mesh()
m.box(0, 0.9, 0, 1.9, 1.8, 1.9, C['parede'], 'xifbp')
m.box(0, 1.9, 0, 1.9, 0.2, 1.9, C['parede2'], 'xp')
m.box(0, 2.6, 0, 1.7, 1.2, 1.7, C['parede2'], 'xifbp')
m.box(0, 3.2, 0, 1.8, 0.1, 1.8, C['sombra'], 'xp')
for wz in (0.97, -0.97):
    for wx in (-0.5, 0.5):
        janela(m, wx, 1.3, wz, 0.4, 0.4, C['vidro'], 'f' if wz > 0 else 'b')
        janela(m, wx, 2.55, wz, 0.35, 0.35, C['vidro'], 'f' if wz > 0 else 'b')
M['cobertura'] = m

m = Mesh()
m.box(0, 0.45, 0, 1.5, 0.9, 1.9, C['verde_claro'], 'xifbp')
for sx in (-0.75, 0.0, 0.75):
    m.box(sx, 0.93, 0, 0.05, 0.08, 1.95, C['branco'], 'xp')
m.box(0, 0.96, 0, 1.55, 0.05, 1.95, C['verde_claro'], 'xp')
m.box(-0.5, 0.3, 0.2, 0.5, 0.5, 0.4, C['marrom'], 'xifb')
M['estufa'] = m

m = Mesh()
m.box(0, 1.0, 0, 1.9, 2.0, 1.9, C['celeiro'], 'xifbp')
m.telhado_duas_aguas(0, 2.0, 0, 2.0, 1.9, 0.7, C['telhado'])
m.box(0, 0.55, 0.97, 0.8, 1.1, 0.06, C['branco'], 'f')
m.box(0, 0.55, 1.0, 0.1, 1.1, 0.03, C['branco'], 'f')
m.box(0, 1.35, 0.99, 0.9, 0.08, 0.05, C['branco'], 'f')
m.box(0, 1.7, 0.97, 0.5, 0.4, 0.05, C['branco'], 'f')
M['celeiro'] = m

m = Mesh()
m.box(0, 0.4, 0, 0.8, 0.08, 0.8, C['madeira_clara'], 'xifb')
m.cilindro(0, 0.44, 0, 0.05, 1.0, C['madeira'], seg=8, tampas=False)
for i, a in enumerate((0.0, 1.2, 2.4, 3.6, 4.8)):
    x = 0.42 * math.cos(a)
    z = 0.42 * math.sin(a)
    x2 = 0.42 * math.cos(a + 1.2)
    z2 = 0.42 * math.sin(a + 1.2)
    cor_g = C['toldo_a'] if i % 2 == 0 else C['toldo_b']
    m._face([(0, 1.44, 0), (x, 1.44, z), (x2, 1.44, z2)], cor_g, '+Y')
    m._face([(x, 1.44, z), (x2, 1.44, z2), (0.0, 0.62, 0.0)], cor_g, '+Z')
m.box(0.25, 0.5, 0.25, 0.3, 0.2, 0.3, C['terracota'], 'xifb')
m.box(-0.25, 0.48, -0.2, 0.28, 0.18, 0.28, C['verde'], 'xifb')
M['esquina_banca'] = m

m = Mesh()
m.box(-0.8, 0.3, 0, 0.1, 0.6, 0.1, C['cerca'], 'xifb')
m.box(0.8, 0.3, 0, 0.1, 0.6, 0.1, C['cerca'], 'xifb')
m.box(0, 0.5, 0, 1.8, 0.07, 0.05, C['madeira_clara'], 'xifb')
m.box(0, 0.28, 0, 1.8, 0.07, 0.05, C['madeira_clara'], 'xifb')
M['cerca_cowboy'] = m

m = Mesh()
m.box(0, 0.6, 0, 0.08, 1.2, 0.08, C['madeira'], 'xifb')
m.box(0, 1.4, 0.05, 0.8, 0.5, 0.04, C['dourado'], 'f')
m.box(0, 1.4, 0.075, 0.7, 0.4, 0.01, C['escuro'], 'f')
m.box(0, 1.26, 0.04, 0.85, 0.06, 0.06, C['madeira_clara'], 'f')
M['placa_smokeway'] = m

m = Mesh()
m.box(0, 1.2, 0, 1.9, 2.4, 1.9, C['parede'], 'xifbp')
m.box(0, 2.45, 0, 2.0, 0.1, 2.0, C['telhado'], 'xp')
pico = 3.1
m._face([(-1.05, 2.5, -1.05), (1.05, 2.5, -1.05), (0, pico, 0)], C['telhado'], '-Z')
m._face([(1.05, 2.5, 1.05), (-1.05, 2.5, 1.05), (0, pico, 0)], C['telhado'], '+Z')
m._face([(1.05, 2.5, -1.05), (1.05, 2.5, 1.05), (0, pico, 0)], C['telhado'], '+X')
m._face([(-1.05, 2.5, 1.05), (-1.05, 2.5, -1.05), (0, pico, 0)], C['telhado'], '-X')
m.box(-0.75, 0.85, 0.98, 0.1, 1.7, 0.1, C['madeira_clara'], 'f')
m.box(0.75, 0.85, 0.98, 0.1, 1.7, 0.1, C['madeira_clara'], 'f')
m.box(0, 1.75, 1.0, 1.7, 0.1, 0.12, C['madeira_clara'], 'f')
porta(m, 0, 0.96, 0.6, 1.0, C['madeira'])
janela(m, -0.55, 1.6, 0.97, 0.4, 0.4, C['vidro'])
janela(m, 0.55, 1.6, 0.97, 0.4, 0.4, C['vidro'])
m.box(0, 2.62, 0.6, 0.5, 0.16, 0.05, C['dourado'], 'f')
M['casarao_comendador'] = m

m = Mesh()
m.box(0, 0.7, 0, 1.9, 1.4, 1.9, C['azul'], 'xifbp')
m.box(0, 1.44, 0, 2.0, 0.08, 2.0, C['sombra'], 'xp')
m.box(0, 0.75, 0.97, 1.1, 1.1, 0.05, C['cinza'], 'f')
for i in range(4):
    m.box(0, 0.4 + i * 0.24, 1.0, 1.06, 0.04, 0.03, C['sombra'], 'f')
m.box(0, 1.6, 0.97, 1.3, 0.28, 0.06, C['branco'], 'f')
m.box(0, 1.6, 1.005, 1.2, 0.2, 0.015, C['azul'], 'f')
janela(m, -0.75, 0.8, 0.97, 0.3, 0.4, C['vidro'], 'i')
M['lava_jato'] = m

m = Mesh()
m.box(0, 0.9, 0.6, 0.7, 1.8, 0.7, C['terracota'], 'xifbp')
m.box(0, 1.84, 0.6, 0.85, 0.08, 0.85, C['sombra'], 'xp')
janela(m, 0, 1.15, 0.965, 0.5, 0.5, C['vidro'], 'f')
janela(m, 0.36, 1.15, 0.6, 0.01, 0.5, C['vidro'], 'x')
m.box(0, 1.62, 0.96, 0.6, 0.16, 0.04, C['dourado'], 'f')
m.box(0.85, 0.8, 0.35, 0.1, 1.6, 0.1, C['cinza'], 'xifb')
m.box(0.15, 1.5, 0.35, 1.5, 0.07, 0.07, C['branco'], 'xifb')
m.box(0.45, 1.5, 0.39, 0.28, 0.075, 0.085, C['toldo_a'], 'f')
m.box(0.9, 1.5, 0.39, 0.28, 0.075, 0.085, C['toldo_a'], 'f')
m.box(-0.15, 1.5, 0.39, 0.28, 0.075, 0.085, C['toldo_a'], 'f')
m.box(-0.6, 1.5, 0.39, 0.28, 0.075, 0.085, C['toldo_a'], 'f')
M['pedagio_damare'] = m

m = Mesh()
m.box(0, 0.18, 0, 1.9, 0.36, 1.9, C['madeira'], 'xifbp')
m.box(0, 0.95, -0.75, 1.9, 1.2, 0.12, C['escuro'], 'xifbp')
for i in range(5):
    m.box(-0.72 + i * 0.36, 1.58, -0.68, 0.3, 0.08, 0.04, C['dourado'], 'f')
m.cilindro(-0.8, 0.36, 0.55, 0.14, 0.75, C['escuro'], seg=8)
m.cilindro(0.8, 0.36, 0.55, 0.14, 0.75, C['escuro'], seg=8)
m.box(0, 1.14, 0.55, 1.7, 0.05, 0.05, C['dourado'], 'xifb')
for i in range(6):
    m.box(-0.68 + i * 0.27, 1.06, 0.55, 0.1, 0.1, 0.1, C['dourado'], 'xifb')
m.box(0, 0.45, 0.6, 0.55, 0.2, 0.4, C['madeira_clara'], 'xifb')
M['palco_baile'] = m

m = Mesh()
m.cilindro(0, 0.0, 0, 0.17, 0.5, C['madeira'], seg=10)
m.box(0, 0.08, 0, 0.38, 0.05, 0.38, C['escuro'], 'xp')
m.box(0, 0.42, 0, 0.38, 0.05, 0.38, C['escuro'], 'xp')
M['barril'] = m

m = Mesh()
m.box(0, 0.85, 0, 1.9, 1.7, 1.9, C['parede'], 'xifbp')
m.box(0, 1.74, 0, 2.0, 0.08, 2.0, C['sombra'], 'xp')
for x in (-0.7, -0.24, 0.24, 0.7):
    m.box(x, 0.85, 0.97, 0.12, 1.7, 0.12, C['madeira_clara'], 'f')
m.box(0, 1.78, 0.95, 1.9, 0.14, 0.16, C['madeira_clara'], 'f')
m.box(0, 0.5, 0.97, 0.5, 1.0, 0.05, C['madeira'], 'f')
m.box(0, 1.95, 0.6, 0.9, 0.2, 0.05, C['dourado'], 'f')
m.box(0, 1.95, 0.63, 0.8, 0.14, 0.015, C['escuro'], 'f')
M['banco_brisa'] = m

m = Mesh()
m.box(0, 0.8, 0, 1.9, 1.6, 1.9, C['cinza'], 'xifbp')
m.box(0, 1.64, 0, 2.0, 0.08, 2.0, C['escuro'], 'xp')
m.box(0, 0.65, 0.97, 1.2, 1.3, 0.05, C['escuro'], 'f')
for i in range(7):
    m.box(0, 0.1 + i * 0.19, 1.0, 1.16, 0.05, 0.03, C['cinza'], 'f')
m.box(0, 1.8, 0.95, 1.5, 0.3, 0.06, C['dourado'], 'f')
m.box(0, 1.8, 0.985, 1.4, 0.22, 0.015, C['escuro'], 'f')
for i, (tx, ty) in enumerate(((-0.7, 0.16), (-0.7, 0.44), (-0.52, 0.3))):
    m.cilindro(tx, 0.0, 0.85, ty + 0.14, 0.16, C['escuro'], eixo='x')
m.box(0.75, 0.3, 1.05, 0.4, 0.6, 0.3, C['toldo_a'], 'xifb')
M['garagem_smokeway'] = m

m = Mesh()
m.box(0, 1.1, 0, 1.9, 2.2, 1.9, C['branco'], 'xifbp')
m.box(0, 2.24, 0, 1.9, 0.08, 1.9, C['branco'], 'xp')
m.telhado_duas_aguas(0, 2.28, 0, 2.0, 2.0, 0.5, C['terracota'])
m.box(0, 0.95, 0.97, 0.9, 0.06, 0.5, C['parede'], 'f')
for x in (-0.42, 0.42):
    m.box(x, 0.6, 1.0, 0.08, 1.2, 0.08, C['branco'], 'f')
porta(m, 0, 0.96, 0.45, 0.9, C['madeira'])
janela(m, -0.55, 1.7, 0.97, 0.4, 0.4, C['vidro'])
janela(m, 0.55, 1.7, 0.97, 0.4, 0.4, C['vidro'])
m.box(0, 2.42, 0.5, 0.6, 0.14, 0.05, C['dourado'], 'f')
M['mansao_dona_sol'] = m

m = Mesh()
m.box(0, 0.7, 0, 0.5, 1.4, 0.35, C['escuro'], 'xifbp')
m.box(0, 1.15, 0.19, 0.34, 0.4, 0.03, C['verde_claro'], 'f')
m.box(0, 0.55, 0.19, 0.3, 0.22, 0.03, C['cinza'], 'f')
m.box(0, 1.44, 0, 0.6, 0.08, 0.45, C['dourado'], 'xp')
M['caixa_eletronico'] = m

m = Mesh()
m.box(0, 0.35, 0, 0.9, 0.5, 0.55, C['madeira'], 'xifbp')
m.box(0, 0.64, 0, 0.95, 0.1, 0.6, C['madeira_clara'], 'xp')
m.box(-0.18, 0.75, 0, 0.28, 0.12, 0.3, C['branco'], 'xifb')
m.box(0.2, 0.73, 0.05, 0.22, 0.1, 0.22, C['terracota'], 'xifb')
m.toldo(0, 1.0, 0, 1.0, 0.65, 4, C['toldo_a'], C['toldo_b'])
m.cilindro(-0.28, 0.0, 0, 0.16, 0.06, C['escuro'], eixo='x')
m.cilindro(0.28, 0.0, 0, 0.16, 0.06, C['escuro'], eixo='x')
m.box(-0.42, 0.32, 0, 0.06, 0.64, 0.06, C['madeira_clara'], 'xifb')
m.box(0.42, 0.32, 0, 0.06, 0.64, 0.06, C['madeira_clara'], 'xifb')
M['carroca_dog'] = m

m = Mesh()
m.box(-0.5, 0.45, 0, 0.08, 0.9, 0.5, C['madeira'], 'xifb')
m.box(0.5, 0.45, 0, 0.08, 0.9, 0.5, C['madeira'], 'xifb')
m.box(0, 0.95, 0, 1.15, 0.07, 0.6, C['madeira_clara'], 'xp')
for i in range(4):
    m.box(-0.36 + i * 0.24, 1.02 + (i % 2) * 0.02, 0.02 + (i % 3) * 0.05,
          0.2, 0.05, 0.28, [C['branco'], C['trigo'], C['cinza']][i % 3], 'xp')
m.box(0, 0.3, -0.22, 0.9, 0.6, 0.06, C['madeira'], 'b')
M['banca_jornal'] = m

m = Mesh()
m.box(0, 0.8, 0, 0.08, 1.6, 0.08, C['cinza'], 'xifb')
m.box(0, 1.72, 0.1, 0.4, 0.35, 0.28, C['dourado'], 'xifb')
m.box(0, 1.72, 0.245, 0.3, 0.25, 0.02, C['escuro'], 'f')
m.box(0, 1.4, 0.06, 0.2, 0.2, 0.14, C['escuro'], 'f')
M['orelhao'] = m

m = Mesh()
m.cilindro(0, 0.0, 0, 0.2, 0.55, C['verde'], seg=10)
m.cilindro(0, 0.55, 0, 0.22, 0.06, C['verde_claro'], seg=10)
m.box(0, 0.5, 0, 0.3, 0.06, 0.3, C['escuro'], 'xp')
M['lixeira'] = m

m = Mesh()
m.box(0, 0.03, 0, 0.26, 0.06, 0.26, C['toldo_a'], 'xifbp')
m.box(0, 0.16, 0, 0.2, 0.26, 0.2, C['toldo_a'], 'xifbp')
m.box(0, 0.38, 0, 0.13, 0.22, 0.13, C['branco'], 'xifbp')
m.box(0, 0.55, 0, 0.07, 0.2, 0.07, C['toldo_a'], 'xifbp')
M['cone'] = m

m = Mesh()
m.box(-0.45, 0.3, 0, 0.08, 0.6, 0.08, C['cinza'], 'xifb')
m.box(0.45, 0.3, 0, 0.08, 0.6, 0.08, C['cinza'], 'xifb')
m.box(0, 0.52, 0, 1.0, 0.16, 0.06, C['branco'], 'xifbp')
m.box(-0.25, 0.52, 0.035, 0.2, 0.17, 0.02, C['toldo_a'], 'f')
m.box(0.25, 0.52, 0.035, 0.2, 0.17, 0.02, C['toldo_a'], 'f')
M['barricada_blitz'] = m

m = Mesh()
m.box(0, 0.12, 0, 0.7, 0.24, 0.7, C['cinza'], 'xifbp')
m.box(0, 0.9, 0, 0.22, 1.4, 0.22, C['parede'], 'xifbp')
m.box(0, 1.66, 0, 0.4, 0.14, 0.4, C['parede'], 'xp')
m.box(0, 1.8, 0, 0.16, 0.18, 0.16, C['dourado'], 'xifbp')
M['monumento_fim'] = m

m = Mesh()
m.box(0, 0.15, 0, 1.0, 0.3, 0.7, C['madeira'], 'xifbp')
m.box(0, 0.32, 0, 0.95, 0.06, 0.65, C['marrom'], 'xp')
for i, (px, pz, s) in enumerate(((-0.3, 0.15, 0.16), (0.0, -0.1, 0.2), (0.3, 0.18, 0.14))):
    m.box(px, 0.42, pz, s, 0.24, s, C['verde'], 'xifbp')
    m.box(px, 0.56, pz, s * 0.5, 0.1, s * 0.5, C['verde_claro'], 'xp')
M['canteiro_plantio'] = m

m = Mesh()
m.box(0, 0.7, 0, 1.9, 1.4, 1.9, C['parede'], 'xifbp')
m.box(0, 1.44, 0, 2.0, 0.08, 2.0, C['terracota'], 'xp')
m.box(0, 1.0, 0.98, 2.2, 0.08, 0.55, C['toldo_a'], 'f')
m.toldo(0, 1.04, 1.28, 2.1, 0.5, 8, C['toldo_a'], C['toldo_b'])
m.box(-0.45, 0.55, 0.95, 0.6, 0.7, 0.05, C['vidro'], 'f')
m.box(0.45, 0.55, 0.95, 0.6, 0.7, 0.05, C['vidro'], 'f')
porta(m, 0, 0.96, 0.4, 0.8, C['madeira'])
M['loja_marquise'] = m

m = Mesh()
m.box(0, 1.3, 0, 1.9, 2.6, 1.9, C['parede2'], 'xifbp')
m.box(0, 2.64, 0, 2.0, 0.08, 2.0, C['sombra'], 'xp')
for andar in (0.75, 1.85):
    for wx in (-0.55, 0.55):
        janela(m, wx, andar, 0.97, 0.35, 0.4, C['vidro'])
        m.box(wx, andar - 0.28, 1.06, 0.5, 0.05, 0.2, C['cinza'], 'f')
porta(m, 0, 0.96, 0.45, 0.85, C['madeira'])
M['predio_apartamentos'] = m

m = Mesh()
m.box(0, 1.55, 0, 1.9, 3.1, 1.9, C['branco'], 'xifbp')
m.box(0, 3.14, 0, 2.0, 0.08, 2.0, C['terracota'], 'xp')
for andar in (0.8, 1.7, 2.6):
    janela(m, -0.5, andar, 0.97, 0.4, 0.45, C['vidro'])
    janela(m, 0.5, andar, 0.97, 0.4, 0.45, C['vidro'])
m.box(0, 0.6, 0.96, 0.6, 1.2, 0.06, C['vidro'], 'f')
m.box(0, 3.3, 0.4, 1.2, 0.3, 0.06, C['dourado'], 'f')
m.box(0, 3.3, 0.43, 1.1, 0.22, 0.015, C['escuro'], 'f')
M['hotel'] = m

m = Mesh()
m.box(0, 0.7, 0, 1.9, 1.4, 1.9, C['cinza'], 'xifbp')
m.box(0, 1.44, 0, 2.0, 0.08, 2.0, C['sombra'], 'xp')
m.box(0, 0.7, 0.97, 1.3, 1.1, 0.05, C['escuro'], 'f')
for i in range(6):
    m.box(0, 0.2 + i * 0.18, 1.0, 1.26, 0.05, 0.03, C['cinza'], 'f')
m.box(0, 1.7, 0.95, 1.0, 0.26, 0.06, C['toldo_a'], 'f')
m.box(0, 1.7, 0.985, 0.9, 0.18, 0.015, C['branco'], 'f')
for i, (tx, ty) in enumerate(((-0.7, 0.18), (-0.7, 0.46), (-0.5, 0.32))):
    m.cilindro(tx, 0.0, 0.85, ty + 0.14, 0.16, C['escuro'], eixo='x')
M['oficina_mecanica'] = m

m = Mesh()
m.cilindro(-0.35, 0.0, 0, 0.2, 0.06, C['escuro'], eixo='x')
m.cilindro(0.35, 0.0, 0, 0.2, 0.06, C['escuro'], eixo='x')
m.box(0, 0.35, 0, 0.9, 0.35, 0.22, C['toldo_a'], 'xifbp')
m.box(0.18, 0.62, 0, 0.5, 0.28, 0.2, C['escuro'], 'xifbp')
m.box(-0.42, 0.55, 0, 0.06, 0.3, 0.5, C['cinza'], 'xifb')
m.box(0.15, 0.82, 0, 0.06, 0.06, 0.55, C['cinza'], 'xifb')
m.box(-0.05, 0.72, 0, 0.1, 0.12, 0.05, C['vidro'], 'f')
m.box(-0.62, 0.5, 0, 0.3, 0.35, 0.35, C['branco'], 'xifbp')
M['moto_entrega'] = m

def casinha(m, largura, profundidade, altura, cor_parede, cor_telhado,
            cor_porta, cor_janela, cor_marco, varanda=False):
    m.box(0, altura / 2.0, 0, largura, altura, profundidade, cor_parede, 'xifbp')
    m.box(0, 0.06, 0, largura + 0.06, 0.12, profundidade + 0.06, cor_marco, 'xifbp')
    m.telhado_duas_aguas(0, altura, 0, largura, profundidade, 0.5, cor_telhado)
    porta(m, -largura * 0.22, profundidade / 2.0 + 0.01, 0.36, min(0.8, altura * 0.8), cor_porta)
    janela(m, largura * 0.22, altura * 0.58, profundidade / 2.0 + 0.01, 0.42, 0.36, cor_janela)
    janela(m, -largura * 0.22, altura * 0.72, -profundidade / 2.0 - 0.01, 0.42, 0.36, cor_janela, 'b')
    m.box(0, altura + 0.62, -profundidade * 0.2, 0.18, 0.55, 0.18, cor_marco, 'xifbp')
    if varanda:
        m.box(0, altura * 0.42, profundidade / 2.0 + 0.35, largura * 0.8, 0.06, 0.7, cor_marco, 'xifbp')
        for px in (-largura * 0.36, largura * 0.36):
            m.box(px, altura * 0.46, profundidade / 2.0 + 0.62, 0.08, altura * 0.92, 0.08, cor_marco, 'xifb')

c = lambda r, g, b: (r, g, b)

m = Mesh()
casinha(m, 1.7, 1.9, 1.5, c(0.2, 0.7, 0.5), c(0.1, 0.6, 0.7), c(0.6, 0.4, 0.2), c(0.25, 0.35, 0.45), c(0.1, 0.6, 0.7))
M['casinha_colorida'] = m

m = Mesh()
casinha(m, 1.8, 1.9, 1.6, c(0.85, 0.75, 0.65), c(0.7, 0.5, 0.45), c(0.45, 0.3, 0.2), c(0.25, 0.35, 0.45), c(0.8, 0.6, 0.5))
M['casinha_estilo_antigo'] = m

m = Mesh()
casinha(m, 1.5, 1.7, 1.4, c(0.9, 0.4, 0.1), c(0.8, 0.5, 0.2), c(0.4, 0.25, 0.15), c(0.25, 0.35, 0.45), c(0.7, 0.3, 0.1))
M['casinha_favela'] = m

m = Mesh()
casinha(m, 1.8, 1.9, 1.5, c(0.6, 0.4, 0.2), c(0.45, 0.3, 0.15), c(0.35, 0.22, 0.12), c(0.25, 0.35, 0.45), c(0.5, 0.3, 0.1))
M['casinha_madeira'] = m

m = Mesh()
casinha(m, 1.9, 2.0, 1.7, c(0.9, 0.8, 0.7), c(0.8, 0.7, 0.6), c(0.5, 0.35, 0.25), c(0.25, 0.35, 0.45), c(0.7, 0.6, 0.5))
M['casinha_media'] = m

m = Mesh()
casinha(m, 1.4, 1.5, 1.3, c(0.8, 0.8, 0.8), c(0.7, 0.7, 0.7), c(0.45, 0.35, 0.3), c(0.25, 0.35, 0.45), c(0.7, 0.7, 0.7))
M['casinha_pequena'] = m

m = Mesh()
casinha(m, 1.7, 1.8, 1.5, c(0.8, 0.6, 0.4), c(0.7, 0.5, 0.3), c(0.45, 0.3, 0.2), c(0.25, 0.35, 0.45), c(0.6, 0.4, 0.3))
M['casinha_popular_01'] = m

m = Mesh()
casinha(m, 1.7, 1.8, 1.6, c(0.7, 0.5, 0.3), c(0.6, 0.4, 0.25), c(0.4, 0.28, 0.18), c(0.25, 0.35, 0.45), c(0.6, 0.4, 0.3))
M['casinha_popular_02'] = m

m = Mesh()
casinha(m, 1.6, 1.7, 1.4, c(0.95, 0.9, 0.85), c(0.9, 0.85, 0.8), c(0.5, 0.38, 0.28), c(0.25, 0.35, 0.45), c(0.85, 0.8, 0.8))
M['casinha_simples'] = m

m = Mesh()
casinha(m, 1.8, 1.9, 1.5, c(0.7, 0.5, 0.4), c(0.65, 0.42, 0.35), c(0.42, 0.28, 0.2), c(0.25, 0.35, 0.45), c(0.6, 0.4, 0.3), varanda=True)
M['casinha_varanda'] = m

import sys
alvos = set(sys.argv[1:])
for nome, mesh in M.items():
    if alvos and nome not in alvos:
        continue
    mesh.glb(nome)
print('OK')
