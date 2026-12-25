"""Roupas e acessorios detalhados: bones, cabelos, jaquetas e oculos."""
import math
from modelos_detalhados import Mesh
from gen_casas import escurecer, GLASS, MARCO

MODELOS = {}


def reg(path, fn, tex='fabric', tint=(1.0, 1.0, 1.0), rough=0.8, metal=0.0, **kw):
    MODELOS[path] = (fn, dict(texture=tex, tint=tint, roughness=rough, metallic=metal, **kw))


def bone_joker(m, cores=((0.42, 0.2, 0.62), (0.2, 0.62, 0.35))):
    # cabeca de manequim para apoiar o bone
    m.use('wall')
    m.esfera(0, 0.86, 0, 0.19, 0.24, 0.2, (0.72, 0.56, 0.44), seg=12, rings=7)
    m.cyl(0, 0.58, 0, 0.1, 0.12, (0.66, 0.5, 0.4), seg=12)
    # cupula do bone
    m.use('fabric')
    m.esfera(0, 1.06, 0, 0.215, 0.19, 0.225, cores[0], seg=14, rings=7)
    m.use('fabric')
    m.box(0, 1.1, 0, 0.05, 0.02, 0.36, escurecer(cores[0], 0.75), tile=1.0)
    m.box(0, 1.06, 0, 0.36, 0.02, 0.05, escurecer(cores[0], 0.75), tile=1.0)
    # aba frontal arredondada
    m.use('fabric')
    m.box(0, 1.03, 0.21, 0.34, 0.035, 0.2, escurecer(cores[0], 0.84), tile=1.0)
    m.box(0, 1.03, 0.33, 0.26, 0.03, 0.12, escurecer(cores[0], 0.84), tile=1.0)
    m.box(0, 1.055, 0.22, 0.36, 0.02, 0.22, cores[0], tile=1.0)
    m.box(0, 1.055, 0.34, 0.26, 0.02, 0.1, cores[0], tile=1.0)
    # faixa e arriba
    m.cyl(0, 0.96, 0, 0.218, 0.08, cores[1], seg=14)
    # emblema e costuras
    m.use('neon')
    m.box(0, 1.08, 0.215, 0.14, 0.12, 0.03, (0.85, 0.9, 0.4))
    m.use('fabric')
    m.box(0, 1.13, 0.17, 0.1, 0.05, 0.06, (0.2, 0.55, 0.3), tile=1.0)
    for a in (-1, 1):
        m.box(a * 0.11, 1.1, 0.16, 0.025, 0.02, 0.2, escurecer(cores[0], 0.7), tile=1.0)
    m.cyl(0, 1.19, 0, 0.03, 0.05, escurecer(cores[0], 0.7), seg=8)


