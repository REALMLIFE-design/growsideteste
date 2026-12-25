"""Modelos especiais: trailers, banco, posto, predio abandonado, banheiro publico."""
from modelos_detalhados import Mesh
from gen_casas import escurecer, GLASS, MARCO, MADEIRA

MODELOS = {}


def reg(path, fn, tex='wall', tint=(1.0, 1.0, 1.0), rough=0.82, metal=0.05, **kw):
    MODELOS[path] = (fn, dict(texture=tex, tint=tint, roughness=rough, metallic=metal, **kw))


def trailer_detalhado(m, w=3.0, d=1.85, h=1.55, parede=(0.9, 0.9, 0.88), teto=(0.72, 0.72, 0.7),
                     faixa=(0.3, 0.42, 0.55), luxo=False, antigo=False, parque=False):
    base = 0.32
    m.use('metal')
    # chassi e engate
    m.box(0, base - 0.08, 0, w * 0.96, 0.14, d * 0.9, (0.25, 0.26, 0.28), tile=1.0)
    m.box(w / 2 + 0.34, base - 0.06, 0, 0.62, 0.08, 0.08, (0.3, 0.31, 0.33), tile=1.0)
    m.box(w / 2 + 0.62, base - 0.12, 0.12, 0.08, 0.08, 0.34, (0.3, 0.31, 0.33), tile=1.0)
    m.cyl(w / 2 + 0.64, base - 0.2, 0, 0.05, 0.16, (0.6, 0.6, 0.62), seg=8)
    # rodas
    if parque:
        m.roda(-w * 0.18, 0.34, d / 2 - 0.04, 0.34, 0.2)
        m.roda(-w * 0.18, 0.34, -d / 2 + 0.04, 0.34, 0.2)
        for k in range(3):
            m.use('brick')
            m.box(-w * 0.36 + k * w * 0.3, 0.14, d / 2 - 0.25, 0.24, 0.28, 0.18, (0.62, 0.6, 0.55), tile=0.8)
            m.box(-w * 0.36 + k * w * 0.3, 0.14, -d / 2 + 0.25, 0.24, 0.28, 0.18, (0.62, 0.6, 0.55), tile=0.8)
    else:
        for x in (-w * 0.24, w * 0.24):
            m.roda(x, 0.35, d / 2 - 0.02, 0.35, 0.22)
            m.roda(x, 0.35, -d / 2 + 0.02, 0.35, 0.22)
            for s in (-1, 1):
                m.use('metal')
                m.box(x, base + 0.05, s * (d / 2 + 0.03), 0.86, 0.12, 0.12, escurecer(parede, 0.8), tile=1.0)
    # corpo
    m.use('wall')
    m.box(0, base + h / 2, 0, w, h, d, parede, tile=1.6)
    # frisos verticais metalicos
    m.use('metal')
    n = int(w / 0.46)
    for k in range(n + 1):
        x = -w / 2 + k * w / n
        for s in (-1, 1):
            m.box(x, base + h / 2, s * (d / 2 + 0.012), 0.035, h, 0.03, (0.8, 0.8, 0.82), tile=1.0)
    # faixa lateral e cantos
    m.box(0, base + h * 0.52, d / 2 + 0.03, w + 0.04, 0.18, 0.03, faixa, tile=1.0)
    m.box(0, base + h * 0.52, -d / 2 - 0.03, w + 0.04, 0.18, 0.03, faixa, tile=1.0)
    for sx in (-1, 1):
        for sz in (-1, 1):
            m.box(sx * (w / 2 - 0.04), base + h / 2, sz * (d / 2 - 0.04), 0.09, h + 0.04, 0.09, MARCO, tile=1.0)
    # rodape
    m.use('brick')
    m.box(0, base - 0.05, 0, w + 0.03, 0.14, d + 0.03, escurecer(parede, 0.55), tile=1.2)
    # teto
    m.use('metal')
    m.box(0, base + h + 0.06, 0, w + 0.14, 0.12, d + 0.14, teto, tile=1.4)
    m.box(0, base + h + 0.13, 0, w * 0.8, 0.07, d * 0.85, escurecer(teto, 1.12), tile=1.4)
    m.use('metal')
    m.box(w * 0.16, base + h + 0.28, -d * 0.12, 0.5, 0.3, 0.42, (0.76, 0.78, 0.8), tile=1.0)
    m.cyl(w * 0.16, base + h + 0.28, -d * 0.12 + 0.22, 0.14, 0.03, (0.28, 0.3, 0.32), seg=10, eixo='z')
    m.cyl(w * 0.4, base + h + 0.15, -d * 0.25, 0.045, 0.35, (0.55, 0.57, 0.6), seg=8)
    # janelas e porta
    for k, x in enumerate((-w * 0.28, w * 0.1)):
        m.janela(x, base + h * 0.62, d / 2, 'f', 0.5, 0.5, GLASS, MARCO, (0.36, 0.42, 0.5) if not luxo else None, False)
        m.janela(x, base + h * 0.62, -d / 2, 'b', 0.5, 0.5, GLASS, MARCO, None, False)
    m.janela(w / 2, base + h * 0.62, 0, 'x', 0.55, 0.45, GLASS, MARCO, None, False)
    dw, dh = 0.62, min(1.05, h * 0.72)
    dx = w * 0.33
    m.porta(dx, base, d / 2, 'f', dw, dh, (0.5, 0.42, 0.34) if not luxo else (0.72, 0.12, 0.12), MARCO)
    # escadas
    m.use('metal')
    m.box(dx, 0.16, d / 2 + 0.32, dw + 0.2, 0.05, 0.34, (0.55, 0.57, 0.6), tile=1.0)
    m.box(dx, 0.06, d / 2 + 0.58, dw + 0.2, 0.05, 0.24, (0.55, 0.57, 0.6), tile=1.0)
    for sx in (-1, 1):
        m.box(dx + sx * (dw / 2 - 0.02), 0.42, d / 2 + 0.28, 0.05, 0.05, 0.6, (0.32, 0.33, 0.35), tile=1.0)
        m.box(dx + sx * (dw / 2 - 0.02), 0.3, d / 2 + 0.46, 0.04, 0.42, 0.04, (0.32, 0.33, 0.35), tile=1.0)
    # toldo opcional e luz
    if parque or antigo:
        m.toldo(dx, base + dh + 0.25, d / 2, 'f', 1.5, 0.85, (0.72, 0.24, 0.2), (0.92, 0.9, 0.84), listras=7, queda=0.22)
    m.use('neon')
    m.box(dx - 0.28, base + dh + 0.08, d / 2 + 0.1, 0.12, 0.14, 0.1, (1.0, 0.9, 0.62))
    # bujoes de gas
    if parque or not luxo:
        m.use('metal')
        for sz in (-1, 1):
            m.cyl(w / 2 + 0.22, 0.12, sz * 0.18, 0.14, 0.5, (0.82, 0.84, 0.86), seg=10)
            m.cyl(w / 2 + 0.22, 0.62, sz * 0.18, 0.06, 0.08, (0.4, 0.42, 0.45), seg=8)
    # rodas de ventilacao
    m.use('metal')
    for x in (-w * 0.1, w * 0.2):
        m.box(x, base + 0.28, d / 2 + 0.02, 0.26, 0.14, 0.04, (0.42, 0.44, 0.47), tile=1.0)


