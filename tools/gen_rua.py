"""Arvores, placas, semaforos e objetos de rua detalhados."""
import math
from modelos_detalhados import Mesh
from gen_casas import escurecer, GLASS, MARCO, MADEIRA

MODELOS = {}


def reg(path, fn, tex='wall', tint=(1.0, 1.0, 1.0), rough=0.82, metal=0.05, **kw):
    MODELOS[path] = (fn, dict(texture=tex, tint=tint, roughness=rough, metallic=metal, **kw))


# ---------------------------------------------------------------- arvores

def arvore_detalhada(m, altura=2.2, copa=1.0, cor_tronco=(0.36, 0.25, 0.16),
                     folhas=((0.24, 0.52, 0.3), (0.3, 0.6, 0.34), (0.2, 0.44, 0.26)),
                     frutos=None, tronco_r=0.13, genero='frondosa', semente=1):
    if genero == 'palmeira':
        # tronco continuo levemente curvado com aneis discretos
        x = 0.0
        seg_h = 0.28
        n = int(2.1 / seg_h)
        for k in range(n):
            r = 0.15 - k * 0.011
            x += 0.012 * (k / n) ** 1.3
            m.use('wood')
            m.cyl(x, k * seg_h, 0, r, seg_h + 0.06, escurecer(cor_tronco, 0.9 + (k % 2) * 0.1), seg=12, r_topo=r * 0.94)
            m.use('wood')
            m.cyl(x, k * seg_h + seg_h - 0.02, 0, r + 0.012, 0.035, escurecer(cor_tronco, 0.74), seg=12)
        topo = n * seg_h
        m.use('foliage')
        for k in range(10):
            a = 2 * math.pi * k / 10
            dx, dz = math.cos(a), math.sin(a)
            px, pz = -dz, dx
            cor = folhas[k % len(folhas)]
            # folha em fita larga e arqueada para baixo
            pts = []
            for (rr, yy, ww) in ((0.02, 0.02, 0.07), (0.45, 0.2, 0.15), (0.95, 0.12, 0.16), (1.35, -0.22, 0.09), (1.6, -0.62, 0.02)):
                pts.append((x + dx * rr, topo + yy, dz * rr, ww))
            for i in range(len(pts) - 1):
                x0_, y0_, z0_, w0 = pts[i]
                x1_, y1_, z1_, w1 = pts[i + 1]
                a0 = (x0_ + px * w0, y0_ + 0.02, z0_ + pz * w0)
                a1 = (x0_ - px * w0, y0_ + 0.02, z0_ - pz * w0)
                b0 = (x1_ + px * w1, y1_, z1_ + pz * w1)
                b1 = (x1_ - px * w1, y1_, z1_ - pz * w1)
                m.face([a0, b0, b1, a1] if (a % (2 * math.pi)) < math.pi else [a1, b1, b0, a0], cor, 0.8)
                m.face([a1, b1, b0, a0] if (a % (2 * math.pi)) < math.pi else [a0, b0, b1, a1], escurecer(cor, 0.82), 0.8)
        m.use('wood')
        for k in range(3):
            a = k * 2.1
            m.esfera(x + math.cos(a) * 0.16, topo - 0.06, math.sin(a) * 0.16, 0.11, 0.12, 0.11, (0.42, 0.3, 0.16), seg=7, rings=4)
        return

    base = 0.06
    # raizes
    m.use('wood')
    for k in range(5):
        a = 2 * math.pi * k / 5 + semente * 0.3
        m.box(math.cos(a) * 0.2, 0.05, math.sin(a) * 0.2, 0.2, 0.1, 0.12, escurecer(cor_tronco, 0.8), tile=1.0)
    h_tronco = altura * 0.5
    m.use('wood')
    m.cyl(0, base, 0, tronco_r * 1.25, 0.18, escurecer(cor_tronco, 0.82), seg=10, r_topo=tronco_r * 1.1)
    m.cyl(0, base + 0.18, 0, tronco_r * 1.1, h_tronco - 0.18, cor_tronco, seg=10, r_topo=tronco_r * 0.72)
    # casca (fissuras verticais)
    for k in range(4):
        a = k * 1.57 + 0.4
        m.box(math.cos(a) * tronco_r * 0.85, base + h_tronco * 0.55, math.sin(a) * tronco_r * 0.85, 0.035, h_tronco * 0.75, 0.035, escurecer(cor_tronco, 0.7), tile=1.0)
    # galhos
    for k in range(3):
        a = k * 2.1 + semente
        dx, dz = math.cos(a), math.sin(a)
        m.use('wood')
        m.box(dx * 0.28, base + h_tronco + 0.12, dz * 0.28, 0.09, 0.55, 0.09, escurecer(cor_tronco, 0.9), tile=1.0)
        m.box(dx * 0.42, base + h_tronco + 0.3, dz * 0.42, 0.07, 0.4, 0.07, escurecer(cor_tronco, 0.86), tile=1.0)
    # copa: varias esferas
    cy = base + h_tronco + copa * 0.55
    m.use('foliage')
    blobs = [(0.0, 0.15, 0.0, 0.62), (0.42, -0.2, 0.12, 0.46), (-0.4, -0.12, -0.2, 0.48),
             (0.12, -0.05, 0.44, 0.44), (-0.16, 0.1, -0.44, 0.42), (0.3, 0.42, -0.1, 0.4),
             (-0.3, 0.36, 0.28, 0.38)]
    for i, (bx, by, bz, br) in enumerate(blobs):
        r = br * copa
        m.esfera(bx * copa, cy + by * copa, bz * copa, r, r * 0.9, r, folhas[i % len(folhas)], seg=16, rings=10, tile=0.9)
    if frutos:
        for k in range(9):
            a = k * 2.4
            rr = 0.28 + (k % 3) * 0.14
            fx = math.cos(a) * rr * copa
            fz = math.sin(a) * rr * copa
            fy = cy + (-0.25 + (k % 4) * 0.16) * copa
            m.esfera(fx, fy, fz, 0.075 * copa, 0.075 * copa, 0.075 * copa, frutos[k % len(frutos)], seg=10, rings=6)


