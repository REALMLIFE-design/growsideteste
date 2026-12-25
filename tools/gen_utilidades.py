"""Modelos utilitarios de rua: caixa eletronico, guiche, carrinho de cachorro-quente,
fontes, canteiro de flores, grama e telefone publico."""
import math
from modelos_detalhados import Mesh
from gen_casas import escurecer, GLASS, MARCO, MADEIRA

MODELOS = {}


def reg(path, fn, tex='wall', tint=(1.0, 1.0, 1.0), rough=0.82, metal=0.05, **kw):
    MODELOS[path] = (fn, dict(texture=tex, tint=tint, roughness=rough, metallic=metal, **kw))


def caixa_eletronico(m):
    w, d, h = 1.25, 0.55, 2.05
    m.use('concrete')
    m.box(0, 0.09, 0, w + 0.24, 0.18, d + 0.24, (0.56, 0.56, 0.58), tile=1.5)
    m.use('metal')
    m.box(0, 0.18 + h / 2, -0.05, w, h, d, (0.62, 0.66, 0.7), tile=1.4)
    # pilastras laterais
    for sx in (-1, 1):
        m.use('brick')
        m.box(sx * (w / 2 - 0.05), 0.18 + h / 2, 0.04, 0.16, h, d + 0.08, (0.5, 0.42, 0.36), tile=1.2)
    # cobertura e letreiro
    m.use('metal')
    m.box(0, 0.18 + h + 0.08, 0, w + 0.3, 0.16, d + 0.42, (0.34, 0.38, 0.44), tile=1.2)
    m.use('neon')
    m.box(0, 0.18 + h - 0.08, d / 2 - 0.06, w * 0.72, 0.26, 0.06, (0.25, 0.75, 1.0))
    m.box(0, 0.18 + h + 0.1, d / 2 + 0.16, w * 0.8, 0.07, 0.08, (0.85, 0.95, 1.0))
    # maquina
    m.use('metal')
    z = d / 2 + 0.02
    m.box(-w * 0.12, 1.2, z, 0.46, 0.78, 0.24, (0.84, 0.86, 0.88), tile=0.9)
    m.box(-w * 0.12, 1.6, z + 0.1, 0.46, 0.16, 0.14, (0.3, 0.36, 0.44), tile=1.0)
    m.use('neon')
    m.box(-w * 0.12, 1.44, z + 0.13, 0.34, 0.24, 0.03, (0.35, 0.9, 0.7))
    m.use('metal')
    m.box(-w * 0.12, 1.24, z + 0.13, 0.3, 0.1, 0.04, (0.26, 0.28, 0.3), tile=1.0)
    for k in range(3):
        for j in range(2):
            m.box(-w * 0.2 + j * 0.1 + k * 0.0, 1.16 - k * 0.05, z + 0.14, 0.05, 0.025, 0.02, (0.62, 0.64, 0.68), tile=1.0)
    m.box(-w * 0.12, 1.04, z + 0.13, 0.26, 0.04, 0.03, (0.16, 0.16, 0.18), tile=1.0)
    m.box(-w * 0.12, 0.94, z + 0.13, 0.3, 0.05, 0.04, (0.12, 0.12, 0.14), tile=1.0)
    # painel lateral de instrucoes
    m.use('neon')
    m.box(w * 0.28, 1.35, z + 0.02, 0.26, 0.5, 0.04, (0.86, 0.88, 0.72))
    m.use('metal')
    # luminaria
    m.use('neon')
    m.box(w * 0.28, 1.8, z + 0.08, 0.2, 0.08, 0.12, (1.0, 0.92, 0.7))


