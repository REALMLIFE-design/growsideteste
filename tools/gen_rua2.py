"""Calcadas, cercas, mobiliario urbano, escada de incendio, neon e ferramentas agricolas."""
from modelos_detalhados import Mesh
from gen_casas import escurecer, GLASS, MARCO, MADEIRA

MODELOS = {}


def reg(path, fn, tex='wall', tint=(1.0, 1.0, 1.0), rough=0.82, metal=0.05, **kw):
    MODELOS[path] = (fn, dict(texture=tex, tint=tint, roughness=rough, metallic=metal, **kw))


def calcada(m, w=3.0, d=2.0, intertravada=False):
    m.use('sidewalk')
    m.box(0, 0.06, 0, w, 0.12, d, (0.74, 0.73, 0.7), tile=1.0)
    m.use('concrete')
    m.box(0, 0.13, d / 2 - 0.06, w, 0.04, 0.14, (0.82, 0.81, 0.78), tile=1.0)
    m.box(0, 0.13, -d / 2 + 0.06, w, 0.04, 0.14, (0.82, 0.81, 0.78), tile=1.0)
    if intertravada:
        cores = ((0.68, 0.64, 0.58), (0.76, 0.71, 0.63), (0.62, 0.6, 0.57), (0.72, 0.67, 0.6))
        nx, nz = 8, 5
        tw, td = (w - 0.3) / nx, (d - 0.3) / nz
        for ix in range(nx):
            for iz in range(nz):
                cor = cores[(ix * 3 + iz * 5 + (ix * iz) % 3) % len(cores)]
                x = -w / 2 + 0.15 + tw * (ix + 0.5)
                z = -d / 2 + 0.15 + td * (iz + 0.5)
                m.use('sidewalk')
                m.quad((x - tw / 2 + 0.01, 0.125, z + td / 2 - 0.01), (x + tw / 2 - 0.01, 0.125, z + td / 2 - 0.01),
                       (x + tw / 2 - 0.01, 0.125, z - td / 2 + 0.01), (x - tw / 2 + 0.01, 0.125, z - td / 2 + 0.01), cor, 0.5)
    # faixa tatil amarela e ralo
    m.use('fabric')
    for k in range(5):
        m.box(-w * 0.3 + k * 0.16, 0.132, -d * 0.22, 0.1, 0.02, d * 0.5, (0.86, 0.72, 0.2), tile=0.8)
    m.use('metal')
    m.box(w * 0.32, 0.13, d * 0.25, 0.42, 0.02, 0.42, (0.3, 0.32, 0.35), tile=1.0)
    for k in range(5):
        m.box(w * 0.32, 0.143, d * 0.25 - 0.16 + k * 0.08, 0.36, 0.01, 0.035, (0.16, 0.17, 0.19), tile=1.0)
    m.use('concrete')
    m.box(-w * 0.3, 0.1, d / 2 - 0.02, 0.9, 0.08, 0.12, (0.6, 0.6, 0.58), tile=1.0)