def banco_classico(m, w=3.2, d=2.6, h=2.6):
    parede = (0.86, 0.84, 0.78)
    base = 0.3
    m.use('concrete')
    m.box(0, base / 2, 0, w + 0.5, base, d + 0.5, (0.62, 0.6, 0.56), tile=1.5)
    for k in range(4):
        m.box(0, 0.12 + k * 0.12, d / 2 + 0.9 - k * 0.22, w * 0.7 - k * 0.2, 0.12, 0.34, (0.68, 0.66, 0.62), tile=1.5)
    m.use('wall')
    m.box(0, base + h / 2, -0.1, w, h, d - 0.5, parede, tile=2.0)
    # colunas
    m.use('concrete')
    for x in (-w * 0.4, -w * 0.24, -w * 0.08, w * 0.08, w * 0.24, w * 0.4):
        z = d / 2 - 0.2
        m.box(x, base + 0.12, z, 0.36, 0.24, 0.36, (0.9, 0.88, 0.82), tile=1.0)
        m.cyl(x, base + 0.24, z, 0.14, h * 0.78, (0.92, 0.9, 0.84), seg=10, r_topo=0.12)
        for k in range(4):
            m.cyl(x, base + 0.5 + k * h * 0.17, z, 0.015, h * 0.15, (0.78, 0.76, 0.7), seg=6)
        m.box(x, base + 0.3 + h * 0.78, z, 0.38, 0.1, 0.38, (0.9, 0.88, 0.82), tile=1.0)
        m.box(x, base + 0.44 + h * 0.78, z, 0.3, 0.14, 0.3, (0.94, 0.92, 0.86), tile=1.0)
    # entablamento
    m.use('concrete')
    y = base + 0.65 + h * 0.78
    m.box(0, y, d / 2 - 0.15, w + 0.3, 0.22, 0.55, (0.9, 0.88, 0.82), tile=1.5)
    m.box(0, y + 0.26, d / 2 - 0.15, w + 0.45, 0.26, 0.66, (0.86, 0.84, 0.78), tile=1.5)
    for k in range(9):
        m.box(-w * 0.4 + k * w * 0.1, y + 0.26, d / 2 + 0.19, 0.12, 0.2, 0.06, (0.72, 0.7, 0.64), tile=1.0)
    # frontao
    m.use('roof')
    m.tri((-w / 2 - 0.25, y + 0.4, d / 2 + 0.18), (w / 2 + 0.25, y + 0.4, d / 2 + 0.18), (0, y + 1.0, d / 2 + 0.18), (0.82, 0.8, 0.74), 1.5)
    m.use('concrete')
    m.tri((-w * 0.32, y + 0.45, d / 2 + 0.22), (w * 0.32, y + 0.45, d / 2 + 0.22), (0, y + 0.8, d / 2 + 0.22), (0.68, 0.66, 0.6), 1.0)
    m.use('neon')
    m.cyl(0, y + 0.55, d / 2 + 0.27, 0.13, 0.04, (1.0, 0.85, 0.4), seg=12, eixo='z')
    # telhado
    m.telhado(0, base + h, -0.1, w, d - 0.5, 0.7, (0.3, 0.32, 0.36), parede, 0.18, tile=1.5)
    # janelas altas e porta dupla
    for x in (-w * 0.32, w * 0.32):
        m.janela(x, base + h * 0.55, -d * 0.1 + (d - 0.5) / 2, 'f', 0.5, 1.2, GLASS, MARCO, None, False)
    m.use('wood')
    m.box(0, base + 0.85, -d * 0.1 + (d - 0.5) / 2 + 0.03, 1.0, 1.7, 0.08, (0.35, 0.2, 0.14), tile=1.0)
    for k in (-1, 1):
        m.box(k * 0.26, base + 0.85, -d * 0.1 + (d - 0.5) / 2 + 0.08, 0.4, 1.45, 0.03, (0.46, 0.28, 0.18), tile=1.0)
        m.box(k * 0.26, base + 0.9, -d * 0.1 + (d - 0.5) / 2 + 0.1, 0.04, 0.24, 0.04, (0.88, 0.76, 0.36), tile=1.0)
    m.use('neon')
    m.box(0, base + 1.86, -d * 0.1 + (d - 0.5) / 2 + 0.1, 0.9, 0.24, 0.06, (0.25, 0.8, 0.5))
    # letreiro e lanternas
    m.use('wood')
    m.box(0, base + h * 0.55 + 0.15, -d * 0.1 + (d - 0.5) / 2 + 0.42, 1.5, 0.36, 0.08, (0.18, 0.16, 0.14), tile=1.0)
    m.use('neon')
    m.box(0, base + h * 0.55 + 0.15, -d * 0.1 + (d - 0.5) / 2 + 0.47, 1.3, 0.22, 0.04, (1.0, 0.88, 0.5))
    m.use('metal')
    for sx in (-1, 1):
        px = sx * (w * 0.42)
        m.box(px, base + 0.55, d / 2 + 0.55, 0.06, 1.0, 0.06, (0.22, 0.22, 0.24), tile=1.0)
        m.use('neon')
        m.box(px, base + 1.1, d / 2 + 0.55, 0.2, 0.28, 0.2, (1.0, 0.88, 0.6))
        m.use('metal')