def guiche_atendimento(m):
    w, d = 1.25, 0.7
    m.use('concrete')
    m.box(0, 0.05, 0, w + 0.2, 0.1, d + 0.2, (0.56, 0.56, 0.58), tile=1.4)
    # balcao
    m.use('wood')
    m.box(0, 0.48, 0.05, w, 0.86, d, (0.46, 0.34, 0.24), tile=1.1)
    m.box(0, 0.93, 0.08, w + 0.16, 0.08, d + 0.18, (0.32, 0.3, 0.28), tile=1.2)
    for k in range(4):
        m.box(-w * 0.36 + k * w * 0.24, 0.46, d / 2 + 0.06, w * 0.16, 0.56, 0.05, (0.54, 0.4, 0.28), tile=1.0)
    # guarda-corpo de vidro
    m.use('metal')
    for sx in (-1, 1):
        m.cyl(sx * (w / 2 - 0.03), 0.97, 0.04, 0.035, 1.05, (0.3, 0.32, 0.35), seg=8)
        m.cyl(sx * (w / 2 - 0.03), 0.97, -d / 2 + 0.04, 0.035, 1.05, (0.3, 0.32, 0.35), seg=8)
    m.box(0, 1.18, -d / 2 + 0.06, w, 0.1, 0.1, (0.5, 0.52, 0.55), tile=1.0)
    m.box(0, 1.96, -d / 2 + 0.04, w, 0.12, 0.14, (0.42, 0.44, 0.48), tile=1.0)
    m.use('glass')
    m.box(0, 1.55, -d / 2 + 0.05, w - 0.12, 0.72, 0.03, GLASS)
    m.box(0, 1.55, 0.02, w - 0.12, 0.72, 0.03, GLASS)
    # letreiro e lampada
    m.use('neon')
    m.box(0, 2.12, 0.05, w * 0.7, 0.22, 0.08, (0.25, 0.7, 1.0))
    m.box(0, 2.3, 0.05, w * 0.84, 0.06, 0.5, (0.85, 0.9, 1.0))
    # campainha e papelada
    m.use('metal')
    m.box(w * 0.26, 1.02, 0.22, 0.1, 0.06, 0.1, (0.8, 0.7, 0.3), tile=1.0)
    m.use('fabric')
    m.box(-w * 0.24, 1.0, 0.2, 0.24, 0.04, 0.3, (0.92, 0.92, 0.88), tile=1.0)


def carrinho_hotdog(m):
    # carrinho com toldo, rodas, sinalizacao e comida
    m.use('metal')
    m.box(0, 0.5, 0, 1.15, 0.5, 0.58, (0.78, 0.8, 0.82), tile=1.1)
    m.box(0, 0.77, 0, 1.22, 0.06, 0.64, (0.5, 0.52, 0.55), tile=1.2)
    m.use('neon')
    m.box(0, 0.56, 0.3, 0.86, 0.22, 0.04, (0.9, 0.75, 0.25))
    m.use('wood')
    for k in range(3):
        m.box(-0.36 + k * 0.36, 0.56, 0.33, 0.26, 0.14, 0.03, (0.86, 0.28, 0.18), tile=1.0)
    m.use('metal')
    # rodas
    m.roda(-0.36, 0.24, 0.28, 0.24, 0.09)
    m.roda(0.36, 0.24, 0.28, 0.24, 0.09)
    m.roda(-0.36, 0.24, -0.28, 0.24, 0.09)
    m.roda(0.36, 0.24, -0.28, 0.24, 0.09)
    m.box(0.52, 0.5, 0, 0.06, 0.06, 0.46, (0.3, 0.32, 0.34), tile=1.0)
    m.box(0.82, 0.74, 0, 0.06, 0.06, 0.46, (0.3, 0.32, 0.34), tile=1.0)
    m.box(0.67, 0.62, 0.21, 0.04, 0.24, 0.04, (0.3, 0.32, 0.34), tile=1.0)
    m.box(0.67, 0.62, -0.21, 0.04, 0.24, 0.04, (0.3, 0.32, 0.34), tile=1.0)
    # guarda-sol
    m.use('metal')
    m.cyl(0, 0.8, -0.1, 0.03, 1.25, (0.78, 0.8, 0.82), seg=8)
    m.use('fabric')
    for k in range(8):
        a0, a1 = 2 * math.pi * k / 8, 2 * math.pi * (k + 1) / 8
        cor = (0.86, 0.2, 0.16) if k % 2 == 0 else (0.96, 0.94, 0.88)
        r = 0.86
        p0 = (math.cos(a0) * r, 1.72, -0.1 + math.sin(a0) * r)
        p1 = (math.cos(a1) * r, 1.72, -0.1 + math.sin(a1) * r)
        m.tri((0, 2.16, -0.1), p0, p1, cor)
        m.tri(p0, (math.cos(a0) * r, 1.56, -0.1 + math.sin(a0) * r),
              (math.cos(a1) * r, 1.56, -0.1 + math.sin(a1) * r), cor)
        m.tri(p1, p0, (math.cos(a1) * r, 1.56, -0.1 + math.sin(a1) * r), cor)
    m.use('metal')
    m.cyl(0, 2.12, -0.1, 0.04, 0.1, (0.8, 0.7, 0.3), seg=8)
    # chapa quente, paes e salsichas
    m.use('metal')
    m.box(-0.3, 0.82, 0.05, 0.46, 0.05, 0.4, (0.3, 0.31, 0.33), tile=1.0)
    m.use('fabric')
    for k in range(3):
        m.box(-0.4 + k * 0.1, 0.88, 0.05, 0.06, 0.06, 0.26, (0.88, 0.68, 0.4), tile=0.6)
        m.cyl(-0.4 + k * 0.1, 0.87, 0.05, 0.02, 0.3, (0.72, 0.24, 0.16), seg=6, eixo='z')
    # molhos e guardanapos
    m.use('neon')
    m.box(0.3, 0.86, 0.14, 0.06, 0.14, 0.06, (0.9, 0.2, 0.15))
    m.box(0.4, 0.86, 0.14, 0.06, 0.14, 0.06, (0.95, 0.8, 0.2))
    m.box(0.2, 0.86, 0.14, 0.06, 0.14, 0.06, (0.25, 0.6, 0.25))
    m.use('fabric')
    m.box(0.3, 0.83, -0.08, 0.2, 0.08, 0.2, (0.94, 0.94, 0.9), tile=1.0)
    # lanterna frontal
    m.use('neon')
    m.box(0.5, 0.84, 0.3, 0.1, 0.1, 0.06, (1.0, 0.9, 0.6))