def cabelo(m, estilo='connor', cor=(0.2, 0.14, 0.1), cor2=None):
    cor2 = cor2 or escurecer(cor, 0.8)
    # cabeca base
    m.use('wall')
    m.esfera(0, 1.62, 0, 0.2, 0.24, 0.21, (0.74, 0.58, 0.46), seg=12, rings=7)
    m.cyl(0, 1.32, 0, 0.1, 0.14, (0.68, 0.52, 0.4), seg=12)
    # orelhas
    for sx in (-1, 1):
        m.esfera(sx * 0.2, 1.6, 0.02, 0.04, 0.07, 0.05, (0.7, 0.54, 0.42), seg=7, rings=4)
    m.use('hair')
    # volume do cabelo no topo e nuca
    m.esfera(0, 1.7, -0.03, 0.225, 0.2, 0.235, cor, seg=14, rings=7)
    m.esfera(0, 1.58, -0.12, 0.21, 0.22, 0.16, cor2, seg=12, rings=6)
    if estilo in ('connor', 'connor_cabelo'):
        # franja lateral e rabo de cavalo alto
        m.esfera(-0.1, 1.76, 0.13, 0.16, 0.1, 0.12, cor, seg=10, rings=5)
        m.esfera(0.12, 1.76, 0.1, 0.12, 0.09, 0.11, cor2, seg=10, rings=5)
        m.cyl(0, 1.88, -0.14, 0.06, 0.14, cor2, seg=8)
        m.esfera(0, 1.86, -0.29, 0.1, 0.13, 0.2, cor2, seg=10, rings=6)
        for k in range(3):
            m.esfera(-0.05 + k * 0.05, 1.72 - k * 0.12, -0.42, 0.07, 0.15, 0.07, cor if k % 2 else cor2, seg=8, rings=5)
        m.esfera(0, 1.44, -0.36, 0.07, 0.12, 0.06, cor2, seg=8, rings=5)
        for k in (-1, 1):
            m.box(k * 0.2, 1.66, -0.02, 0.05, 0.2, 0.14, cor, tile=1.0)
    elif estilo in ('dylan', 'dylan_cabelo'):
        # cabelo medio repartido ao lado com mechas
        m.esfera(0, 1.78, 0.02, 0.225, 0.14, 0.2, cor, seg=12, rings=6)
        for k, x in enumerate((-0.14, -0.04, 0.08, 0.16)):
            m.box(x, 1.72, 0.15, 0.1, 0.13, 0.07, cor if k % 2 else cor2, tile=1.0)
            m.esfera(x, 1.66, 0.14, 0.06, 0.1, 0.06, cor2, seg=7, rings=4)
        for sx in (-1, 1):
            m.esfera(sx * 0.21, 1.56, 0.0, 0.06, 0.16, 0.12, cor, seg=8, rings=5)
            m.box(sx * 0.2, 1.5, -0.08, 0.055, 0.22, 0.14, cor2, tile=1.0)
            m.esfera(sx * 0.16, 1.36, -0.12, 0.06, 0.1, 0.06, cor2, seg=7, rings=4)
        m.esfera(0, 1.56, -0.18, 0.14, 0.18, 0.08, cor2, seg=10, rings=5)
    elif estilo in ('levi', 'levi_cabelo'):
        # corte undercut com topete e lateral raspada
        m.esfera(0, 1.82, 0.03, 0.21, 0.13, 0.2, cor, seg=12, rings=6)
        for k in range(4):
            m.box(-0.13 + k * 0.09, 1.88, 0.1 + (k % 2) * 0.04, 0.075, 0.11, 0.13, cor if k % 2 else cor2, tile=1.0)
            m.esfera(-0.12 + k * 0.08, 1.92, 0.13, 0.05, 0.06, 0.06, cor2, seg=6, rings=4)
        for sx in (-1, 1):
            m.box(sx * 0.19, 1.72, -0.04, 0.045, 0.2, 0.16, escurecer(cor, 0.72), tile=1.0)
            m.box(sx * 0.19, 1.64, -0.04, 0.05, 0.06, 0.17, cor2, tile=1.0)
        m.esfera(0, 1.62, -0.18, 0.17, 0.16, 0.1, escurecer(cor, 0.8), seg=10, rings=5)
    else:
        for sx in (-1, 1):
            m.esfera(sx * 0.2, 1.6, 0.0, 0.06, 0.16, 0.12, cor2, seg=8, rings=5)


def jaqueta(m, base=(0.42, 0.2, 0.62), acento=(0.2, 0.62, 0.35), coringa=False):
    # tronco e ombros
    m.use('fabric')
    m.box(0, 1.15, 0, 0.52, 0.68, 0.3, base, tile=1.0)
    m.box(0, 1.47, 0, 0.58, 0.14, 0.32, escurecer(base, 0.9), tile=1.0)
    # gola e lapelas
    m.box(0, 1.54, 0.02, 0.3, 0.08, 0.22, escurecer(base, 0.8), tile=1.0)
    for sx in (-1, 1):
        m.obox(0, 1.4, 0.16, 'f', sx * 0.14, 0, 0, 0.12, 0.3, 0.04, escurecer(base, 0.75))
        m.obox(0, 1.4, 0.16, 'f', sx * 0.14, 0.02, 0.03, 0.08, 0.26, 0.02, acento)
    # ziper e barra
    m.use('metal')
    m.box(0, 1.14, 0.16, 0.035, 0.62, 0.025, (0.72, 0.72, 0.75), tile=1.0)
    m.box(0, 1.34, 0.175, 0.06, 0.05, 0.04, (0.8, 0.78, 0.5), tile=1.0)
    m.use('fabric')
    m.box(0, 0.82, 0, 0.54, 0.08, 0.32, escurecer(base, 0.7), tile=1.0)
    # mangas
    for sx in (-1, 1):
        m.use('fabric')
        m.cyl(sx * 0.34, 0.94, 0, 0.1, 0.6, base, seg=10, eixo='y', r_topo=0.085)
        m.cyl(sx * 0.34, 0.84, 0, 0.1, 0.14, acento, seg=10)
        m.cyl(sx * 0.34, 0.66, 0, 0.085, 0.14, escurecer(base, 0.75), seg=10)
        m.use('fabric')
        m.box(sx * 0.34, 1.44, 0, 0.16, 0.12, 0.24, escurecer(base, 0.92), tile=1.0)
    # detalhes: bolsos, emblema e listras
    m.use('fabric')
    for sx in (-1, 1):
        m.box(sx * 0.16, 1.0, 0.155, 0.14, 0.12, 0.03, escurecer(base, 0.85), tile=1.0)
        m.box(sx * 0.16, 1.05, 0.17, 0.14, 0.035, 0.02, acento, tile=1.0)
    if coringa:
        # caos: listras e emblema de coringa
        for k in range(4):
            m.box(-0.1 + k * 0.07, 1.24, 0.17, 0.03, 0.14, 0.02, acento, tile=1.0)
            m.box(-0.1 + k * 0.07, 1.1, 0.17, 0.03, 0.12, 0.02, (0.82, 0.82, 0.84), tile=1.0)
        m.use('neon')
        m.box(0.17, 1.32, 0.165, 0.11, 0.11, 0.02, (0.86, 0.9, 0.35))
        m.use('fabric')
        m.box(-0.17, 1.3, 0.165, 0.1, 0.2, 0.025, acento, tile=1.0)
    else:
        m.use('neon')
        m.box(0, 1.32, 0.165, 0.1, 0.12, 0.02, acento)
        m.use('fabric')
        for sx in (-1, 1):
            m.cyl(sx * 0.34, 0.72, 0, 0.09, 0.05, (0.8, 0.8, 0.82), seg=10)