def cerca(m, comprimento=3.0, altura=1.05, cor=(0.94, 0.93, 0.9), postes=2, portao=False):
    m.use('concrete')
    n_post = postes
    xs = [-comprimento / 2 + i * comprimento / (n_post - 1) for i in range(n_post)]
    for x in xs:
        m.box(x, 0.08, 0, 0.26, 0.16, 0.26, (0.58, 0.58, 0.55), tile=1.2)
        m.use('wood')
        m.box(x, 0.16 + altura * 0.5, 0, 0.15, altura + 0.2, 0.15, cor, tile=1.0)
        m.use('roof')
        m.cyl(x, 0.16 + altura + 0.2, 0, 0.13, 0.1, escurecer(cor, 0.85), seg=4, r_topo=0.02)
        m.use('concrete')
    # travessas
    m.use('wood')
    for y in (0.16 + altura * 0.28, 0.16 + altura * 0.74):
        m.box(0, y, 0, comprimento - 0.12, 0.09, 0.06, escurecer(cor, 0.92), tile=1.0)
    # tabuas com ponta
    n = int((comprimento - 0.3) / 0.17)
    for k in range(n):
        x = -comprimento / 2 + 0.2 + k * (comprimento - 0.4) / max(1, n - 1)
        if portao and abs(x) < comprimento * 0.18:
            continue
        m.use('wood')
        m.box(x, 0.16 + altura * 0.42, 0.03, 0.1, altura * 0.84, 0.035, cor, tile=1.0)
        m.use('roof')
        m.tri((x - 0.05, 0.16 + altura * 0.84, 0.03), (x + 0.05, 0.16 + altura * 0.84, 0.03), (x, 0.16 + altura * 0.94, 0.03), cor, 1.0)
    if portao:
        m.use('wood')
        m.box(-comprimento * 0.18, 0.16 + altura * 0.42, 0.03, 0.13, altura * 0.86, 0.09, escurecer(cor, 0.9), tile=1.0)
        m.box(comprimento * 0.18, 0.16 + altura * 0.42, 0.03, 0.13, altura * 0.86, 0.09, escurecer(cor, 0.9), tile=1.0)
        m.use('metal')
        m.box(comprimento * 0.1, 0.16 + altura * 0.5, 0.1, 0.06, 0.06, 0.06, (0.3, 0.3, 0.32), tile=1.0)


def park_bench(m):
    # banco de praca: ripas de madeira e ferragens
    comp = 1.6
    m.use('metal')
    for sx in (-1, 1):
        x = sx * comp * 0.36
        m.box(x, 0.04, 0, 0.12, 0.08, 0.5, (0.2, 0.21, 0.23), tile=1.0)
        m.box(x, 0.24, 0.16, 0.1, 0.42, 0.1, (0.2, 0.21, 0.23), tile=1.0)
        m.box(x, 0.24, -0.16, 0.1, 0.42, 0.1, (0.2, 0.21, 0.23), tile=1.0)
        m.box(x, 0.46, -0.02, 0.1, 0.08, 0.52, (0.2, 0.21, 0.23), tile=1.0)
        m.box(x, 0.62, -0.24, 0.09, 0.5, 0.09, (0.2, 0.21, 0.23), tile=1.0)
        m.box(x, 0.88, -0.24, 0.09, 0.08, 0.44, (0.2, 0.21, 0.23), tile=1.0)
        # braco
        m.box(x, 0.62, 0.16, 0.07, 0.07, 0.44, (0.2, 0.21, 0.23), tile=1.0)
        m.box(x, 0.56, 0.36, 0.07, 0.18, 0.07, (0.2, 0.21, 0.23), tile=1.0)
    m.use('wood')
    for k in range(5):
        z = -0.18 + k * 0.09
        m.box(0, 0.45, z, comp, 0.045, 0.075, (0.52, 0.36, 0.22), tile=1.0)
    for k in range(4):
        y = 0.62 + k * 0.09
        m.box(0, y, -0.275 - k * 0.012, comp, 0.07, 0.04, (0.56, 0.4, 0.25), tile=1.0)
    # parafusos
    m.use('metal')
    for sx in (-1, 1):
        for z in (-0.18, 0.18):
            m.cyl(sx * comp * 0.36, 0.47, z, 0.018, 0.015, (0.7, 0.7, 0.72), seg=6)