def fonte_publica(m, pequena=False):
    s = 0.72 if pequena else 1.0
    m.use('concrete')
    m.cyl(0, 0, 0, 1.0 * s, 0.14, (0.64, 0.62, 0.58), seg=12)
    m.cyl(0, 0.14, 0, 0.88 * s, 0.26, (0.76, 0.74, 0.68), seg=12)
    m.use('glass')
    m.cyl(0, 0.39, 0, 0.78 * s, 0.06, (0.35, 0.62, 0.78), seg=12)
    m.use('neon')
    m.cyl(0, 0.45, 0, 0.66 * s, 0.02, (0.5, 0.8, 1.0), seg=12)
    # coluna central em degraus
    m.use('concrete')
    m.cyl(0, 0.4, 0, 0.24 * s, 0.3, (0.78, 0.76, 0.7), seg=10, r_topo=0.18)
    m.cyl(0, 0.7, 0, 0.16 * s, 0.55, (0.8, 0.78, 0.72), seg=10, r_topo=0.13)
    m.cyl(0, 1.25, 0, 0.42 * s, 0.12, (0.78, 0.76, 0.7), seg=12, r_topo=0.48)
    m.use('glass')
    m.cyl(0, 1.37, 0, 0.38 * s, 0.04, (0.35, 0.62, 0.78), seg=12)
    m.use('neon')
    m.cyl(0, 1.41, 0, 0.3 * s, 0.02, (0.5, 0.8, 1.0), seg=12)
    m.use('concrete')
    m.cyl(0, 1.43, 0, 0.08 * s, 0.32, (0.82, 0.8, 0.74), seg=8, r_topo=0.05)
    m.esfera(0, 1.82, 0, 0.11 * s, 0.14 * s, 0.11 * s, (0.82, 0.8, 0.74), seg=8, rings=5)
    # bicos e jatos de agua
    for k in range(4):
        a = math.pi / 4 + k * math.pi / 2
        x, z = math.cos(a) * 0.26 * s, math.sin(a) * 0.26 * s
        m.cyl(x, 1.08, z, 0.04 * s, 0.22, (0.72, 0.7, 0.64), seg=8, eixo='y')
        m.cyl(x + math.cos(a) * 0.05, 1.06, z + math.sin(a) * 0.05, 0.025, 0.3, (0.6, 0.78, 0.9), seg=6, eixo='x' if abs(math.cos(a)) > 0.5 else 'z')
    if not pequena:
        for sx in (-1, 1):
            m.use('concrete')
            m.box(sx * 1.15, 0.16, 0, 0.34, 0.32, 0.7, (0.7, 0.68, 0.62), tile=1.2)
            m.box(sx * 1.15, 0.36, 0, 0.42, 0.08, 0.8, (0.78, 0.76, 0.7), tile=1.2)
            m.use('foliage')
            for k in range(3):
                m.esfera(sx * 1.15, 0.5, -0.24 + k * 0.24, 0.13, 0.13, 0.13, (0.32, 0.58, 0.3), seg=6, rings=4)