# ---------------------------------------------------------------- placas

def placa_haste(m, alt=2.15, cor=(0.58, 0.6, 0.63)):
    m.use('concrete')
    m.cyl(0, 0, 0, 0.22, 0.12, (0.56, 0.56, 0.54), seg=10)
    m.use('metal')
    m.cyl(0, 0.1, 0, 0.1, 0.1, escurecer(cor, 0.85), seg=10)
    m.cyl(0, 0.2, 0, 0.055, alt, cor, seg=10)
    m.cyl(0, 0.2 + alt, 0, 0.07, 0.06, escurecer(cor, 0.8), seg=10)


def stop_sign(m):
    placa_haste(m, 2.05)
    y = 1.95
    m.use('metal')
    m.cyl(0, y, -0.04, 0.36, 0.04, (0.62, 0.64, 0.66), seg=8, eixo='z')
    m.use('fabric')
    m.cyl(0, y, -0.02, 0.42, 0.04, (0.82, 0.14, 0.12), seg=8, eixo='z')
    m.cyl(0, y, 0.02, 0.37, 0.03, (0.96, 0.95, 0.92), seg=8, eixo='z')
    m.cyl(0, y, 0.03, 0.32, 0.03, (0.82, 0.14, 0.12), seg=8, eixo='z')
    for k in range(4):
        m.box(-0.14 + k * 0.095, y, 0.055, 0.055, 0.16, 0.02, (0.97, 0.96, 0.93), tile=1.0)
    m.use('metal')
    m.box(0, y + 0.44, 0, 0.52, 0.05, 0.16, (0.4, 0.42, 0.45), tile=1.0)