def lixeira(m, raio=0.26, altura=0.68, cor=(0.3, 0.34, 0.32), tampa=True):
    m.use('concrete')
    m.cyl(0, 0, 0, raio + 0.06, 0.05, (0.5, 0.5, 0.48), seg=12)
    m.use('metal')
    m.cyl(0, 0.05, 0, raio, altura, cor, seg=14)
    for k in range(10):
        a = 2 * 3.14159265 * k / 10
        m.box(__import__('math').cos(a) * raio * 0.98, 0.05 + altura * 0.5, __import__('math').sin(a) * raio * 0.98, 0.025, altura * 0.9, 0.025, escurecer(cor, 1.18), tile=1.0)
    m.cyl(0, 0.05 + altura * 0.1, 0, raio + 0.025, 0.04, (0.24, 0.26, 0.26), seg=14)
    m.cyl(0, 0.05 + altura * 0.62, 0, raio + 0.025, 0.04, (0.24, 0.26, 0.26), seg=14)
    if tampa:
        m.cyl(0, 0.05 + altura, 0, raio + 0.045, 0.07, escurecer(cor, 0.8), seg=14)
        m.esfera(0, 0.12 + altura + 0.07, 0, raio * 0.9, 0.12, raio * 0.9, escurecer(cor, 0.72), seg=12, rings=4)
        m.box(0, 0.12 + altura + 0.2, 0, 0.06, 0.06, 0.06, (0.5, 0.52, 0.54), tile=1.0)
    for sx in (-1, 1):
        m.box(sx * (raio + 0.03), 0.05 + altura * 0.8, 0, 0.05, 0.06, 0.16, (0.2, 0.22, 0.24), tile=1.0)


def lixeira_pequena(m):
    m.use('metal')
    m.box(0, 0.26, 0, 0.42, 0.52, 0.42, (0.34, 0.42, 0.36), tile=1.0)
    m.box(0, 0.53, 0, 0.46, 0.07, 0.46, (0.24, 0.3, 0.26), tile=1.0)
    m.box(0, 0.12, 0.22, 0.34, 0.2, 0.03, (0.28, 0.34, 0.3), tile=1.0)
    for sx in (-1, 1):
        m.box(sx * 0.23, 0.42, 0, 0.05, 0.07, 0.14, (0.2, 0.22, 0.24), tile=1.0)
    m.use('neon')
    m.box(0, 0.36, 0.215, 0.16, 0.06, 0.02, (0.9, 0.9, 0.85))


def mailbox(m):
    m.use('concrete')
    m.box(0, 0.07, 0, 0.3, 0.14, 0.3, (0.56, 0.56, 0.54), tile=1.2)
    m.use('wood')
    m.box(0, 0.55, 0, 0.12, 0.96, 0.12, (0.5, 0.36, 0.24), tile=1.0)
    m.box(0, 0.15, 0, 0.16, 0.1, 0.16, (0.42, 0.3, 0.2), tile=1.0)
    # caixa arredondada
    m.use('metal')
    m.box(0, 1.15, 0, 0.46, 0.34, 0.56, (0.24, 0.36, 0.56), tile=1.0)
    m.cyl(0, 1.32, 0, 0.23, 0.56, (0.24, 0.36, 0.56), seg=12, eixo='z', r_topo=0.23)
    m.cyl(0, 1.55, 0, 0.255, 0.04, (0.2, 0.3, 0.48), seg=12)
    # porta frontal e slot
    m.use('metal')
    m.box(0, 1.18, 0.29, 0.38, 0.3, 0.04, (0.3, 0.44, 0.66), tile=1.0)
    m.box(0, 1.28, 0.315, 0.26, 0.035, 0.03, (0.1, 0.1, 0.12), tile=1.0)
    m.box(0.11, 1.13, 0.315, 0.045, 0.09, 0.035, (0.86, 0.78, 0.4), tile=1.0)
    m.use('fabric')
    m.box(0, 1.12, 0.318, 0.16, 0.06, 0.02, (0.94, 0.94, 0.9), tile=1.0)
    # bandeira
    m.use('fabric')
    m.box(0.25, 1.42, 0.1, 0.04, 0.36, 0.04, (0.86, 0.2, 0.16), tile=1.0)
    m.box(0.32, 1.54, 0.1, 0.18, 0.12, 0.035, (0.86, 0.2, 0.16), tile=1.0)