def posto_gasolina(m):
    w = 3.6
    # patio
    m.use('concrete')
    m.box(0, -0.02, 0.2, w + 1.0, 0.1, 4.6, (0.62, 0.62, 0.64), tile=2.0)
    m.box(0, 0.05, 1.7, w + 0.9, 0.08, 0.3, (0.86, 0.74, 0.18), tile=2.0)
    m.box(0, 0.05, -0.4, w + 0.9, 0.08, 0.2, (0.78, 0.8, 0.82), tile=2.0)
    # cobertura
    m.use('metal')
    m.box(0, 2.85, 0.55, w + 0.4, 0.26, 2.7, (0.88, 0.88, 0.86), tile=1.5)
    m.use('fabric')
    m.box(0, 2.68, 1.94, w + 0.44, 0.26, 0.06, (0.82, 0.2, 0.16), tile=1.0)
    m.box(0, 2.68, -0.84, w + 0.44, 0.26, 0.06, (0.82, 0.2, 0.16), tile=1.0)
    m.use('neon')
    for x in (-w * 0.36, 0, w * 0.36):
        m.box(x, 2.66, 0.55, 0.9, 0.08, 0.28, (1.0, 0.96, 0.82))
    # pilares
    m.use('concrete')
    for x in (-w / 2 + 0.1, -w / 6, w / 6, w / 2 - 0.1):
        m.box(x, 1.38, 0.55, 0.26, 2.7, 0.26, (0.86, 0.86, 0.84), tile=1.0)
        m.box(x, 0.14, 0.55, 0.42, 0.28, 0.42, (0.6, 0.6, 0.6), tile=1.0)
        m.box(x, 2.56, 0.55, 0.4, 0.1, 0.4, (0.7, 0.7, 0.7), tile=1.0)
    # bombas
    for x in (-w * 0.28, w * 0.28):
        m.use('concrete')
        m.box(x, 0.14, 0.6, 0.72, 0.28, 0.52, (0.56, 0.56, 0.58), tile=1.0)
        m.use('metal')
        m.box(x, 0.85, 0.6, 0.46, 1.15, 0.34, (0.84, 0.86, 0.88), tile=0.8)
        m.box(x, 1.4, 0.6, 0.52, 0.12, 0.4, (0.78, 0.2, 0.16), tile=1.0)
        m.use('neon')
        m.box(x, 1.02, 0.78, 0.3, 0.22, 0.03, (0.35, 0.9, 0.55))
        m.use('metal')
        m.box(x + 0.12, 0.82, 0.8, 0.18, 0.28, 0.03, (0.32, 0.34, 0.37), tile=1.0)
        # mangueira
        m.cyl(x - 0.28, 0.45, 0.6, 0.045, 0.7, (0.16, 0.16, 0.18), seg=8)
        m.cyl(x - 0.28, 0.45, 0.6, 0.07, 0.08, (0.8, 0.8, 0.82), seg=8)
        m.box(x - 0.3, 1.15, 0.78, 0.1, 0.3, 0.12, (0.78, 0.2, 0.16), tile=1.0)
    # loja de conveniencia ao fundo
    m.use('wall')
    m.box(0, 1.05, -1.25, w * 0.92, 2.1, 0.5, (0.88, 0.86, 0.8), tile=1.8)
    m.use('roof')
    m.box(0, 2.15, -1.25, w * 0.98, 0.12, 0.66, (0.6, 0.56, 0.5), tile=1.5)
    m.use('glass')
    for x in (-w * 0.28, -w * 0.05):
        m.box(x, 1.05, -1.0, 0.72, 1.25, 0.05, GLASS)
    m.use('wood')
    m.box(w * 0.22, 1.0, -0.98, 0.64, 1.55, 0.07, (0.4, 0.3, 0.22), tile=1.0)
    m.use('glass')
    m.box(w * 0.22, 1.2, -0.94, 0.34, 0.7, 0.04, GLASS)
    m.use('neon')
    m.box(0, 1.95, -0.98, w * 0.56, 0.34, 0.06, (0.84, 0.24, 0.18))
    # totem de preco
    m.use('metal')
    m.box(-w / 2 - 0.55, 1.1, 1.5, 0.16, 2.2, 0.16, (0.3, 0.31, 0.33), tile=1.0)
    m.box(-w / 2 - 0.55, 2.0, 1.5, 0.86, 0.86, 0.1, (0.82, 0.2, 0.16), tile=1.0)
    m.use('neon')
    for k in range(3):
        m.box(-w / 2 - 0.55, 2.26 - k * 0.24, 1.56, 0.58, 0.1, 0.03, (1.0, 0.9, 0.4))
    m.use('metal')
    for z in (-0.3, 0.9, 1.9):
        for sx in (-w / 2 + 0.2, w / 2 - 0.2):
            m.cyl(sx, 0, z, 0.06, 0.5, (0.86, 0.72, 0.2), seg=8)
            m.box(sx, 0.52, z, 0.1, 0.06, 0.1, (0.2, 0.2, 0.22), tile=1.0)