def placa_limite(m, big=False):
    alt = 2.35 if big else 2.0
    placa_haste(m, alt)
    y = alt + 0.05
    w, h = (0.8, 0.8) if big else (0.58, 0.74)
    m.use('metal')
    m.box(0, y, -0.04, w + 0.04, h + 0.04, 0.05, (0.62, 0.64, 0.66), tile=1.0)
    m.use('fabric')
    m.box(0, y, 0.0, w, h, 0.04, (0.96, 0.95, 0.92), tile=1.0)
    for (sx, sy, sz, dy) in ((w + 0.02, 0.06, 0.05, h / 2), (w + 0.02, 0.06, 0.05, -h / 2)):
        m.box(0, y + dy, 0.025, sx, sy, sz, (0.82, 0.14, 0.12))
    for dx in (-w / 2, w / 2):
        m.box(dx, y, 0.025, 0.06, h + 0.02, 0.05, (0.82, 0.14, 0.12))
    # "numeros" simbolicos
    for k in range(2):
        cx = (-0.13 if k == 0 else 0.13) * (w / 0.58)
        m.use('fabric')
        m.box(cx, y + 0.02, 0.03, 0.1 * (w / 0.58), 0.3 * (h / 0.74), 0.02, (0.12, 0.12, 0.14), tile=1.0)
    if big:
        m.use('neon')
        m.box(0, y - h / 2 - 0.16, 0.02, w * 0.8, 0.12, 0.03, (0.95, 0.85, 0.3))


def placa_alta(m):
    # placa elevada de aviso com haste alta e placa dupla
    placa_haste(m, 2.55)
    m.use('metal')
    m.box(0, 2.45, -0.04, 0.72, 0.72, 0.05, (0.58, 0.6, 0.63), tile=1.0)
    m.use('fabric')
    # losango amarelo
    m.quad((0.0, 2.86, 0.0), (0.32, 2.45, 0.0), (0.0, 2.04, 0.0), (-0.32, 2.45, 0.0), (0.95, 0.8, 0.18), 1.0)
    m.quad((0.26, 2.45, 0.015), (0.0, 2.74, 0.015), (-0.26, 2.45, 0.015), (0.0, 2.16, 0.015), (0.12, 0.12, 0.13), 1.0)
    m.quad((0.2, 2.45, 0.02), (0.0, 2.67, 0.02), (-0.2, 2.45, 0.02), (0.0, 2.23, 0.02), (0.95, 0.8, 0.18), 1.0)
    m.use('fabric')
    m.box(0, 1.78, 0.02, 0.62, 0.22, 0.04, (0.16, 0.2, 0.3), tile=1.0)
    m.use('neon')
    m.box(0, 1.78, 0.05, 0.5, 0.09, 0.02, (0.85, 0.92, 1.0))


def no_parking(m):
    placa_haste(m, 2.05)
    y = 1.92
    m.use('metal')
    m.cyl(0, y, -0.04, 0.34, 0.05, (0.62, 0.64, 0.66), seg=14, eixo='z')
    m.use('fabric')
    m.cyl(0, y, -0.01, 0.36, 0.04, (0.86, 0.14, 0.12), seg=14, eixo='z')
    m.cyl(0, y, 0.02, 0.3, 0.04, (0.96, 0.95, 0.92), seg=14, eixo='z')
    m.cyl(0, y, 0.045, 0.23, 0.03, (0.12, 0.12, 0.16), seg=12, eixo='z')
    for k in range(3):
        m.box(-0.05 + k * 0.065, y + 0.02, 0.065, 0.05, 0.16, 0.02, (0.96, 0.95, 0.92), tile=1.0)
    m.box(0, y + 0.03, 0.08, 0.5, 0.055, 0.03, (0.86, 0.14, 0.12), tile=1.0)
    m.box(0, y - 0.12, 0.08, 0.1, 0.1, 0.03, (0.96, 0.95, 0.92), tile=1.0)


def parking_sign(m):
    placa_haste(m, 2.1)
    y = 1.95
    m.use('metal')
    m.box(0, y, -0.04, 0.66, 0.66, 0.05, (0.62, 0.64, 0.66), tile=1.0)
    m.use('fabric')
    m.box(0, y, 0.0, 0.58, 0.58, 0.04, (0.16, 0.42, 0.74), tile=1.0)
    m.box(-0.08, y, 0.035, 0.1, 0.34, 0.03, (0.96, 0.96, 0.94), tile=1.0)
    m.box(0.06, y + 0.12, 0.035, 0.2, 0.09, 0.03, (0.96, 0.96, 0.94), tile=1.0)
    m.box(0.06, y - 0.03, 0.035, 0.2, 0.08, 0.03, (0.96, 0.96, 0.94), tile=1.0)
    m.box(0.16, y + 0.05, 0.035, 0.09, 0.16, 0.03, (0.96, 0.96, 0.94), tile=1.0)