def lamp_post_full(m):
    m.use('concrete')
    m.cyl(0, 0, 0, 0.3, 0.12, (0.54, 0.54, 0.52), seg=10)
    m.use('metal')
    m.cyl(0, 0.12, 0, 0.22, 0.18, (0.24, 0.26, 0.29), seg=10, r_topo=0.17)
    m.cyl(0, 0.3, 0, 0.15, 0.35, (0.28, 0.3, 0.33), seg=10, r_topo=0.11)
    for k in range(6):
        a = 2 * 3.14159265 * k / 6
        m.box(__import__('math').cos(a) * 0.17, 0.42, __import__('math').sin(a) * 0.17, 0.04, 0.24, 0.04, (0.2, 0.22, 0.25), tile=1.0)
    # fuste com aneis
    m.cyl(0, 0.65, 0, 0.085, 3.0, (0.3, 0.32, 0.36), seg=12, r_topo=0.06)
    for y in (0.8, 1.6, 2.4, 3.3):
        m.cyl(0, y, 0, 0.095, 0.07, (0.22, 0.24, 0.27), seg=12)
    # braco curvo
    m.use('metal')
    m.box(0.26, 3.68, 0, 0.52, 0.08, 0.08, (0.3, 0.32, 0.36), tile=1.0)
    m.box(0.52, 3.8, 0, 0.08, 0.3, 0.08, (0.3, 0.32, 0.36), tile=1.0)
    m.box(0.2, 3.5, 0, 0.3, 0.05, 0.05, (0.3, 0.32, 0.36), tile=1.0)
    # lanterna suspensa
    m.use('metal')
    m.cyl(0.52, 3.9, 0, 0.05, 0.16, (0.26, 0.28, 0.31), seg=8)
    m.cyl(0.52, 4.06, 0, 0.24, 0.07, (0.2, 0.22, 0.25), seg=12, r_topo=0.1)
    m.use('glass')
    m.esfera(0.52, 4.18, 0, 0.17, 0.2, 0.17, (1.0, 0.94, 0.78), seg=12, rings=6)
    m.use('metal')
    m.cyl(0.52, 4.4, 0, 0.07, 0.1, (0.2, 0.22, 0.25), seg=8, r_topo=0.02)
    # segundo bico menor
    m.box(-0.2, 3.35, 0, 0.36, 0.06, 0.06, (0.3, 0.32, 0.36), tile=1.0)
    m.use('glass')
    m.esfera(-0.4, 3.28, 0, 0.11, 0.13, 0.11, (1.0, 0.94, 0.78), seg=10, rings=5)
    # placa de rua e faixa
    m.use('fabric')
    m.box(0, 2.35, 0.13, 0.5, 0.3, 0.04, (0.2, 0.42, 0.66), tile=1.0)
    m.use('neon')
    m.box(0, 2.35, 0.16, 0.38, 0.08, 0.02, (0.9, 0.95, 1.0))
    m.box(0, 2.2, 0.16, 0.38, 0.06, 0.02, (0.9, 0.95, 1.0))