def predio_abandonado(m):
    w, d, h = 2.5, 2.3, 1.9
    parede = (0.58, 0.54, 0.48)
    m.use('brick')
    m.box(0, 0.14, 0, w + 0.12, 0.28, d + 0.12, (0.46, 0.44, 0.4), tile=2.0)
    m.box(0, 0.28 + h * 1.5, 0, w, h * 3, d, parede, tile=2.2)
    # faixas de andar
    m.use('concrete')
    for a in (1, 2):
        m.box(0, 0.28 + h * a, 0, w + 0.14, 0.14, d + 0.14, (0.5, 0.48, 0.44), tile=1.5)
    # topo quebrado (parapeito em pedacos)
    for k in range(6):
        x = -w / 2 + 0.2 + k * w * 0.16
        alt = 0.35 if k in (1, 4) else 0.22
        m.box(x, 0.28 + h * 3 + alt / 2, d / 2 - 0.04, w / 6 - 0.03, alt, 0.16, (0.52, 0.48, 0.43), tile=1.6)
        m.box(x, 0.28 + h * 3 + alt / 2, -d / 2 + 0.04, w / 6 - 0.03, alt, 0.16, (0.52, 0.48, 0.43), tile=1.6)
    m.use('roof')
    m.box(0, 0.28 + h * 3 + 0.04, 0, w - 0.1, 0.1, d - 0.1, (0.36, 0.34, 0.33), tile=2.0)
    m.box(w * 0.22, 0.28 + h * 3 + 0.24, -d * 0.15, 0.46, 0.3, 0.5, (0.45, 0.44, 0.42), tile=1.0)
    # janelas: algumas tapadas com tabuas
    import math
    for a in range(3):
        cy = 0.28 + h * a + h * 0.56
        for x in (-w * 0.3, -w * 0.03, w * 0.3):
            m.janela(x, cy, d / 2, 'f', 0.5, 0.62, (0.16, 0.18, 0.22), (0.4, 0.36, 0.3), None, False)
            if (a + int(x * 10)) % 2 == 0:
                m.use('wood')
                for k in range(3):
                    m.box(x, cy - 0.2 + k * 0.2, d / 2 + 0.12, 0.62 + (k % 2) * 0.08, 0.09, 0.05, (0.46, 0.36, 0.24), tile=1.0)
                m.use('wall')
            m.janela(-x, cy, -d / 2, 'b', 0.5, 0.62, (0.16, 0.18, 0.22), (0.4, 0.36, 0.3), None, False)
        for sz in (-1, 1):
            for z in (-d * 0.25, d * 0.25):
                m.janela(w / 2, cy, z, 'x', 0.44, 0.58, (0.16, 0.18, 0.22), (0.4, 0.36, 0.3), None, False)
                m.janela(-w / 2, cy, z, 'i', 0.44, 0.58, (0.16, 0.18, 0.22), (0.4, 0.36, 0.3), None, False)
    # porta tapada
    m.use('wood')
    m.box(0.42, 0.86, d / 2 + 0.03, 0.62, 1.2, 0.08, (0.4, 0.32, 0.22), tile=1.0)
    for k in range(4):
        m.box(0.42 + (k % 2) * 0.03, 0.4 + k * 0.3, d / 2 + 0.08, 0.78, 0.1, 0.05, (0.5, 0.4, 0.28), tile=1.0)
    # escada de incendio simplificada
    m.use('metal')
    for a in (1, 2):
        y = 0.28 + h * a - 0.02
        m.box(-w * 0.3, y, d / 2 + 0.28, 0.86, 0.06, 0.42, (0.28, 0.28, 0.3), tile=1.0)
        m.box(-w * 0.3, y + 0.42, d / 2 + 0.46, 0.86, 0.05, 0.05, (0.3, 0.3, 0.32), tile=1.0)
        for k in range(4):
            m.box(-w * 0.3 - 0.4 + k * 0.27, y + 0.21, d / 2 + 0.46, 0.03, 0.42, 0.03, (0.3, 0.3, 0.32), tile=1.0)
    for k in range(5):
        m.box(-w * 0.3, 0.6 + k * 0.35, d / 2 + 0.44, 0.4, 0.035, 0.035, (0.3, 0.3, 0.32), tile=1.0)
    # entulho
    m.use('brick')
    for k, (x, s) in enumerate(((w * 0.1, 0.3), (w * 0.22, 0.22), (-w * 0.1, 0.24), (w * 0.36, 0.18))):
        m.box(x, s / 2, d / 2 + 0.45 + (k % 2) * 0.2, s, s * 0.7, s, (0.55, 0.5, 0.44), tile=0.7)
    m.use('wood')
    m.box(0.02, 0.03, d / 2 + 0.42, 0.9, 0.06, 0.08, (0.45, 0.36, 0.25), tile=1.0)