def direction_sign(m):
    placa_haste(m, 2.3)
    for i, (y, sinal, cor) in enumerate(((2.15, 1, (0.16, 0.5, 0.28)), (1.85, -1, (0.16, 0.42, 0.72)))):
        m.use('metal')
        m.box(sinal * 0.22, y, -0.04, 0.62, 0.2, 0.05, (0.62, 0.64, 0.66), tile=1.0)
        m.use('fabric')
        m.box(sinal * 0.22, y, 0.0, 0.56, 0.16, 0.04, cor, tile=1.0)
        tip = sinal * 0.56
        m.quad((tip, y + 0.12, 0.02), (tip + sinal * 0.14, y, 0.02), (tip, y - 0.12, 0.02), (tip - sinal * 0.02, y, 0.02), cor, 1.0)
        for k in range(3):
            m.box(sinal * (0.06 + k * 0.11), y, 0.035, 0.07, 0.07, 0.02, (0.96, 0.96, 0.94), tile=1.0)


def rua_sign(m):
    placa_haste(m, 2.45)
    for i, (y, ang) in enumerate(((2.45, 0.0), (2.2, 1.57))):
        m.use('metal')
        if i == 0:
            m.box(0.24, y, -0.04, 0.9, 0.2, 0.04, (0.62, 0.64, 0.66), tile=1.0)
            m.use('fabric')
            m.box(0.24, y, 0.0, 0.84, 0.16, 0.04, (0.16, 0.46, 0.3), tile=1.0)
            for k in range(4):
                m.box(0.0 + k * 0.16, y, 0.035, 0.1, 0.06, 0.02, (0.95, 0.95, 0.92), tile=1.0)
        else:
            m.box(0.0, y, 0.28, 0.04, 0.2, 0.74, (0.62, 0.64, 0.66), tile=1.0)
            m.use('fabric')
            m.box(0.0, y, 0.28, 0.04, 0.16, 0.68, (0.16, 0.46, 0.3), tile=1.0)
            for k in range(3):
                m.box(0.035, y, 0.06 + k * 0.16, 0.02, 0.06, 0.1, (0.95, 0.95, 0.92), tile=1.0)
    m.use('metal')
    m.esfera(0, 2.85, 0, 0.07, 0.09, 0.07, (0.7, 0.62, 0.3), seg=8, rings=4)


def semaforo(m):
    m.use('concrete')
    m.box(0, 0.09, 0, 0.42, 0.18, 0.42, (0.54, 0.54, 0.52), tile=1.2)
    m.use('metal')
    m.cyl(0, 0.16, 0, 0.07, 3.0, (0.42, 0.44, 0.47), seg=10)
    m.cyl(0, 0.16, 0, 0.12, 0.3, (0.36, 0.38, 0.41), seg=10, r_topo=0.08)
    # braco para a caixa
    m.box(0.38, 2.9, 0, 0.7, 0.09, 0.09, (0.42, 0.44, 0.47), tile=1.0)
    m.box(0.68, 2.82, 0, 0.06, 0.28, 0.06, (0.42, 0.44, 0.47), tile=1.0)
    # caixa do semaforo
    m.use('fabric')
    m.box(0.68, 2.7, 0.02, 0.26, 0.78, 0.22, (0.92, 0.74, 0.12), tile=1.0)
    m.box(0.68, 2.7, -0.12, 0.3, 0.82, 0.04, (0.16, 0.16, 0.18), tile=1.0)
    luzes = ((2.96, (1.0, 0.16, 0.12)), (2.7, (1.0, 0.82, 0.2)), (2.44, (0.2, 0.95, 0.35)))
    for y, cor in luzes:
        m.use('metal')
        m.cyl(0.68, y, 0.155, 0.1, 0.03, (0.12, 0.12, 0.14), seg=12, eixo='z')
        m.use('neon')
        m.esfera(0.68, y, 0.15, 0.085, 0.085, 0.05, cor, seg=10, rings=5)
        m.use('fabric')
        m.box(0.68, y + 0.09, 0.19, 0.22, 0.035, 0.1, (0.16, 0.16, 0.18), tile=1.0)
    # semaforo de pedestre e botao
    m.use('fabric')
    m.box(0.1, 1.55, 0.12, 0.24, 0.36, 0.14, (0.2, 0.21, 0.24), tile=1.0)
    m.use('neon')
    m.box(0.1, 1.63, 0.2, 0.15, 0.12, 0.03, (1.0, 0.3, 0.2))
    m.box(0.1, 1.46, 0.2, 0.15, 0.12, 0.03, (0.3, 1.0, 0.5))
    m.use('metal')
    m.box(0.13, 1.05, 0.1, 0.14, 0.2, 0.1, (0.95, 0.78, 0.2), tile=0.8)
    # placa de rua no poste
    m.use('fabric')
    m.box(-0.32, 2.25, 0.06, 0.62, 0.16, 0.04, (0.16, 0.46, 0.3), tile=1.0)
    for k in range(3):
        m.box(-0.5 + k * 0.16, 2.25, 0.09, 0.1, 0.06, 0.02, (0.95, 0.95, 0.92), tile=1.0)