def neon_sign(m):
    # letreiro vertical luminoso preso por braco
    m.use('metal')
    m.box(0, 2.1, -0.06, 0.36, 0.5, 0.12, (0.22, 0.22, 0.24), tile=1.0)
    m.box(0.55, 2.72, 0, 1.1, 0.09, 0.09, (0.34, 0.36, 0.4), tile=1.0)
    m.box(0.1, 2.55, 0, 0.08, 0.42, 0.08, (0.34, 0.36, 0.4), tile=1.0)
    m.box(0.68, 1.55, 0, 0.06, 2.3, 0.06, (0.34, 0.36, 0.4), tile=1.0)
    m.box(1.06, 2.72, 0, 0.07, 0.3, 0.07, (0.34, 0.36, 0.4), tile=1.0)
    # painel
    m.use('fabric')
    m.box(0.9, 2.2, 0, 0.52, 1.6, 0.16, (0.1, 0.1, 0.14), tile=1.0)
    m.use('metal')
    for sx in (-1, 1):
        m.box(0.9 + sx * 0.27, 2.2, 0, 0.05, 1.64, 0.2, (0.3, 0.32, 0.36), tile=1.0)
    for sy in (-1, 1):
        m.box(0.9, 2.2 + sy * 0.81, 0, 0.56, 0.05, 0.2, (0.3, 0.32, 0.36), tile=1.0)
    # tubos neon
    m.use('neon')
    m.box(0.9, 2.78, 0.095, 0.38, 0.07, 0.03, (1.0, 0.3, 0.72))
    m.box(0.9, 1.62, 0.095, 0.38, 0.07, 0.03, (0.3, 0.9, 1.0))
    for sx in (-1, 1):
        m.box(0.9 + sx * 0.2, 2.2, 0.095, 0.06, 1.1, 0.03, (0.95, 0.6, 1.0))
    for k in range(3):
        m.box(0.9, 2.44 - k * 0.24, 0.105, 0.28, 0.1, 0.03, (1.0, 0.85, 0.35) if k % 2 == 0 else (0.35, 1.0, 0.85))
    m.use('metal')
    m.box(0.9, 3.05, 0, 0.62, 0.05, 0.26, (0.26, 0.28, 0.31), tile=1.0)


def steel_grille(m):
    # grade de protecao de vitrine
    w, h = 1.3, 1.5
    m.use('metal')
    for sx in (-1, 1):
        m.box(sx * w / 2, h / 2, 0, 0.07, h, 0.07, (0.2, 0.21, 0.23), tile=1.0)
    for sy in (0.03, h - 0.03):
        m.box(0, sy, 0, w, 0.07, 0.07, (0.2, 0.21, 0.23), tile=1.0)
    m.box(0, h * 0.34, 0, w, 0.045, 0.05, (0.22, 0.23, 0.25), tile=1.0)
    m.box(0, h * 0.67, 0, w, 0.045, 0.05, (0.22, 0.23, 0.25), tile=1.0)
    for k in range(9):
        x = -w / 2 + 0.12 + k * (w - 0.24) / 8
        m.cyl(x, 0.05, 0, 0.02, h - 0.1, (0.26, 0.27, 0.3), seg=6)
    # detalhe central e fechadura
    m.box(0, h * 0.52, 0.02, 0.1, 0.32, 0.04, (0.3, 0.31, 0.34), tile=1.0)
    m.box(0.12, h * 0.42, 0.06, 0.1, 0.12, 0.06, (0.72, 0.62, 0.28), tile=0.6)
    # suportes
    for sx in (-1, 1):
        m.box(sx * (w / 2 - 0.06), h * 0.2, -0.06, 0.05, 0.16, 0.1, (0.22, 0.23, 0.25), tile=1.0)
        m.box(sx * (w / 2 - 0.06), h * 0.8, -0.06, 0.05, 0.16, 0.1, (0.22, 0.23, 0.25), tile=1.0)