def canteiro_flores(m):
    m.use('brick')
    m.box(0, 0.2, 0, 1.5, 0.4, 0.7, (0.62, 0.42, 0.34), tile=0.8)
    m.use('concrete')
    m.box(0, 0.42, 0, 1.6, 0.08, 0.8, (0.74, 0.72, 0.68), tile=1.0)
    m.use('wall')
    m.box(0, 0.08, 0, 1.6, 0.16, 0.8, (0.6, 0.58, 0.54), tile=1.0)
    m.use('asphalt')
    m.box(0, 0.45, 0, 1.38, 0.04, 0.58, (0.24, 0.2, 0.16), tile=1.2)
    cores = [(0.9, 0.3, 0.35), (0.95, 0.82, 0.3), (0.85, 0.45, 0.8), (0.95, 0.95, 0.9), (0.95, 0.55, 0.2)]
    for k in range(9):
        x = -0.6 + k * 0.15
        z = -0.14 + (k % 3) * 0.14
        h = 0.24 + (k % 3) * 0.06
        m.use('foliage')
        m.box(x, 0.46 + h / 2, z, 0.03, h, 0.03, (0.3, 0.56, 0.28), tile=1.0)
        m.box(x, 0.46 + h * 0.5, z + 0.04, 0.1, 0.08, 0.02, (0.32, 0.6, 0.3), tile=1.0)
        m.esfera(x, 0.46 + h + 0.05, z, 0.09, 0.08, 0.09, cores[k % len(cores)], seg=6, rings=4)
    m.use('foliage')
    m.esfera(-0.5, 0.56, 0.16, 0.16, 0.12, 0.16, (0.28, 0.54, 0.26), seg=7, rings=4)
    m.esfera(0.45, 0.56, -0.16, 0.18, 0.13, 0.18, (0.32, 0.6, 0.3), seg=7, rings=4)


def grama(m):
    m.use('asphalt')
    m.box(0, 0.01, 0, 1.1, 0.04, 1.1, (0.33, 0.28, 0.22), tile=1.1)
    m.use('foliage')
    for k in range(26):
        gx = -0.48 + (k * 0.37) % 0.96
        gz = -0.48 + (k * 0.61) % 0.96
        h = 0.16 + (k % 4) * 0.05
        cor = (0.28, 0.56 + (k % 3) * 0.06, 0.24)
        for j in range(3):
            dx = (j - 1) * 0.035
            m.tri((gx + dx - 0.03, 0.03, gz), (gx + dx + 0.03, 0.03, gz), (gx + dx * 1.6, 0.03 + h, gz + 0.02), cor)
            m.tri((gx + dx, 0.03, gz - 0.03), (gx + dx, 0.03, gz + 0.03), (gx + dx * 0.4, 0.03 + h * 0.85, gz + 0.02), cor)


def telefone_publico(m):
    w, d, h = 0.72, 0.72, 2.05
    m.use('concrete')
    m.box(0, 0.07, 0, w + 0.16, 0.14, d + 0.16, (0.56, 0.56, 0.58), tile=1.2)
    m.use('metal')
    for sx in (-1, 1):
        for sz in (-1, 1):
            m.box(sx * (w / 2 - 0.04), 0.14 + h / 2, sz * (d / 2 - 0.04), 0.1, h, 0.1, (0.32, 0.42, 0.52), tile=1.0)
    m.use('glass')
    for sz in (-1, 1):
        m.box(0, 0.14 + h * 0.52, sz * (d / 2 - 0.03), w - 0.12, h * 0.62, 0.035, GLASS)
    for sx in (-1, 1):
        m.box(sx * (w / 2 - 0.03), 0.14 + h * 0.52, 0, 0.035, h * 0.62, d - 0.12, GLASS)
    m.use('metal')
    m.box(0, 0.14 + h * 0.2, 0, w - 0.08, 0.1, d - 0.08, (0.3, 0.4, 0.5), tile=1.0)
    # topo
    m.box(0, 0.14 + h + 0.06, 0, w + 0.14, 0.14, d + 0.14, (0.28, 0.38, 0.48), tile=1.0)
    m.box(0, 0.14 + h + 0.16, 0, w * 0.82, 0.09, d * 0.82, (0.24, 0.32, 0.42), tile=1.0)
    m.use('neon')
    m.box(0, 0.14 + h * 0.86, d / 2 + 0.0, w * 0.72, 0.16, 0.06, (0.25, 0.75, 0.95))
    m.box(0, 0.14 + h - 0.2, d / 2 - 0.05, w * 0.5, 0.04, 0.08, (1.0, 0.95, 0.8))
    # telefone e revista
    m.use('metal')
    m.box(-0.06, 1.18, -d / 2 + 0.12, 0.24, 0.36, 0.14, (0.14, 0.14, 0.16), tile=0.8)
    m.box(-0.06, 1.32, -d / 2 + 0.2, 0.18, 0.07, 0.03, (0.4, 0.42, 0.45), tile=1.0)
    m.use('fabric')
    m.box(-0.06, 1.0, -d / 2 + 0.16, 0.42, 0.05, 0.16, (0.86, 0.74, 0.25), tile=1.0)
    m.box(0.06, 0.2, 0.0, 0.5, 0.04, 0.5, (0.6, 0.58, 0.54), tile=1.0)