def banheiro_publico(m):
    w, d, h = 1.8, 1.25, 1.35
    parede = (0.72, 0.75, 0.72)
    m.use('concrete')
    m.box(0, 0.08, 0, w + 0.14, 0.16, d + 0.14, (0.56, 0.56, 0.54), tile=1.5)
    m.use('wall')
    m.box(0, 0.16 + h / 2, 0, w, h, d, parede, tile=2.0)
    m.use('roof')
    m.telhado(0, 0.16 + h, 0, w, d, 0.34, (0.34, 0.36, 0.4), parede, 0.16, tile=1.4)
    # duas portas
    for k, x in enumerate((-w * 0.25, w * 0.25)):
        cor = (0.24, 0.42, 0.6) if k == 0 else (0.64, 0.28, 0.32)
        m.porta(x, 0.16, d / 2, 'f', 0.46, 0.95, cor, (0.86, 0.85, 0.8), False)
        m.use('neon')
        m.box(x, 0.16 + 1.06, d / 2 + 0.1, 0.22, 0.12, 0.05, (0.85, 0.9, 1.0) if k == 0 else (1.0, 0.82, 0.84))
        m.use('wall')
    # janelas altas com grade
    for sz in (-1, 1):
        for x in (-w * 0.3, w * 0.3):
            m.janela(x, 0.16 + h * 0.72, sz * d / 2, 'f' if sz > 0 else 'b', 0.34, 0.28, GLASS, MARCO, None, False, barras=True)
    # ventilacao e luminaria
    m.use('metal')
    for k in range(3):
        m.cyl(-0.4 + k * 0.4, 0.16 + h + 0.26, -d * 0.2, 0.09, 0.3, (0.55, 0.57, 0.6), seg=8)
        m.cyl(-0.4 + k * 0.4, 0.16 + h + 0.55, -d * 0.2, 0.13, 0.05, (0.4, 0.42, 0.45), seg=8)
    m.use('neon')
    m.box(w / 2 + 0.06, 0.16 + h * 0.86, 0, 0.1, 0.16, 0.3, (1.0, 0.92, 0.7))
    # lixeira e placa
    m.use('metal')
    m.cyl(w / 2 - 0.25, 0.16, d / 2 + 0.42, 0.16, 0.42, (0.32, 0.34, 0.37), seg=10)
    m.cyl(w / 2 - 0.25, 0.58, d / 2 + 0.42, 0.18, 0.05, (0.24, 0.26, 0.28), seg=10)