def fire_escape(m):
    # escada de incendio com dois patamares, corrimao e escada
    w, d = 1.5, 0.72
    for nivel in (1.35, 2.65):
        m.use('metal')
        m.box(0, nivel, 0, w, 0.07, d, (0.24, 0.24, 0.26), tile=1.0)
        for k in range(7):
            m.box(-w / 2 + 0.14 + k * (w - 0.28) / 6, nivel + 0.045, 0, 0.045, 0.025, d - 0.06, (0.34, 0.34, 0.36), tile=1.0)
        # corrimao
        m.box(0, nivel + 0.92, d / 2 - 0.04, w, 0.05, 0.05, (0.2, 0.2, 0.22), tile=1.0)
        m.box(0, nivel + 0.48, d / 2 - 0.04, w, 0.04, 0.04, (0.2, 0.2, 0.22), tile=1.0)
        for sx in (-1, 1):
            m.box(sx * (w / 2 - 0.03), nivel + 0.5, d / 2 - 0.04, 0.06, 0.96, 0.06, (0.22, 0.22, 0.24), tile=1.0)
            for k in range(4):
                m.box(sx * (w / 2 - 0.03), nivel + 0.5, -d / 2 + 0.05 + k * (d - 0.1) / 3, 0.04, 0.92, 0.04, (0.22, 0.22, 0.24), tile=1.0)
            m.box(sx * (w / 2 - 0.03), nivel + 0.92, 0, 0.05, 0.05, d, (0.2, 0.2, 0.22), tile=1.0)
            # mãos francesas
            m.box(sx * (w / 2 - 0.1), nivel - 0.28, -d / 2 + 0.2, 0.05, 0.56, 0.05, (0.26, 0.26, 0.28), tile=1.0)
            m.box(sx * (w / 2 - 0.1), nivel - 0.5, -d / 2 + 0.08, 0.06, 0.1, 0.42, (0.26, 0.26, 0.28), tile=1.0)
        # escada entre patamares
        if nivel < 2:
            m.box(0.45, nivel + 0.65, -0.35, 0.36, 0.04, 1.15, (0.26, 0.26, 0.28), tile=1.0)
            for k in range(6):
                m.box(0.45, nivel + 0.08 + k * 0.2, -d / 2 + 0.12 + k * 0.11, 0.4, 0.04, 0.16, (0.34, 0.34, 0.36), tile=1.0)
            for sx in (-1, 1):
                m.box(0.45 + sx * 0.22, nivel + 0.7, -0.12, 0.05, 0.8, 0.05, (0.22, 0.22, 0.24), tile=1.0)
    # escada de mao suspensa
    for sx in (-1, 1):
        m.box(-0.4 + sx * 0.2, 0.55, d / 2 + 0.06, 0.04, 1.4, 0.04, (0.24, 0.24, 0.26), tile=1.0)
    for k in range(6):
        m.box(-0.4, 0.0 + k * 0.2, d / 2 + 0.06, 0.4, 0.035, 0.035, (0.3, 0.3, 0.32), tile=1.0)


# ---------------------------------------------------------------- agricultura

def enxada(m, cor_metal=(0.62, 0.64, 0.68), detalhe=None):
    # cabo de madeira com empunhadura e lamina na ponta de baixo
    m.use('wood')
    m.cyl(0, 0.16, 0, 0.032, 1.28, (0.56, 0.38, 0.22), seg=10, r_topo=0.03)
    m.cyl(0, 1.44, 0, 0.045, 0.08, (0.4, 0.26, 0.14), seg=10)
    m.cyl(0, 1.36, 0, 0.04, 0.05, (0.48, 0.32, 0.18), seg=10)
    m.use('metal')
    m.box(0, 0.17, 0.0, 0.11, 0.12, 0.12, escurecer(cor_metal, 0.9), tile=1.0)
    m.box(0, 0.16, 0.2, 0.2, 0.07, 0.36, cor_metal, tile=1.0)
    m.box(0, 0.13, 0.34, 0.21, 0.035, 0.16, escurecer(cor_metal, 1.18), tile=1.0)
    m.box(0, 0.2, 0.06, 0.13, 0.06, 0.1, escurecer(cor_metal, 0.8), tile=1.0)
    if detalhe:
        m.esfera(0.05, 0.26, 0.02, 0.04, 0.04, 0.04, detalhe, seg=8, rings=4)
        m.cyl(0, 1.1, 0, 0.04, 0.045, detalhe, seg=8)
    m.use('metal')
    m.box(0, 0.05, 0, 0.14, 0.06, 0.14, escurecer(cor_metal, 0.72), tile=1.0)