def faixa(m):
    m.use('asphalt')
    m.box(0, 0.02, 0, 1.8, 0.08, 2.8, (0.26, 0.26, 0.29), tile=2.0)
    m.use('fabric')
    for k in range(6):
        z = -1.15 + k * 0.46
        m.box(0, 0.065, z, 1.5, 0.02, 0.22, (0.94, 0.93, 0.88), tile=1.0)
        m.box(0, 0.065, z, 1.5, 0.02, 0.22, (0.94, 0.93, 0.88), tile=1.0)
    m.use('concrete')
    for sx in (-1, 1):
        m.box(sx * 0.94, 0.05, 0, 0.2, 0.12, 2.84, (0.7, 0.7, 0.68), tile=1.5)


def painel_info(m):
    # outdoor de informacoes com mapa e luzes
    m.use('metal')
    for sx in (-1, 1):
        m.box(sx * 0.85, 1.35, 0, 0.14, 2.7, 0.14, (0.34, 0.36, 0.4), tile=1.0)
        m.box(sx * 0.85, 0.1, 0, 0.3, 0.2, 0.4, (0.54, 0.54, 0.54), tile=1.2)
    m.box(0, 2.24, 0, 2.14, 0.18, 0.35, (0.3, 0.32, 0.36), tile=1.2)
    m.use('wood')
    m.box(0, 1.35, 0, 1.72, 1.5, 0.12, (0.24, 0.22, 0.2), tile=1.0)
    m.use('fabric')
    m.box(0, 1.35, 0.07, 1.56, 1.34, 0.03, (0.2, 0.36, 0.28), tile=1.0)
    # mapa: ruas e quadras
    for k in range(3):
        m.box(-0.42 + k * 0.42, 1.35, 0.09, 0.08, 1.24, 0.02, (0.82, 0.8, 0.72), tile=1.0)
    for k in range(3):
        m.box(0, 0.92 + k * 0.44, 0.09, 1.44, 0.07, 0.02, (0.82, 0.8, 0.72), tile=1.0)
    blocos = [(-0.42, 1.56, (0.78, 0.42, 0.32)), (0.0, 1.56, (0.42, 0.58, 0.72)), (0.42, 1.56, (0.8, 0.7, 0.36)),
              (-0.42, 1.12, (0.6, 0.58, 0.66)), (0.0, 1.12, (0.5, 0.66, 0.44)), (0.42, 1.14, (0.78, 0.46, 0.36)),
              (-0.42, 0.9, (0.42, 0.58, 0.72)), (0.42, 0.9, (0.62, 0.62, 0.5))]
    for bx, by, cor in blocos:
        m.box(bx, by, 0.1, 0.3, 0.3, 0.02, cor, tile=1.0)
    m.use('neon')
    m.box(0, 2.02, 0.2, 1.7, 0.06, 0.08, (1.0, 0.94, 0.8))
    m.box(0.0, 1.62, 0.11, 0.06, 0.06, 0.02, (1.0, 0.3, 0.25))
    m.use('metal')
    m.box(0, 0.55, 0, 1.5, 0.07, 0.32, (0.32, 0.34, 0.38), tile=1.2)