def oculos_joker(m):
    # cabeca de apoio
    m.use('wall')
    m.esfera(0, 1.66, 0, 0.2, 0.24, 0.21, (0.74, 0.58, 0.46), seg=12, rings=7)
    m.cyl(0, 1.36, 0, 0.1, 0.12, (0.68, 0.52, 0.4), seg=12)
    # oculos de sol
    m.use('fabric')
    for sx in (-1, 1):
        m.box(sx * 0.1, 1.68, 0.21, 0.17, 0.12, 0.04, (0.1, 0.1, 0.12), tile=1.0)
        m.use('neon')
        m.box(sx * 0.1, 1.68, 0.235, 0.14, 0.09, 0.025, (0.55, 0.3, 0.78))
        m.use('fabric')
        m.box(sx * 0.1, 1.68, 0.25, 0.03, 0.02, 0.02, (0.25, 0.5, 0.35), tile=1.0)
    m.use('fabric')
    m.box(0, 1.7, 0.215, 0.06, 0.03, 0.05, (0.12, 0.12, 0.14), tile=1.0)
    for sx in (-1, 1):
        m.box(sx * 0.2, 1.68, 0.03, 0.03, 0.035, 0.42, (0.12, 0.12, 0.14), tile=1.0)
        m.box(sx * 0.2, 1.66, -0.12, 0.035, 0.05, 0.1, (0.12, 0.12, 0.14), tile=1.0)
    # brilho nas lentes
    m.use('neon')
    for sx in (-1, 1):
        m.box(sx * 0.08, 1.72, 0.247, 0.05, 0.02, 0.015, (0.9, 0.82, 1.0))


def montar():
    def f(fn):
        return fn
    reg('roupas/boné_joker', lambda: _mk('bone_joker', lambda m: bone_joker(m)), tex='fabric', rough=0.85, metal=0.0)
    reg('roupas/cabelo_connor', lambda: _mk('cabelo_connor', lambda m: cabelo(m, 'connor', (0.2, 0.14, 0.1))), tex='hair', rough=0.65, metal=0.0)
    reg('roupas/cabelo_dylan', lambda: _mk('cabelo_dylan', lambda m: cabelo(m, 'dylan', (0.34, 0.24, 0.14))), tex='hair', rough=0.65, metal=0.0)
    reg('roupas/cabelo_levi', lambda: _mk('cabelo_levi', lambda m: cabelo(m, 'levi', (0.12, 0.12, 0.14))), tex='hair', rough=0.6, metal=0.0)
    reg('roupas/connor_cabelo', lambda: _mk('connor_cabelo', lambda m: cabelo(m, 'connor', (0.16, 0.11, 0.08))), tex='hair', rough=0.65, metal=0.0)
    reg('roupas/dylan_cabelo', lambda: _mk('dylan_cabelo', lambda m: cabelo(m, 'dylan', (0.4, 0.28, 0.16))), tex='hair', rough=0.65, metal=0.0)
    reg('roupas/levi_cabelo', lambda: _mk('levi_cabelo', lambda m: cabelo(m, 'levi', (0.1, 0.1, 0.12))), tex='hair', rough=0.6, metal=0.0)
    reg('roupas/jaqueta_coringa', lambda: _mk('jaqueta_coringa', lambda m: jaqueta(m, (0.42, 0.2, 0.62), (0.2, 0.62, 0.35), True)), tex='fabric', rough=0.85, metal=0.0)
    reg('roupas/joker_jaqueta', lambda: _mk('joker_jaqueta', lambda m: jaqueta(m, (0.34, 0.14, 0.48), (0.18, 0.56, 0.32), True)), tex='fabric', rough=0.85, metal=0.0)
    reg('roupas_aesthetic/jaqueta_joker', lambda: _mk('jaqueta_joker', lambda m: jaqueta(m, (0.46, 0.22, 0.66), (0.2, 0.66, 0.38), True)), tex='fabric', rough=0.85, metal=0.0)
    reg('roupas/óculos_joker', lambda: _mk('oculos_joker', oculos_joker), tex='fabric', rough=0.3, metal=0.1)


def _mk(nome, fn):
    m = Mesh(nome)
    fn(m)
    return m


montar()