def regador(m):
    m.use('metal')
    m.cyl(0, 0, 0, 0.22, 0.44, (0.34, 0.52, 0.62), seg=14)
    m.cyl(0, 0.44, 0, 0.235, 0.05, (0.26, 0.42, 0.52), seg=14)
    m.cyl(0, 0.0, 0, 0.235, 0.04, (0.26, 0.42, 0.52), seg=14)
    m.cyl(0, 0.18, 0, 0.225, 0.03, (0.26, 0.42, 0.52), seg=14)
    # bico
    m.cyl(0.2, 0.22, 0, 0.075, 0.5, (0.3, 0.48, 0.58), seg=10, eixo='z')
    m.cyl(0.2, 0.22, 0.5, 0.13, 0.08, (0.7, 0.7, 0.72), seg=12, eixo='z', r_topo=0.09)
    m.use('neon')
    m.cyl(0.2, 0.22, 0.54, 0.085, 0.02, (0.5, 0.72, 0.9), seg=10, eixo='z')
    # alca superior e lateral
    m.use('metal')
    m.box(0, 0.56, 0, 0.06, 0.06, 0.36, (0.26, 0.42, 0.52), tile=1.0)
    for sz in (-1, 1):
        m.box(0, 0.52, sz * 0.17, 0.06, 0.16, 0.06, (0.26, 0.42, 0.52), tile=1.0)
    m.box(-0.3, 0.3, 0, 0.16, 0.06, 0.06, (0.26, 0.42, 0.52), tile=1.0)
    m.box(-0.34, 0.2, 0, 0.06, 0.24, 0.06, (0.26, 0.42, 0.52), tile=1.0)


def saco_adubo(m):
    m.use('fabric')
    m.box(0, 0.32, 0, 0.56, 0.64, 0.34, (0.86, 0.8, 0.62), tile=1.0)
    m.box(0, 0.66, 0, 0.6, 0.08, 0.38, (0.72, 0.66, 0.5), tile=1.0)
    m.box(0, 0.7, 0, 0.5, 0.05, 0.28, (0.62, 0.56, 0.42), tile=1.0)
    m.use('fabric')
    m.box(0, 0.34, 0.18, 0.4, 0.34, 0.03, (0.24, 0.5, 0.26), tile=1.0)
    m.use('foliage')
    m.box(0, 0.38, 0.2, 0.16, 0.16, 0.02, (0.7, 0.86, 0.4), tile=1.0)
    m.box(0, 0.24, 0.2, 0.28, 0.05, 0.02, (0.9, 0.9, 0.82), tile=1.0)
    m.use('fabric')
    # segundo saco deitado
    m.box(0.36, 0.13, 0.24, 0.46, 0.26, 0.3, (0.8, 0.74, 0.58), tile=1.0)
    m.box(0.36, 0.26, 0.24, 0.42, 0.03, 0.26, (0.66, 0.6, 0.46), tile=1.0)


def semente_pacifica(m):
    m.use('fabric')
    m.box(0, 0.16, 0, 0.5, 0.32, 0.16, (0.2, 0.5, 0.3), tile=1.0)
    m.box(0, 0.3, 0, 0.52, 0.05, 0.18, (0.16, 0.4, 0.24), tile=1.0)
    m.box(0, 0.16, 0.09, 0.36, 0.18, 0.02, (0.94, 0.9, 0.76), tile=1.0)
    m.use('foliage')
    m.box(0, 0.18, 0.105, 0.14, 0.14, 0.02, (0.36, 0.62, 0.34), tile=0.8)
    m.esfera(-0.1, 0.22, 0.115, 0.05, 0.05, 0.03, (0.9, 0.75, 0.35), seg=6, rings=4)
    m.esfera(0.1, 0.14, 0.115, 0.04, 0.04, 0.03, (0.5, 0.66, 0.32), seg=6, rings=4)
    m.use('fabric')
    m.box(0.2, 0.08, 0.16, 0.3, 0.16, 0.1, (0.22, 0.54, 0.34), tile=1.0)
    m.box(-0.1, 0.07, 0.15, 0.3, 0.14, 0.1, (0.26, 0.58, 0.36), tile=1.0)
